"""Shared helpers for the AI624 PA5 pipeline.

This module runs inside each session's virtual environment (tvm, litert, llamacpp).
It only uses the standard library, so it also imports in the base Kaggle Python.
"""
import collections
import contextlib
import copy
import io
import json
import linecache
import os
import pathlib
import re
import shlex
import subprocess
import sys
import time
import traceback


# Logging
def now():
    return time.strftime("%H:%M:%S")


def progress(msg):
    # Lines with this tag are echoed by the orchestrator in the notebook output.
    print("[PROGRESS] {} {}".format(now(), msg), flush = True)


# Config
class Cfg:
    """Run settings. 'full' follows the assignment; 'smoke' only tests the pipeline."""

    def __init__(self, mode):
        self.mode = mode
        full = mode == "full"
        self.full = full
        # Inference timing (assignment: >= 10 warm-up, 20 timed runs, median).
        self.warmup, self.runs = (10, 20) if full else (2, 3)
        self.prof_warmup, self.prof_runs = (5, 20) if full else (1, 2)
        # Untuned GPT-2 in TVM takes about 30 s per run: 2 warm-up + 5 timed runs are allowed.
        self.gpt2_untuned = (2, 5) if full else (1, 1)
        # MetaSchedule budget (tune_trials, trials_per_task), fixed by the assignment.
        self.tune = ({"resnet18": (512, 32), "gpt2": (224, 32)} if full
                     else {"resnet18": (3, 1), "gpt2": (3, 1)})
        self.n_check_images = 20
        self.n_top1_images = 200 if full else 40
        self.n_windows = 50 if full else 5
        self.n_check_windows = 5 if full else 2
        # llama.cpp
        self.ppl_chunks = 40 if full else 2
        self.imat_chunks = 40 if full else 2
        self.bench_r = 5 if full else 1
        self.pp = 512 if full else 64
        self.tg = 128 if full else 16
        self.t9_depth = 2048 if full else 256
        self.t9_n = 64 if full else 8
        self.t9_r = 3 if full else 1
        self.bw_bytes = 1 << 30 # 1 GiB per array (assignment: at least 1 GB)
        self.bw_reps = 10 if full else 3


# Json
def _default(o):
    try:
        import numpy as np
        if isinstance(o, np.generic):
            return o.item()
        if isinstance(o, np.ndarray):
            return o.tolist()
    except ImportError:
        pass
    if isinstance(o, pathlib.Path):
        return str(o)
    if isinstance(o, (set, tuple)):
        return list(o)
    return str(o)


def save_json(path, obj):
    path = pathlib.Path(path)
    path.parent.mkdir(parents = True, exist_ok = True)
    tmp = path.with_name(path.name + ".tmp")
    tmp.write_text(json.dumps(obj, indent = 2, default = _default))
    os.replace(tmp, path)


def load_json(path, default = None):
    path = pathlib.Path(path)
    if not path.exists():
        return default
    try:
        return json.loads(path.read_text())
    except Exception:
        return default


class Store:
    """One JSON file per task, written after every update so partial results survive."""

    def __init__(self, work, name):
        self.path = pathlib.Path(work) / "results" / "{}.json".format(name)
        self.data = load_json(self.path, {}) or {}

    def __getitem__(self, key):
        return self.data[key]

    def __contains__(self, key):
        return key in self.data

    def get(self, key, default = None):
        return self.data.get(key, default)

    def __setitem__(self, key, value):
        self.data[key] = value
        save_json(self.path, self.data)

    def update(self, **kw):
        self.data.update(kw)
        save_json(self.path, self.data)


# Tasks
def status_path(work, mode):
    return pathlib.Path(work) / "status_{}.json".format(mode)


