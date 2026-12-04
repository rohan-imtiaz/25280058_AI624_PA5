"""Drives the whole PA5 pipeline from the Kaggle notebook (base Kaggle Python).

- creates one virtual environment per session (tvm, litert, llamacpp), like setup_local.sh
- runs each job as a subprocess in its environment, logging to WORK/logs/run/<job>.log
- prints a heartbeat every minute (elapsed time, CPU load, RAM, disk, current step)
- skips jobs that would not finish before the hard time limit, and stops a job at it
- resumes from an earlier run's output attached as a notebook input
"""
import json
import os
import pathlib
import re
import shutil
import signal
import subprocess
import sys
import time

from pa5_pipeline.common import load_json, save_json

# job, session (venv), part, estimated minutes on Kaggle (full, smoke)
JOBS = [
    ("tvm_a", "tvm", "A", 45, 25),
    ("litert", "litert", "A", 45, 30),
    ("llama_a", "llamacpp", "B", 50, 30),
    ("llama_b", "llamacpp", "B", 55, 15),
    ("llama_c", "llamacpp", "B", 140, 25),
    ("llama_d", "llamacpp", "B", 110, 25),
    ("tvm_b", "tvm", "A", 260, 20),
]
SHOW = re.compile(r"\[PROGRESS\]|\[PASS\]|\[FAIL\]|Traceback \(most recent|^\w*Error\b|"
                  r"Illegal instruction|No space left|Killed|MemoryError|"
                  r"^[\w.]*(Error|Exception|Interrupt|Unsupported)\b.*:")
ANSI = re.compile(r"\x1b\[[0-9;]*[A-Za-z]")


