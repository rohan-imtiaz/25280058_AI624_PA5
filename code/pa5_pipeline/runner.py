"""Runs one job of the PA5 pipeline inside a session's virtual environment.

    python -m pa5_pipeline.runner --job tvm_a --mode full --tutorial /path/pa5_tutorial.ipynb

A job first executes the course tutorial notebook for its session (installs, data,
model export, helpers, verification checks), then runs its assignment tasks in the same
Python process, so every task uses the tutorial's tested helpers.
"""
import argparse
import os
import pathlib
import shutil
import sys
import time

from pa5_pipeline import common
from pa5_pipeline.common import Cfg, load_tutorial, progress, run_task

SESSION_OF = {"tvm_a": "tvm", "tvm_b": "tvm", "litert": "litert",
              "llama_a": "llamacpp", "llama_b": "llamacpp", "llama_c": "llamacpp",
              "llama_d": "llamacpp", "selftest": None}
FIRST_OF_SESSION = {"tvm_a", "litert", "llama_a"}
TASK_KEYS = {"tvm_a": ["T1", "T2.1", "T2.2", "T2.3a"], "tvm_b": ["T2.4", "T2.3b"],
             "litert": ["tutorial_checks", "T3.1", "T3.2", "T3.3"],
             "llama_a": ["prep_gpt2", "T5.1", "T5.2", "T5.3", "T6", "prep_qwen"],
             "llama_b": ["T7.1", "T7.2"], "llama_c": ["T8.1", "T8.2"], "llama_d": ["T9"]}


def job_tasks(job):
    if job.startswith("tvm"):
        from pa5_pipeline import tasks_tvm as t
        return {"tvm_a": [("T1", t.t1), ("T2.1", t.t2_1), ("T2.2", t.t2_2), ("T2.3a", t.t2_3a)],
                "tvm_b": [("T2.4", t.t2_4), ("T2.3b", t.t2_3b)]}[job]
    if job == "litert":
        from pa5_pipeline import tasks_litert as t
        return [("tutorial_checks", t.tutorial_checks), ("T3.1", t.t3_1), ("T3.2", t.t3_2),
                ("T3.3", t.t3_3)]
    if job.startswith("llama"):
        from pa5_pipeline import tasks_llama as t
        return {"llama_a": [("prep_gpt2", t.prep_gpt2), ("T5.1", t.t5_1), ("T5.2", t.t5_2),
                            ("T5.3", t.t5_3), ("T6", t.t6), ("prep_qwen", t.prep_qwen)],
                "llama_b": [("T7.1", t.t7_1), ("T7.2", t.t7_2)],
                "llama_c": [("T8.1", t.t8_1), ("T8.2", t.t8_2)],
                "llama_d": [("T9", t.t9)]}[job]
    raise ValueError(job)


def selftest(work, mode):
    # Exercises the orchestrator's heartbeat and status handling without any framework.
    def ok():
        for i in range(3):
            progress("selftest step {}".format(i))
            sys.stdout.write("[{}]1.{}".format(i, i))
            sys.stdout.flush()
            time.sleep(1)

    def bad():
        raise RuntimeError("intentional failure")
    run_task(work, mode, "selftest:ok", ok)
    run_task(work, mode, "selftest:bad", bad)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--job", required = True, choices = sorted(SESSION_OF))
    ap.add_argument("--mode", default = "full", choices = ["full", "smoke"])
    ap.add_argument("--tutorial", required = False)
    ap.add_argument("--work", default = None, help = "only used by selftest")
    a = ap.parse_args()
    t_start = time.time()

    if a.job == "selftest":
        selftest(pathlib.Path(a.work), a.mode)
        return

    session = SESSION_OF[a.job]
    cfg = Cfg(a.mode)
    # The tutorial decides WORK (e.g. /kaggle/working/ai624_a5); log commands next to it.
    work_guess = (pathlib.Path("/kaggle/working/ai624_a5") if os.path.isdir("/kaggle/working")
                  else pathlib.Path.home() / "ai624" / "work")
    (work_guess / "logs").mkdir(parents = True, exist_ok = True)
    cmd_log = work_guess / "logs" / "commands_{}.txt".format(session)
    common.CMD_LOG = str(cmd_log)

    first = a.job in FIRST_OF_SESSION
    progress("job {} (session {}, mode {}): executing the tutorial notebook".format(
        a.job, session, a.mode))
    g = load_tutorial(
        a.tutorial, session,
        run_tuning = (a.job == "tvm_a" and cfg.full), # tutorial check T8 (about 5-10 min)
        include_summary = first,
        executed_out = (work_guess / "notebooks" / "pa5_tutorial_{}_executed.ipynb".format(session)
                      if first else None),
        cmd_log = str(cmd_log))
    work = pathlib.Path(g["WORK"])
    common.CMD_LOG = str(work / "logs" / "commands_{}.txt".format(session))
    g["_CFG"] = cfg

    # Keep the .pt2 files of each session apart: a .pt2 opens in Model Explorer only with
    # the PyTorch version that wrote it (recorded next to the files).
    if session in ("tvm", "litert") and first:
        dst = work / "model_explorer" / session
        dst.mkdir(parents = True, exist_ok = True)
        for f in ["resnet18.pt2", "gpt2.pt2"]:
            src = work / "models" / f
            if src.exists():
                shutil.copy2(src, dst / f)
        if "torch" in g:
            (dst / "TORCH_VERSION.txt").write_text(
                "pip install ai-edge-model-explorer==0.1.34 torch=={}\n".format(
                    g["torch"].__version__.split("+")[0]))

    tasks = job_tasks(a.job)
    assert [k for k, _ in tasks] == TASK_KEYS[a.job], "TASK_KEYS out of date"
    for key, fn in tasks:
        run_task(work, a.mode, "{}:{}".format(a.job, key), fn, g, cfg)
    progress("job {} finished in {:.1f} min".format(a.job, (time.time() - t_start) / 60))


if __name__ == "__main__":
    main()