def run_task(work, mode, key, fn, *args, **kw):
    """Run fn unless an earlier (resumed) run finished it; never raises."""
    st = load_json(status_path(work, mode), {}) or {}
    if st.get(key, {}).get("state") == "done":
        progress("SKIP {} (finished in an earlier run)".format(key))
        return True
    progress("START {}".format(key))
    t0 = time.time()
    err = ""
    try:
        fn(*args, **kw)
        state = "done"
    except Exception as e: # keep going: one failed task must not stop the others
        traceback.print_exc()
        sys.stdout.flush()
        state = "failed"
        err = repr(e)[:600]
    dt = time.time() - t0
    st = load_json(status_path(work, mode), {}) or {}
    st[key] = {"state": state, "seconds": round(dt, 1), "error": err,
               "finished": time.strftime("%Y-%m-%d %H:%M:%S")}
    save_json(status_path(work, mode), st)
    progress("{} {} in {:.1f} min{}".format(state.upper(), key, dt / 60,
                                            " -- " + err if err else ""))
    return state == "done"


# Shell
CMD_LOG = None # set by the runner; every command is appended here (for the README)


def log_command(cmd):
    if CMD_LOG:
        with open(CMD_LOG, "a") as f:
            f.write("# {}\n{}\n".format(time.strftime("%Y-%m-%d %H:%M:%S"), cmd))


def run_cmd(cmd, log = None, env = None, echo = True):
    """Run a shell command, streaming raw bytes to stdout (so progress such as
    llama-perplexity's '[12]10.53,' is visible before a newline) and to an optional log.
    Returns (returncode, text)."""
    log_command(cmd)
    if echo:
        print("$ " + cmd, flush = True)
    full_env = dict(os.environ, **(env or {}))
    p = subprocess.Popen(cmd, shell = True, stdout = subprocess.PIPE, stderr = subprocess.STDOUT,
                         env = full_env)
    chunks = []
    fout = open(log, "wb") if log else None
    try:
        while True:
            b = os.read(p.stdout.fileno(), 8192)
            if not b:
                break
            chunks.append(b)
            if fout:
                fout.write(b)
                fout.flush()
            if echo:
                sys.stdout.buffer.write(b)
                sys.stdout.flush()
    finally:
        if fout:
            fout.close()
    rc = p.wait()
    text = b"".join(chunks).decode("utf-8", errors = "replace")
    if echo:
        print("\n[exit code {}]".format(rc), flush = True)
    return rc, text


@contextlib.contextmanager
def capture_fd(path):
    """Capture everything written to file descriptors 1 and 2 (including C++ logs)."""
    path = pathlib.Path(path)
    path.parent.mkdir(parents = True, exist_ok = True)
    sys.stdout.flush()
    sys.stderr.flush()
    f = open(path, "w+")
    saved = os.dup(1), os.dup(2)
    os.dup2(f.fileno(), 1)
    os.dup2(f.fileno(), 2)
    try:
        yield path
    finally:
        sys.stdout.flush()
        sys.stderr.flush()
        os.dup2(saved[0], 1)
        os.dup2(saved[1], 2)
        os.close(saved[0])
        os.close(saved[1])
        f.close()
        text = path.read_text(errors = "replace")
        print(text[-4000:], flush = True)


# Tables
def md_table(headers, rows, floatfmt = "{:.4g}"):
    def fmt(v):
        if isinstance(v, float):
            return floatfmt.format(v)
        return str(v)
    out = ["| " + " | ".join(map(str, headers)) + " |",
           "|" + "|".join("---" for _ in headers) + "|"]
    for r in rows:
        out.append("| " + " | ".join(fmt(v) for v in r) + " |")
    return "\n".join(out)


# Tutorial
class _Tee(io.TextIOBase):
    def __init__(self, *streams):
        self.streams = streams

    def write(self, s):
        for st in self.streams:
            st.write(s)
        return len(s)

    def flush(self):
        for st in self.streams:
            st.flush()


def _heading(src):
    for line in src.splitlines():
        line = line.strip("# =").strip()
        if line:
            return line[:70]
    return ""