def _fmt(sec):
    sec = int(sec)
    return "{}h{:02d}m{:02d}s".format(sec // 3600, sec % 3600 // 60, sec % 60)


def _meminfo():
    try:
        info = {}
        for line in open("/proc/meminfo"):
            k, v = line.split(":", 1)
            info[k] = int(v.split()[0]) / 1048576 # GiB
        return info["MemTotal"] - info["MemAvailable"], info["MemTotal"]
    except Exception:
        return float("nan"), float("nan")


def _free_gb(path):
    try:
        return shutil.disk_usage(str(path)).free / 1e9
    except Exception:
        return float("nan")


class Orchestrator:
    def __init__(self, code_dir, tutorial, mode = "full", part = "all", hard_limit_hours = 11.4,
                 heartbeat_s = 60, work = None, venv_root = None, started = None):
        self.code_dir = pathlib.Path(code_dir)
        self.tutorial = pathlib.Path(tutorial)
        self.mode = mode
        self.part = part.upper() if part.lower() != "all" else "all"
        self.heartbeat_s = heartbeat_s
        on_kaggle = os.path.isdir("/kaggle/working")
        self.work = pathlib.Path(work) if work else (
            pathlib.Path("/kaggle/working/ai624_a5") if on_kaggle
            else pathlib.Path.home() / "ai624" / "work")
        self.venv_root = pathlib.Path(venv_root) if venv_root else (
            pathlib.Path("/tmp/ai624_venvs") if on_kaggle else pathlib.Path.home() / "ai624" / "venvs")
        self.started = started or time.time()
        self.deadline = self.started + hard_limit_hours * 3600
        self.work.mkdir(parents = True, exist_ok = True)
        (self.work / "logs" / "run").mkdir(parents = True, exist_ok = True)
        self.summary = load_json(self.work / "run_summary_{}.json".format(mode), {}) or {}

    # Helpers
    def jobs(self):
        return [j for j in JOBS if self.part == "all" or j[2] == self.part]

    def sessions(self):
        seen = []
        for _, s, _, _, _ in self.jobs():
            if s not in seen:
                seen.append(s)
        return seen

    def elapsed(self):
        return time.time() - self.started

    def _save_summary(self):
        save_json(self.work / "run_summary_{}.json".format(self.mode), self.summary)

    # Resume
    def resume(self, roots = ("/kaggle/input",)):
        """Copy an earlier run's ai624_a5 folder (attached as a notebook input) into WORK,
        so finished tasks are skipped and MetaSchedule records are reused."""
        name = "status_{}.json".format(self.mode)
        found = []
        for r in roots:
            r = pathlib.Path(r)
            if r.exists():
                found = found + [p for p in r.rglob(name) if p.parent.name == "ai624_a5"]
        if not found:
            print("Resume: no earlier run attached (looked for */ai624_a5/{}).".format(name))
            return False
        src = max(found, key = lambda p: p.stat().st_mtime).parent
        print("Resume: copying {} -> {}".format(src, self.work))
        shutil.copytree(src, self.work, dirs_exist_ok = True)
        st = load_json(self.work / name, {}) or {}
        # Tasks listed in FORCE_RERUN.txt (one "job:task" per line) run again even if done.
        force_file = self.code_dir / "FORCE_RERUN.txt"
        force = [l.strip() for l in force_file.read_text().splitlines()
                 if l.strip() and not l.startswith("#")] if force_file.exists() else []
        for key in force:
            if key in st:
                print("Resume: {} will run again (FORCE_RERUN.txt)".format(key))
                st.pop(key)
        save_json(self.work / name, st)
        done = sorted(k for k, v in st.items() if v.get("state") == "done")
        print("Resume: {} task(s) already done: {}".format(len(done), done))
        return True

    # Venvs
    def setup(self):
        t0 = time.time()
        print("Python for the orchestrator:", sys.executable, sys.version.split()[0])
        for s in self.sessions():
            v = self.venv_root / s
            py = v / "bin" / "python"
            if not py.exists():
                print("Creating virtual environment", v, flush = True)
                r = subprocess.run([sys.executable, "-m", "venv", str(v)],
                                   capture_output = True, text = True)
                if r.returncode != 0:
                    print("venv failed ({}); using virtualenv instead".format(r.stderr.strip()[-300:]))
                    subprocess.run([sys.executable, "-m", "pip", "install", "-q", "virtualenv"])
                    subprocess.run([sys.executable, "-m", "virtualenv", str(v)], check = True)
            subprocess.run([str(py), "-m", "pip", "install", "-q", "--upgrade", "pip"], check = False)
            print("  {}: {}".format(s, subprocess.run([str(py), "--version"], capture_output = True,
                                                      text = True).stdout.strip()), flush = True)
        print("Environments ready in {:.0f}s. Each job installs its pinned packages through the "
              'tutorial notebook\'s install cell.'.format(time.time() - t0))

    # Jobs
    def run(self, job):
        spec = next((j for j in JOBS if j[0] == job), None)
        if spec is None:
            raise ValueError(job)
        _, session, part, est_full, est_smoke = spec
        if self.part != "all" and part != self.part:
            print("[{}] not part of PART={}; skipped.".format(job, self.part))
            return
        from pa5_pipeline.runner import TASK_KEYS
        st = load_json(self.work / "status_{}.json".format(self.mode), {}) or {}
        if all(st.get("{}:{}".format(job, k), {}).get("state") == "done" for k in TASK_KEYS[job]):
            print("[{}] all tasks already done (resumed run); skipped.".format(job))
            self.summary[job] = {"state": "finished", "note": "all tasks done in an earlier run"}
            self._save_summary()
            return
        est = (est_full if self.mode == "full" else est_smoke) * 60
        remaining = self.deadline - time.time()
        if remaining < 0.6 * est:
            msg = ("skipped: {} left before the hard limit, job needs about {}. "
                   "Re-run with RESUME to finish it.".format(_fmt(remaining), _fmt(est)))
            print("[{}] {}".format(job, msg))
            self.summary[job] = {"state": "skipped_time", "note": msg}
            self._save_summary()
            return
        py = self.venv_root / session / "bin" / "python"
        log = self.work / "logs" / "run" / "{}.log".format(job)
        cmd = [str(py), "-u", "-m", "pa5_pipeline.runner", "--job", job, "--mode", self.mode,
               "--tutorial", str(self.tutorial)]
        self._run_subprocess(job, cmd, log, session, est)

    def selftest(self):
        log = self.work / "logs" / "run" / "selftest.log"
        cmd = [sys.executable, "-u", "-m", "pa5_pipeline.runner", "--job", "selftest",
               "--mode", self.mode, "--work", str(self.work)]
        self._run_subprocess("selftest", cmd, log, None, 60)

    def report(self, student_id = "student"):
        log = self.work / "logs" / "run" / "report.log"
        cmd = [sys.executable, "-u", "-m", "pa5_pipeline.report", "--work", str(self.work),
               "--mode", self.mode, "--code", str(self.code_dir), "--student", student_id]
        self._run_subprocess("report", cmd, log, None, 300, ignore_deadline = True)

    def _env(self, session):
        env = dict(os.environ)
        for k in ["PYTHONHOME", "PYTHONSTARTUP", "VIRTUAL_ENV"]:
            env.pop(k, None)
        env["PYTHONPATH"] = str(self.code_dir) # only our code; no base-image packages
        env["PYTHONUNBUFFERED"] = "1"
        env["MPLBACKEND"] = "Agg"
        if session:
            v = self.venv_root / session
            env["PATH"] = "{}:{}".format(v / "bin", env.get("PATH", ""))
            env["VIRTUAL_ENV"] = str(v)
            env["AI624_SESSION"] = session
        return env

    def _run_subprocess(self, job, cmd, log, session, est, ignore_deadline = False):
        print("=" * 100)
        print("[{}] START at {} (total elapsed {}, estimate ~{}, log {})".format(
            job, time.strftime("%H:%M:%S"), _fmt(self.elapsed()), _fmt(est), log), flush = True)
        t0 = time.time()
        pos = log.stat().st_size if log.exists() else 0
        logf = open(log, "ab")
        p = subprocess.Popen(cmd, stdout = logf, stderr = subprocess.STDOUT, env = self._env(session),
                             cwd = str(self.code_dir), start_new_session = True)
        partial = ""
        last_hb = time.time()
        state = None
        while True:
            rc = p.poll()
            text, pos = self._read_new(log, pos)
            if text:
                lines = (partial + text).split("\n")
                partial = lines.pop()
                shown = 0
                for line in lines:
                    line = ANSI.sub("", line).rstrip()
                    if SHOW.search(line) and shown < 40:
                        print("  [{}] {}".format(job, line[:230]), flush = True)
                        shown = shown + 1
            if time.time() - last_hb >= self.heartbeat_s:
                self._heartbeat(job, t0, log)
                last_hb = time.time()
            if rc is not None:
                state = "finished" if rc == 0 else "crashed (exit {})".format(rc)
                break
            if not ignore_deadline and time.time() > self.deadline:
                print("[{}] hard time limit reached: stopping the job.".format(job), flush = True)
                self._kill(p)
                state = "killed_deadline"
                break
            time.sleep(3)
        logf.close()
        dt = time.time() - t0
        self.summary[job] = {"state": state, "minutes": round(dt / 60, 1)}
        self._save_summary()
        print("[{}] {} in {} (total elapsed {})".format(job, state.upper(), _fmt(dt),
                                                        _fmt(self.elapsed())))
        self.print_status(prefix = job + ":")

    @staticmethod
    def _read_new(log, pos):
        try:
            with open(log, "rb") as f:
                f.seek(pos)
                b = f.read()
            return b.decode("utf-8", errors = "replace"), pos + len(b)
        except FileNotFoundError:
            return "", pos

    @staticmethod
    def _kill(p):
        try:
            os.killpg(p.pid, signal.SIGTERM)
            for _ in range(30):
                if p.poll() is not None:
                    return
                time.sleep(1)
            os.killpg(p.pid, signal.SIGKILL)
        except ProcessLookupError:
            pass

    def _heartbeat(self, job, t0, log):
        load = os.getloadavg()[0] if hasattr(os, "getloadavg") else float("nan")
        used, total = _meminfo()
        extra = ""
        try:
            size = log.stat().st_size
            with open(log, "rb") as f:
                f.seek(max(0, size - 4000))
                tail_text = ANSI.sub("", f.read().decode("utf-8", errors = "replace"))
            prog = re.findall(r"\[PROGRESS\] [\d:]+ (.*)", tail_text)
            if job == "tvm_b" or "TaskScheduler" in tail_text:
                extra = self._tuning_progress(log)
            tail = " ".join(tail_text.split())[-170:]
            step = prog[-1][:120] if prog else ""
        except Exception:
            tail, step = "", ""
        print("[HEARTBEAT {}] total {} | {} running {} | load {:.1f} | RAM {:.1f}/{:.1f} GiB | "
              "free disk: working {:.1f} GB, /tmp {:.1f} GB{}\n      step: {}\n      tail: {}".format(
                  time.strftime("%H:%M:%S"), _fmt(self.elapsed()), job, _fmt(time.time() - t0),
                  load, used, total, _free_gb("/kaggle/working" if os.path.isdir("/kaggle/working")
                                              else self.work), _free_gb("/tmp"),
                  (" | " + extra) if extra else "", step, tail), flush = True)

    @staticmethod
    def _tuning_progress(log):
        try:
            text = log.read_text(errors = "replace")
        except Exception:
            return ""
        # Only the current model's tuning run: it starts at its last "Logging directory" line.
        start = text.rfind("Logging directory")
        text = text[start:] if start >= 0 else text
        measured = sum(int(n) for n in re.findall(r"Sending (\d+) valid sample", text))
        picks = re.findall(r'TaskScheduler picks Task #(\d+): "([^"]+)"', text)
        tasks = re.findall(r"Initializing Task #(\d+)", text)
        if not picks and not measured:
            return ""
        last = "task #{} {}".format(picks[-1][0], picks[-1][1][:40]) if picks else ""
        return "MetaSchedule: {} candidates measured, {} tasks initialised, now {}".format(
            measured, len(set(tasks)), last)

    # Status
    def print_status(self, prefix = None):
        st = load_json(self.work / "status_{}.json".format(self.mode), {}) or {}
        rows = [(k, v) for k, v in st.items() if prefix is None or k.startswith(prefix)]
        if not rows:
            return
        for k, v in rows:
            print("    {:8s} {:22s} {:6.1f} min  {}".format(
                v.get("state", "?").upper(), k, v.get("seconds", 0) / 60, v.get("error", "")[:120]))

    def final_summary(self):
        print("=" * 100)
        print("Total elapsed {}. Mode {}, part {}.".format(_fmt(self.elapsed()), self.mode, self.part))
        print("Jobs:")
        for job, v in self.summary.items():
            print("  {:10s} {}".format(job, v))
        print("Tasks:")
        self.print_status()
        st = load_json(self.work / "status_{}.json".format(self.mode), {}) or {}
        failed = [k for k, v in st.items() if v.get("state") != "done"]
        skipped = [j for j, v in self.summary.items() if v.get("state") != "finished"]
        if failed or skipped:
            print("\nNot complete: tasks {} jobs {}. Fix (see logs/run/*.log), then run again with "
                  'this version\'s output attached as an input and RESUME = True; finished tasks '
                  "are skipped.".format(failed, skipped))
        else:
            print("\nAll jobs and tasks finished.")
        for s in ["tvm", "litert", "llamacpp"]:
            v = load_json(self.work / "verification_{}.json".format(s))
            if v:
                bad = [k for k, x in v.items() if x.get("pass") is False]
                print("verification_{}.json: {} checks, failed: {}".format(s, len(v), bad or "none"))