def load_tutorial(path, session, run_tuning = False, include_summary = True,
                  executed_out = None, cmd_log = None):
    """Execute the course's pa5_tutorial.ipynb top to bottom for one session, in this
    process, and return its global namespace (helpers, models, data, results).

    Reusing the tutorial keeps every install step, path, helper, and verification check
    exactly as the course tested them. Each cell's printed output is captured and, if
    executed_out is given, written into a copy of the notebook (the executed tutorial)."""
    os.environ["AI624_SESSION"] = session
    nb = json.loads(pathlib.Path(path).read_text())
    out_nb = copy.deepcopy(nb) if executed_out else None
    g = {"__name__": "__main__"}
    errors = []
    count = 0
    for i, cell in enumerate(nb["cells"]):
        if cell["cell_type"] != "code":
            continue
        src = "".join(cell["source"])
        if "RUN_TUNING = False" in src:
            src = src.replace("RUN_TUNING = False", "RUN_TUNING = {}".format(bool(run_tuning)))
        # Kaggle's image is built on Colab's and sets COLAB_RELEASE_TAG, so the tutorial would
        # try the Colab-only inline Model Explorer; on Kaggle it should save files instead.
        src = src.replace("ON_COLAB = 'COLAB_RELEASE_TAG' in os.environ",
                          "ON_COLAB = 'COLAB_RELEASE_TAG' in os.environ and not ON_KAGGLE")
        is_summary = "verification_{}.json" in src
        if is_summary and not include_summary:
            continue
        count = count + 1
        progress("tutorial [{}] cell {}: {}".format(session, i, _heading(src)))
        buf = io.StringIO()
        t0 = time.time()
        with contextlib.redirect_stdout(_Tee(sys.stdout, buf)):
            try:
                # Register the cell source so inspect.getsource and tracers (torch.export,
                # litert-torch) can read classes defined in the notebook, as in Jupyter.
                filename = "<pa5_tutorial cell {}>".format(i)
                linecache.cache[filename] = (len(src), None, src.splitlines(True), filename)
                exec(compile(src, filename, "exec"), g)
            except Exception:
                tb = traceback.format_exc()
                print(tb)
                errors.append({"cell": i, "error": tb[-1500:]})
        if "def sh(" in src and cmd_log and "sh" in g:
            _wrap_sh(g, cmd_log)
        if out_nb is not None:
            text = buf.getvalue()
            if len(text) > 40000:
                text = text[:20000] + "\n... [truncated] ...\n" + text[-20000:]
            out_nb["cells"][i]["outputs"] = ([{"output_type": "stream", "name": "stdout",
                                               "text": text}] if text else [])
            out_nb["cells"][i]["execution_count"] = count
        progress("tutorial cell {} took {:.0f}s".format(i, time.time() - t0))
    if out_nb is not None:
        pathlib.Path(executed_out).parent.mkdir(parents = True, exist_ok = True)
        pathlib.Path(executed_out).write_text(json.dumps(out_nb, indent = 1))
    g["_TUTORIAL_ERRORS"] = errors
    if errors:
        progress("tutorial finished with {} failed cell(s): {}".format(
            len(errors), [e["cell"] for e in errors]))
    return g


def _wrap_sh(g, cmd_log):
    orig = g["sh"]
    if getattr(orig, "_logged", False):
        return

    def sh(cmd, quiet = False, tail = None, check = True):
        with open(cmd_log, "a") as f:
            f.write("# {}\n{}\n".format(time.strftime("%Y-%m-%d %H:%M:%S"), cmd))
        return orig(cmd, quiet = quiet, tail = tail, check = check)

    sh._logged = True
    g["sh"] = sh


# Misc
def file_mb(path):
    p = pathlib.Path(path)
    return p.stat().st_size / 1e6 if p.exists() else None


def counter_top(counter, n = 10):
    return [[k, v] for k, v in collections.Counter(counter).most_common(n)]


def quote(s):
    return shlex.quote(str(s))
