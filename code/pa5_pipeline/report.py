"""Builds figures, a pre-filled results draft, a README, and the submission ZIP from the
JSON results of all jobs. Runs in the base Kaggle Python (numpy + matplotlib).

    python -m pa5_pipeline.report --work /kaggle/working/ai624_a5 --mode full --code <code dir>
"""
import argparse
import collections
import json
import os
import pathlib
import re
import shutil
import traceback
import zipfile

from pa5_pipeline.common import load_json, md_table as _md_table


def md_table(headers, rows, floatfmt = "{:.4g}"):
    # Op names such as "<built-in function getitem>" would be read as HTML tags.
    def esc(v):
        return v.replace("<", "&lt;").replace(">", "&gt;") if isinstance(v, str) else v
    return _md_table([esc(h) for h in headers], [[esc(v) for v in r] for r in rows], floatfmt)

MAX_FILE_MB = 50


# Utils
def f(x, fmt = "{:.3g}"):
    if x is None:
        return "–"
    if isinstance(x, float):
        return fmt.format(x)
    return str(x)


def ms(lat):
    return lat.get("median_ms") if isinstance(lat, dict) else None


class Ctx:
    def __init__(self, work, mode):
        self.work = pathlib.Path(work)
        self.mode = mode
        self.out = self.work / "report"
        self.figs = self.out / "figures"
        self.figs.mkdir(parents = True, exist_ok = True)
        self.status = load_json(self.work / "status_{}.json".format(mode), {}) or {}
        self._r = {}

    def R(self, name):
        if name not in self._r:
            self._r[name] = load_json(self.work / "results" / "{}.json".format(name), {}) or {}
        return self._r[name]


def lscpu_field(text, key):
    m = re.search(r"^{}:\s*(.*)$".format(re.escape(key)), text or "", re.M)
    return m.group(1).strip() if m else None


def pareto(points, x_better_low = True):
    """points: list of (label, x, ppl). Lower ppl is better; x lower (size) or higher (speed)."""
    out = []
    for l, x, p in points:
        dominated = False
        for l2, x2, p2 in points:
            if l2 == l:
                continue
            xb = x2 <= x if x_better_low else x2 >= x
            xs = x2 < x if x_better_low else x2 > x
            if xb and p2 <= p and (xs or p2 < p):
                dominated = True
                break
        if not dominated:
            out.append(l)
    return out


# Figures
def figures(c):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    made = {}
    t71, t72, t81 = c.R("T7.1"), c.R("T7.2"), c.R("T8.1")
    preds = t71.get("predictions", {})

    def meas(fam, t, th, test_prefix):
        e = t72.get("{}_{}_t{}".format(fam, t, th))
        if not e:
            return None
        for r in e["rows"]:
            if r["test"].startswith(test_prefix):
                return r["tps"]
        return None

    # Predicted vs measured decode speed
    pts = []
    for key, p in preds.items():
        fam, t = key.split("_", 1)
        for th in ("1", "2"):
            m = meas(fam, t, th, "tg")
            pr = (p.get("pred_tg_tps") or {}).get(th)
            if m and pr:
                pts.append((fam, t, th, pr, m))
    if pts:
        fig, ax = plt.subplots(figsize = (6.5, 5))
        for fam, mk in [("qwen", "o"), ("gpt2", "s")]:
            for th, col in [("1", "tab:blue"), ("2", "tab:orange")]:
                sel = [(pr, m, t) for fa, t, h, pr, m in pts if fa == fam and h == th]
                if sel:
                    ax.scatter([s[0] for s in sel], [s[1] for s in sel], marker = mk, color = col,
                               label = "{} , {} thread(s)".format("Qwen2.5-1.5B" if fam == "qwen" else "GPT-2", th))
                    for pr, m, t in sel:
                        ax.annotate(t, (pr, m), fontsize = 7, xytext = (3, 3), textcoords = "offset points")
        lo = min(min(p[3], p[4]) for p in pts) * 0.7
        hi = max(max(p[3], p[4]) for p in pts) * 1.4
        ax.plot([lo, hi], [lo, hi], "k--", lw = 1, label = "measured = predicted bound")
        ax.set_xscale("log")
        ax.set_yscale("log")
        ax.set_xlabel("Predicted decode upper bound (tokens/s) = bandwidth / bytes per token")
        ax.set_ylabel("Measured decode speed, llama-bench tg (tokens/s)")
        ax.set_title("T7.2: predicted vs measured decode speed")
        ax.legend(fontsize = 8)
        ax.grid(True, which = "both", alpha = 0.3)
        p = c.figs / "T7.2_pred_vs_measured_decode.png"
        fig.tight_layout()
        fig.savefig(p, dpi = 150)
        plt.close(fig)
        made["pred_vs_meas"] = p

    # Throughput vs bits per weight (Qwen)
    rows = []
    for t in ["F16", "Q8_0", "Q4_K_M", "Q2_K"]:
        p = preds.get("qwen_" + t)
        if not p:
            continue
        for th in ("1", "2"):
            rows.append((t, p["bpw_actual"], th, meas("qwen", t, th, "pp"), meas("qwen", t, th, "tg")))
    if rows:
        fig, axes = plt.subplots(1, 2, figsize = (11, 4.5))
        for ax, idx, lab in [(axes[0], 3, "Prompt processing pp512 (tokens/s)"),
                             (axes[1], 4, "Decode tg128 (tokens/s)")]:
            for th, col in [("1", "tab:blue"), ("2", "tab:orange")]:
                sel = sorted([r for r in rows if r[2] == th and r[idx]], key = lambda r: r[1])
                ax.plot([r[1] for r in sel], [r[idx] for r in sel], "o-", color = col,
                        label = "{} thread(s)".format(th))
                for r in sel:
                    ax.annotate(r[0], (r[1], r[idx]), fontsize = 7, xytext = (3, 3), textcoords = "offset points")
            ax.set_xlabel("Actual bits per weight (file bytes x 8 / parameters)")
            ax.set_ylabel(lab)
            ax.grid(True, alpha = 0.3)
            ax.legend(fontsize = 8)
        fig.suptitle("T7.2: Qwen2.5-1.5B throughput vs bits per weight (llama-bench, CPU)")
        p = c.figs / "T7.2_throughput_vs_bpw.png"
        fig.tight_layout()
        fig.savefig(p, dpi = 150)
        plt.close(fig)
        made["tp_vs_bpw"] = p

    # Roofline (2 threads)
    cpu = t71.get("cpu", {})
    bw2 = (t71.get("bandwidth", {}).get("used_GBps") or {}).get("2")
    if preds and bw2 and cpu.get("peak_gflops_per_core"):
        peak = 2 * cpu["peak_gflops_per_core"]
        fig, ax = plt.subplots(figsize = (6.5, 5))
        import numpy as np
        ai = np.logspace(-1, 4, 200)
        ax.plot(ai, np.minimum(peak, ai * bw2), "k-", label = "roofline (2 threads): min(peak, AI x BW)")
        for key, p in preds.items():
            if not key.startswith("qwen"):
                continue
            t = key.split("_", 1)[1]
            tg = meas("qwen", t, "2", "tg")
            pp = meas("qwen", t, "2", "pp")
            if tg:
                ax.scatter(p["ai_decode"], tg * p["flops_per_token_decode"] / 1e9, marker = "o", color = "tab:blue")
                ax.annotate("decode " + t, (p["ai_decode"], tg * p["flops_per_token_decode"] / 1e9), fontsize = 7)
            if pp:
                gfl = pp * p["flops_prefill"] / p["prefill_tokens"] / 1e9
                ax.scatter(p["ai_prefill"], gfl, marker = "^", color = "tab:red")
                ax.annotate("prefill " + t, (p["ai_prefill"], gfl), fontsize = 7)
        ax.set_xscale("log")
        ax.set_yscale("log")
        ax.set_xlabel("Arithmetic intensity (FLOP / byte of weights read)")
        ax.set_ylabel("Achieved throughput (GFLOP/s)")
        ax.set_title("T7.3: roofline, Qwen2.5-1.5B (peak is an analytical estimate)")
        ax.grid(True, which = "both", alpha = 0.3)
        ax.legend(fontsize = 8)
        p = c.figs / "T7.3_roofline.png"
        fig.tight_layout()
        fig.savefig(p, dpi = 150)
        plt.close(fig)
        made["roofline"] = p

    # Perplexity vs size and vs decode speed
    tab = t81_table(c)
    if tab:
        for key, xi, xl, low, fname in [("size", 2, "File size (MB)", True, "T8.1_ppl_vs_size.png"),
                                        ("speed", 3, "Decode speed, 2 threads (tokens/s)", False,
                                         "T8.1_ppl_vs_speed.png")]:
            sel = [r for r in tab if r[xi] is not None and r[1] is not None]
            if not sel:
                continue
            front = pareto([(r[0], r[xi], r[1]) for r in sel], x_better_low = low)
            fig, ax = plt.subplots(figsize = (6.5, 4.5))
            for r in sel:
                on = r[0] in front
                ax.scatter(r[xi], r[1], color = "tab:red" if on else "tab:gray", s = 40 if on else 25)
                ax.annotate(r[0], (r[xi], r[1]), fontsize = 8, xytext = (4, 3), textcoords = "offset points")
            fr = sorted([r for r in sel if r[0] in front], key = lambda r: r[xi])
            ax.plot([r[xi] for r in fr], [r[1] for r in fr], "r--", lw = 1, label = "Pareto front")
            ax.set_xlabel(xl)
            ax.set_ylabel("WikiText-2 perplexity (-c 512, 40 chunks)")
            ax.set_title("T8.1: Qwen2.5-1.5B perplexity vs {}".format(key))
            ax.grid(True, alpha = 0.3)
            ax.legend(fontsize = 8)
            p = c.figs / fname
            fig.tight_layout()
            fig.savefig(p, dpi = 150)
            plt.close(fig)
            made["ppl_" + key] = (p, front)

    # Part A latency comparison
    lat = t42_rows(c)
    if lat:
        fig, ax = plt.subplots(figsize = (8, 4.5))
        labels = [r[0] for r in lat]
        import numpy as np
        x = np.arange(len(labels))
        for i, (model, col) in enumerate([("ResNet-18", "tab:blue"), ("GPT-2", "tab:orange")]):
            vals = [r[1 + i] or 0 for r in lat]
            ax.bar(x + (i - 0.5) * 0.38, vals, 0.38, label = model, color = col)
        ax.set_xticks(x)
        ax.set_xticklabels(labels, rotation = 15, fontsize = 8)
        ax.set_yscale("log")
        ax.set_ylabel("Median latency, batch 1, 2 threads (ms, log scale)")
        ax.set_title("T4.2: CPU latency by stack")
        ax.legend()
        ax.grid(True, axis = "y", alpha = 0.3)
        p = c.figs / "T4.2_latency.png"
        fig.tight_layout()
        fig.savefig(p, dpi = 150)
        plt.close(fig)
        made["t42"] = p
    return made


def t81_table(c):
    t81, t72 = c.R("T8.1"), c.R("T7.2")
    if not t81:
        return []
    rows = []
    for t in ["F16", "Q8_0", "Q6_K", "Q4_K_M", "Q3_K_M", "Q2_K"]:
        ppl = (t81.get("ppl_" + t) or {}).get("ppl")
        size = (t81.get("size_" + t) or {}).get("mb")
        tg = None
        e = t72.get("qwen_{}_t2".format(t))
        if e:
            tg = next((r["tps"] for r in e["rows"] if r["test"].startswith("tg")), None)
        elif t81.get("tg_" + t):
            tg = next((r["tps"] for r in t81["tg_" + t] if r["test"].startswith("tg")), None)
        rows.append((t, ppl, size, tg, (t81.get("size_" + t) or {}).get("bpw")))
    return rows


def t42_rows(c):
    t24, t23, t32, t33 = c.R("T2.4"), c.R("T2.3"), c.R("T3.2"), c.R("T3.3")
    if not (t24 or t32):
        return []

    def g2(d, *keys):
        for k in keys:
            if not isinstance(d, dict):
                return None
            d = d.get(k)
        return d
    rows = [("PyTorch eager", ms(g2(t24, "resnet18", "latency_pytorch_eager")),
             ms(g2(t24, "gpt2", "latency_pytorch_eager"))),
            ("TVM fused + DLight (untuned)", ms(g2(t23, "resnet18", "dlight", "latency")),
             ms(g2(t23, "gpt2", "dlight", "latency"))),
            ("TVM MetaSchedule-tuned", ms(g2(t24, "resnet18", "latency_tvm_tuned")),
             ms(g2(t24, "gpt2", "latency_tvm_tuned"))),
            ("LiteRT FP32 XNNPACK", ms(g2(t32, "resnet18", "xnnpack", "latency_python")),
             ms(g2(t32, "gpt2", "xnnpack", "latency_python"))),
            ("LiteRT FP32 built-in", ms(g2(t32, "resnet18", "builtin", "latency_python")),
             ms(g2(t32, "gpt2", "builtin", "latency_python"))),
            ("LiteRT INT8 XNNPACK", ms(g2(t33, "resnet18", "int8", "latency_xnnpack")),
             ms(g2(t33, "gpt2", "int8", "latency_xnnpack")))]
    return rows


# Sections
def s_env(c):
    out = []
    for s in ["tvm", "litert", "llamacpp"]:
        p = c.work / "env_{}.txt".format(s)
        if not p.exists():
            continue
        t = p.read_text()
        mem = re.search(r"^Mem:\s+(\S+)", t, re.M)
        pkgs = [" ".join(l.split()) for l in t.splitlines()
                if re.match(r"^[A-Za-z][\w.-]*[A-Za-z0-9]\s+\d[\w.+-]*\s*$", l.strip())]
        out.append("- **{}** session: CPU `{}`, {} vCPUs ({} threads/core), RAM {}, L1d {}, L2 {}, L3 {}, "
                   "Python {}. Packages: {}".format(
                       s, lscpu_field(t, "Model name"), lscpu_field(t, "CPU(s)"),
                       lscpu_field(t, "Thread(s) per core"), mem.group(1) if mem else "?",
                       lscpu_field(t, "L1d cache"), lscpu_field(t, "L2 cache"), lscpu_field(t, "L3 cache"),
                       (re.search(r"python: (\S+)", t) or [None, "?"])[1], "; ".join(pkgs)))
    ver = load_json(c.work / "verification_llamacpp.json", {}) or {}
    g2 = (ver.get("G2 version") or {}).get("detail", "")
    out.append("- llama.cpp: tag b12223, {}; build: `cmake -B build -DCMAKE_BUILD_TYPE=Release "
               "-DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF` (native CPU flags, OpenMP), targets llama-simple "
               "llama-bench llama-quantize llama-perplexity llama-imatrix llama-eval-callback.".format(g2[:120]))
    sup = load_json(c.work / "verification_litert_supplement.json")
    if sup:
        checks = sup.get("checks_on_tanh_gelu_tiny_model", {})
        out.append("- LiteRT tutorial checks L2-L5: {}. Repeated on the same tiny model with tanh-approximated "
                   "GELU (the form GPT-2 uses): {} (`verification_litert_supplement.json`). ResNet-18 and "
                   "GPT-2 conversions are unaffected.".format(
                       sup.get("reason"), ", ".join("{} {}".format(k.split()[0], "PASS" if v["pass"] else "FAIL")
                                                    for k, v in checks.items())))
    t71 = c.R("T7.1").get("cpu", {})
    if t71:
        out.append("- Cache sizes (lscpu, llama.cpp session): L1d {}, L2 {}, L3 {}.".format(
            t71.get("L1d"), t71.get("L2"), t71.get("L3")))
    out.append("- Changes to the setup: everything ran unattended in one Kaggle CPU notebook "
               "(`pa5_run_all.ipynb`). Each session (tvm, litert, llamacpp) runs in its own virtual "
               "environment, as `setup_local.sh` does, and each job executes the unmodified course "
               "tutorial notebook first (installs, data, export, helpers, verification), then the "
               "assignment tasks. Threads: `NUM_THREADS = 2` (OMP/TVM env vars, "
               "`torch.set_num_threads(2)`, LiteRT `num_threads=2`, llama.cpp `-t 2`); accuracy-only "
               "llama.cpp runs (perplexity, imatrix, quantize) use all vCPUs.")
    return "\n".join(out)


def s_t11(c):
    r = c.R("T1")
    if not r:
        return None
    o = ['Counting choice: **{}**. Operator nodes are graph nodes with `op == "call_function"`.'.format(
        r.get("count_choice")), ""]
    o.append(md_table(["Model", "Parameters", "Op nodes (exported)", "Op nodes (after run_decompositions)",
                       "Max abs diff exported vs eager", "Inputs checked"],
                      [[n, "{:,}".format(r[n]["params"]), r[n]["total_ops_exported"],
                        r[n]["total_ops_decomposed"], f(r[n]["max_abs_diff"], "{:.2e}"),
                        r[n]["n_inputs_checked"]] for n in ["resnet18", "gpt2"] if n in r]))
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        o.append("\n**{}: 10 most frequent operators** (after decompositions; exported counts in brackets)\n".format(n))
        he = r[n]["hist_exported"]
        o.append(md_table(["ATen operator", "Count"], [[k, v] for k, v in r[n]["top10_decomposed"]]))
        o.append("\nAs exported: " + ", ".join("{} ({})".format(k, v) for k, v in r[n]["top10_exported"]))
    if "gpt2" in r:
        a = r["gpt2"].get("block0_attn_decomposed") or {}
        ae = r["gpt2"].get("block0_attn_exported") or {}
        o.append("\n**ATen operators in one GPT-2 attention block** (`m.transformer.h.0.attn`, from "
                 "`nn_module_stack`):\n")
        o.append(md_table(["Operator", "Count (decomposed)"], sorted(a.items(), key = lambda kv: -kv[1])))
        o.append("\nAs exported: " + ", ".join("{} ({})".format(k, v) for k, v in
                                              sorted(ae.items(), key = lambda kv: -kv[1])))
        o.append("\nChanges needed to export GPT-2: " + "; ".join(r.get("gpt2_export_notes", [])) + ".")
    return "\n".join(o)


def s_t12(c):
    r = c.R("T1")
    o = ["> ✍️ Add the two Model Explorer screenshots (files in `ai624_a5/model_explorer/tvm/`; install "
         "the PyTorch version in `TORCH_VERSION.txt` there) and label residual adds, BatchNorm / "
         "LayerNorm and the softmax.", ""]
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        fl = r[n].get("flops_by_op") or {}
        tot = sum(fl.values()) or 1
        o.append("**{}** FLOPs by operator (PyTorch FlopCounterMode, total {:.2f} GFLOP): ".format(
            n, tot / 1e9) + ", ".join("{} {:.1%}".format(k, v / tot) for k, v in
                                     sorted(fl.items(), key = lambda kv: -kv[1])))
    o.append("\nPrediction (draft): convolutions dominate ResNet-18 and the linear layers (addmm/mm) "
             "dominate GPT-2, because they hold almost all FLOPs above; element-wise ops and "
             "normalization are memory-bound but small. Revisited in T2.4 and T3.2.")
    return "\n".join(o)


def s_t21(c):
    r, t1 = c.R("T2.1"), c.R("T1")
    if not r:
        return None
    o = [md_table(["Model", "ATen ops (exported)", "ATen ops (decomposed)", "Relax ops in main",
                   "Parameters as inputs"],
                  [[n, (t1.get(n) or {}).get("total_ops_exported"), (t1.get(n) or {}).get("total_ops_decomposed"),
                    r[n]["relax_ops_total"], r[n]["n_params"]] for n in ["resnet18", "gpt2"] if n in r])]
    for n in ["resnet18", "gpt2"]:
        if n in r:
            top = sorted(r[n]["relax_op_hist"].items(), key = lambda kv: -kv[1])[:12]
            o.append("\n{} Relax operators: ".format(n) + ", ".join("{} ({})".format(k, v) for k, v in top))
    for n in ["resnet18", "gpt2"]:
        if n in r:
            ex = "\n".join(r[n]["excerpt"].splitlines()[:40])
            o.append("\n**{} block (excerpt; full text in `ir/T2.1_{}_block_excerpt.py`)**\n```python\n{}\n```".format(
                n, n, ex))
    ann = (r.get("gpt2") or r.get("resnet18") or {}).get("annotation_examples", [])
    o.append("\nEvery Relax value carries a static struct info, e.g. " + ", ".join("`{}`".format(a) for a in ann[:3]) +
             ": full shape and dtype, known at compile time.")
    o.append("\n> ✍️ Explain differences: the importer runs `run_decompositions()`; one ATen op can become "
             "several Relax ops (e.g. linear -> permute_dims + matmul + add) and some (dropout, "
             "_assert_tensor_metadata, getitem) disappear.")
    return "\n".join(o)


def s_t22(c):
    r = c.R("T2.2")
    if not r:
        return None
    o = []
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        o.append("\n**{}**\n".format(n))
        o.append(md_table(["Stage", "High-level Relax ops in main", "R.call_tir sites", "Fused fn calls",
                           "PrimFuncs"],
                          [[s, d["relax_ops"], d["call_tir"], d["fused_fn_calls"], d["primfuncs"]]
                           for s, d in r[n]["rows"]]))
        o.append("\nOperator patterns (AnnotateTIROpPattern): " + ", ".join(
            "{} {}".format(v, k) for k, v in r[n]["pattern_hist"].items()))
    if "gpt2" in r:
        o.append("\n**Three fused GPT-2 PrimFuncs and the operators they contain**\n")
        o.append(md_table(["Fused PrimFunc", "Original operators (pattern)"],
                          [[e["fused"], ", ".join("{} ({})".format(a, b) for a, b in e["ops"])]
                           for e in r["gpt2"]["examples"]]))
        o.append("\n**Unfused kernels after FuseTIR (GPT-2)**\n")
        o.append(md_table(["Kernel", "Calls", "Pattern"],
                          sorted([[k, v["calls"], v["pattern"]] for k, v in r["gpt2"]["unfused"].items()],
                                 key = lambda x: -x[1])[:25]))
        o.append("\n> ✍️ Explain: ElemWise/Broadcast/Injective ops fuse into a neighbour, OutEWiseFusable "
                 "ops (matmul) absorb following element-wise ops, while CommReduce (softmax, layer_norm "
                 "parts) and Opaque ops end a group; injective ops on weights (permute_dims) stay alone.")
    return "\n".join(o)


def s_t23(c):
    r = c.R("T2.3")
    if not r:
        return None
    o = ["Target: `{}`".format(r.get("target"))]
    rows = []
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        for v in ["unscheduled", "dlight", "tuned"]:
            d = r[n].get(v)
            if not d:
                continue
            ts, cg = d.get("tir_summary", {}), d.get("codegen", {})
            mk = cg.get("markers_kernel", {})
            rows.append([n, r[n].get("kernel", "")[:45], v, f(d.get("kernel_ms")), ts.get("parallel"),
                         ts.get("vectorized"), mk.get("ymm"), mk.get("zmm"), mk.get("vfmadd"),
                         cg.get("parallel_launch_refs")])
    o.append(md_table(["Model", "Kernel", "Build", "Kernel ms/call-run", "T.parallel", "T.vectorized",
                       "ymm refs", "zmm refs", "vfmadd", "ParallelLaunch"], rows))
    for n in ["resnet18", "gpt2"]:
        d = (r.get(n) or {}).get("tuned") or {}
        cg = d.get("codegen", {})
        if cg:
            o.append("\n{} tuned kernel, top vector instructions: ".format(n) + ", ".join(
                "{} ({})".format(a, b) for a, b in cg.get("vector_mnemonics_top", [])[:10]))
            o.append("\n```asm\n{}\n```".format(cg.get("asm_excerpt", "")[:1500]))
        d0 = (r.get(n) or {}).get("unscheduled") or {}
        if d0.get("tir_excerpt"):
            o.append("\n{} unscheduled TensorIR (auto-annotated; full: `ir/T2.3_{}_unscheduled_*_tir_annotated.py`)\n"
                     "```python\n{}\n```".format(n, n, "\n".join(d0["tir_excerpt"].splitlines()[:45])))
    o.append("\n> ✍️ Explain how the schedule changed the loops (tiling, parallel outer loop, vectorized inner "
             "loop) and why latency dropped (multi-core + SIMD + cache-friendly tiles).")
    return "\n".join(o)


def s_t24(c):
    r, t23 = c.R("T2.4"), c.R("T2.3")
    if not r:
        return None
    o = []
    rows = []
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        cr = r[n]["correctness"]
        rows.append([n, f(cr.get("max_abs_logit_err"), "{:.2e}"),
                     f(cr.get("top1_agreement")) if n == "resnet18" else f(cr.get("argmax_agreement")),
                     "20 images" if n == "resnet18" else "128 positions"])
    o.append(md_table(["Model", "Max abs logit error vs PyTorch", "Top-1 / argmax agreement", "Over"], rows))
    rows = []
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        tu = r[n]["tuning"]
        rows.append([n, f(ms(r[n]["latency_pytorch_eager"])), f(ms((t23.get(n) or {}).get("dlight", {}).get("latency"))),
                     f(ms(r[n]["latency_tvm_tuned"])), "{} trials ({} / task), {:.1f} min".format(
                         tu.get("tune_trials"), tu.get("trials_per_task"), tu.get("tune_seconds", 0) / 60),
                     f(tu.get("compile_from_records_s"))])
    o.append("\n" + md_table(["Model", "PyTorch eager (ms)", "TVM fused+DLight (ms)", "TVM tuned (ms)",
                              "MetaSchedule budget, tuning time", "Compile from records (s)"], rows))
    o.append("\nAll latencies: median, 2 threads, batch 1; untuned GPT-2 uses 2 warm-up + 5 timed runs "
             "(~30 s per run), as allowed.")
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        o.append("\n**{} top 5 kernels (tuned)** - conv/matmul share of kernel time: {:.1%}\n".format(
            n, r[n].get("conv_matmul_fraction") or 0))
        o.append(md_table(["Kernel", "ms/run", "calls/run", "% of kernel time"],
                          [[k[:60], f(m_), cl, "{:.1%}".format(m_ / r[n]["kernel_total_ms"])]
                           for k, m_, cl in r[n]["top5"]]))
    o.append("\n> ✍️ Compare with your T1.2 prediction.")
    return "\n".join(o)


def s_t31(c):
    r = c.R("T3.1")
    if not r:
        return None
    o = [md_table(["Model", "Conversion time (s)", ".tflite size (MB)", "Max abs logit error",
                   "Top-1 / argmax agreement", "LiteRT ops", "TRANSPOSE ops"],
                  [[n, f(r[n]["convert_seconds"]), f(r[n]["size_mb"]), f(r[n]["verify"]["max_abs_logit_err"], "{:.2e}"),
                    f(r[n]["verify"].get("top1_agreement", r[n]["verify"].get("argmax_agreement"))),
                    r[n]["total_ops"], r[n]["n_transpose"]] for n in ["resnet18", "gpt2"] if n in r])]
    for n in ["resnet18", "gpt2"]:
        if n in r:
            o.append("\n**{} operator histogram**\n".format(n))
            o.append(md_table(["LiteRT op", "Count"], sorted(r[n]["hist"].items(), key = lambda kv: -kv[1])))
    t1 = c.R("T1")
    if "resnet18" in t1 and "resnet18" in r:
        h = t1["resnet18"]["hist_decomposed"]
        relu = sum(v for k, v in h.items() if "relu" in k)
        bn = sum(v for k, v in h.items() if "batch_norm" in k)
        o.append("\nFusion evidence (ResNet-18): ATen has {} relu and {} batch_norm nodes; LiteRT has {} RELU "
                 "and no BatchNorm op, i.e. ReLU became a fused activation of CONV_2D/ADD and BatchNorm "
                 "was folded into the convolution weights.".format(relu, bn, r["resnet18"]["hist"].get("RELU", 0)))
    stages = (r.get("gpt2") or r.get("resnet18") or {}).get("stages", [])
    o.append("\nConversion stages from the converter log:\n" + "\n".join("- " + s for s in stages))
    o.append("\n> ✍️ Show one fused op, one decomposed op (e.g. GELU/LayerNorm in GPT-2) and one "
             "TRANSPOSE in Model Explorer. MLIR: StableHLO -> TFL dialect inside the converter; the "
             ".tflite FlatBuffer stores only the final op graph + weights.")
    return "\n".join(o)


def s_t32(c):
    r = c.R("T3.2")
    if not r:
        return None
    rows = []
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        for tag in ["xnnpack", "builtin"]:
            bm = r[n][tag]["benchmark_model"]
            rows.append([n, tag, f(ms(r[n][tag]["latency_python"])),
                         f(bm["avg_inference_us"] / 1000 if bm.get("avg_inference_us") else None),
                         bm.get("partitions") if tag == "xnnpack" else "–",
                         ", ".join("{}x{}".format(k, v) for k, v in bm.get("fallback_ops", {}).items())
                         if tag == "xnnpack" else "–"])
    o = [md_table(["Model", "Kernels", "Python Interpreter median (ms)", "benchmark_model avg (ms)",
                   "Delegate partitions", "Ops left on built-in kernels"], rows)]
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        o.append("\n{} delegation: {}".format(n, r[n]["xnnpack"]["benchmark_model"].get("delegation")))
        for tag in ["xnnpack", "builtin"]:
            top = r[n][tag]["benchmark_model"].get("top5_by_type", [])
            o.append("\n**{} top 5 operator types ({})**\n".format(n, tag))
            o.append(md_table(["Node type", "Count", "avg ms", "%"],
                              [[t["type"], f(t["count"]), f(t["avg_ms"]), f(t["pct"])] for t in top]))
    o.append("\n> ✍️ Why partitions matter: each partition boundary hands tensors between XNNPACK and the "
             "interpreter, prevents fusion across it, and adds dispatch overhead.")
    return "\n".join(o)


def s_t33(c):
    r = c.R("T3.3")
    if not r:
        return None
    rows = []
    for n in ["resnet18", "gpt2"]:
        if n not in r:
            continue
        acc = r[n].get("accuracy") or {}
        ppl = r[n].get("perplexity") or {}
        for tag in ["fp32", "int8"]:
            if n == "resnet18":
                q = "top-1 agreement with FP32: {}; Imagenette top-1: {}".format(
                    "1.0 (reference)" if tag == "fp32" else f(acc.get("top1_agreement_int8_vs_fp32")),
                    f(acc.get("imagenette_top1_" + tag)))
            else:
                q = "perplexity {} (PyTorch {})".format(f(ppl.get(tag), "{:.3f}"), f(ppl.get("pytorch"), "{:.3f}"))
            rows.append([n, tag.upper(), f(r[n][tag]["size_mb"]), f(ms(r[n][tag]["latency_xnnpack"])), q,
                         r[n][tag]["total_ops"]])
    o = [md_table(["Model", "Format", "Size (MB)", "Latency XNNPACK, 2 threads (ms)", "Accuracy", "Ops"], rows)]
    for n in ["resnet18", "gpt2"]:
        if n in r:
            a, b = r[n]["fp32"]["hist"], r[n]["int8"]["hist"]
            diff = {k: (a.get(k, 0), b.get(k, 0)) for k in set(a) | set(b) if a.get(k, 0) != b.get(k, 0)}
            o.append("\n{} op changes FP32 -> INT8: {}; tensor dtypes INT8 model: {}".format(
                n, diff or "none (same ops, INT8 weights)", r[n]["int8"]["tensor_dtypes"]))
    o.append("\n> ✍️ Which model gained more and why (weight bytes vs compute; dynamic-range kernels "
             "quantize activations at run time).")
    return "\n".join(o)


def s_t41(c):
    t1, t21, t22, t24, t31, t32 = (c.R(x) for x in ["T1", "T2.1", "T2.2", "T2.4", "T3.1", "T3.2"])
    o = []
    for n in ["resnet18", "gpt2"]:
        try:
            bm = t32[n]["xnnpack"]["benchmark_model"]
            rows = [
                ["Framework graph", "ExportedProgram (.pt2): {} ATen ops (decomposed)".format(t1[n]["total_ops_decomposed"]),
                 "same ExportedProgram", "graph printout, Model Explorer"],
                ["High-level IR", "Relax `main`: {} ops".format(t21[n]["relax_ops_total"]),
                 "StableHLO / TFL MLIR inside the converter (not saved); stages in log",
                 "`mod.show()` / converter log"],
                ["Lowered IR", "TensorIR: {} PrimFuncs after FuseTIR+DCE".format(t22[n]["n_final_primfuncs"]),
                 ".tflite FlatBuffer: {} built-in ops".format(t31[n]["total_ops"]),
                 "IR text dumps / Model Explorer"],
                ["Kernels", "{} generated kernels (LLVM, host CPU)".format(t24[n]["n_distinct_kernels"]),
                 "XNNPACK delegate ops ({} in run order) + built-in fallbacks".format(len(bm.get("run_order", []))),
                 "LLVM IR / asm dumps; benchmark_model"],
                ["Dispatch / profile", "{} kernel calls per run (Relax VM)".format(t24[n]["n_kernel_calls_per_run"]),
                 "{} delegate partition(s); {} profiled ops".format(bm.get("partitions"), len(bm.get("run_order", []))),
                 "profile_vm / benchmark_model --enable_op_profiling"],
            ]
            o.append("\n**{}**\n".format(n))
            o.append(md_table(["Level", "TVM", "LiteRT", "How inspected"], rows))
        except Exception as e:
            o.append("\n{}: incomplete ({})".format(n, repr(e)[:100]))
    return "\n".join(o)


def s_t42(c):
    rows = t42_rows(c)
    if not rows:
        return None
    o = [md_table(["Stack", "ResNet-18 (ms)", "GPT-2 (ms)"], [[a, f(b), f(cc)] for a, b, cc in rows])]
    t24, t31, t33 = c.R("T2.4"), c.R("T3.1"), c.R("T3.3")
    prep = []
    for n in ["resnet18", "gpt2"]:
        tu = (t24.get(n) or {}).get("tuning", {})
        prep.append([n, "{:.1f} min tuning + {:.1f} s compile".format(tu.get("tune_seconds", 0) / 60,
                                                                     tu.get("compile_from_records_s") or 0),
                     f((t31.get(n) or {}).get("convert_seconds")), f((t33.get(n) or {}).get("quantize_seconds"))])
    o.append("\n" + md_table(["Model", "TVM tuning + compilation", "LiteRT conversion (s)",
                              "INT8 quantization (s)"], prep))
    o.append("\n![T4.2](figures/T4.2_latency.png)")
    return "\n".join(o)


def s_t43(c):
    rows = t42_rows(c)
    if not rows:
        return None
    d = {r[0]: r for r in rows}
    o = []
    for i, n in [(1, "ResNet-18"), (2, "GPT-2")]:
        tv = d["TVM MetaSchedule-tuned"][i]
        lr = d["LiteRT FP32 XNNPACK"][i]
        if tv and lr:
            o.append("- {}: TVM tuned {:.2f} ms vs LiteRT/XNNPACK {:.2f} ms -> {} faster by {:.2f}x.".format(
                n, tv, lr, "TVM" if tv < lr else "LiteRT", max(tv, lr) / min(tv, lr)))
    o.append("\n> ✍️ Explain with the top kernels from T2.4/T3.2; compile/conversion vs load/run-time "
             "decisions; new-op question (TVM generates a kernel from TensorIR; XNNPACK would fall back "
             "to a built-in kernel and split the graph).")
    return "\n".join(o)


def s_t51(c):
    r = c.R("T5.1")
    if not r:
        return None
    rows = [[m["hf"], m["gguf"] or "–", "x".join(map(str, m["hf_shape"])), m.get("gguf_ne", "–"), m["status"]]
            for m in r["mapping"] if not re.match(r"(transformer\.)?h\.([1-9]|1\d)\.", m["hf"])]
    o = ["{} GGUF tensors, {:.1f} MB ({:.1f} MB tensor data). Mapping for the non-block tensors and block 0 "
         "(blocks 1-11 follow the same pattern):\n".format(r["n_tensors"], r["file_mb"], r["tensor_mb"])]
    o.append(md_table(["Hugging Face", "GGUF", "HF shape", "GGUF ne (ggml order)", "Status"], rows))
    o.append("\nStatus counts over all tensors: {}. GGUF tensors not taken from a HF tensor: {}. "
             "Tied LM head (no output.weight): {}.".format(r["status_counts"], r["gguf_not_from_hf"] or "none",
                                                          r.get("note_tied_output")))
    keys = list(r["metadata"].keys())
    o.append("\nMetadata keys ({}): {}".format(len(keys), ", ".join("`{}`".format(k) for k in keys)))
    t31, t24 = c.R("T3.1"), c.R("T2.4")
    o.append("\n" + md_table(["Content", "GGUF (gpt2-f32.gguf, {:.0f} MB)".format(r["file_mb"]),
                              ".tflite ({} MB)".format(f((t31.get("gpt2") or {}).get("size_mb"))),
                              "TVM executable (.so, {} MB)".format(f((t24.get("gpt2") or {}).get("exported_library_mb")))],
                             [["Weights", "yes (F32 here; quantized blocks in other files)", "yes (constant buffers)",
                               "no (keep_params_as_input: passed at run time)"],
                              ["Graph", "no (built in C++ from general.architecture)", "yes (FlatBuffer op list)",
                               "yes (Relax VM bytecode)"],
                              ["Generated code", "no", "no (kernels live in the runtime / XNNPACK)",
                               "yes (LLVM-compiled kernels)"],
                              ["Tokenizer", "yes (tokenizer.ggml.*)", "no", "no"],
                              ["Hyperparameters", "yes (gpt2.* keys)", "implicit in shapes", "implicit in shapes"]]))
    return "\n".join(o)


def s_t52(c):
    r = c.R("T5.2")
    if not r:
        return None
    o = ["Block layouts (ggml-common.h): " + "; ".join("**{}**: {} B per {} weights, {}".format(
        k, v[0], v[1], v[2]) for k, v in r.get("layouts", {}).items()), "",
         "```python\n{}\n```".format(r.get("code", ""))]
    rows = []
    for fmt in ["Q8_0", "Q4_0"]:
        d = r.get(fmt) or {}
        for cls, a in sorted((d.get("classes") or {}).items()):
            rows.append([fmt, cls, a["tensors"], f(a["max_abs_err"], "{:.3e}"), f(a["rmse"], "{:.3e}"),
                         f(a["rel_err_fro"], "{:.3%}")])
    o.append(md_table(["Format", "Class", "Tensors", "Max abs error", "RMSE", "Relative error (Frobenius norm of error / of weights)"], rows))
    for fmt in ["Q8_0", "Q4_0"]:
        d = r.get(fmt) or {}
        if d:
            o.append("\n{}: agreement with gguf-py reference dequantizer: bit-exact for all tensors = {}, max "
                     "difference {}; mine {:.2f}s vs reference {:.2f}s. Types in file: {}. Example block: {}".format(
                         fmt, d.get("all_bit_exact_vs_reference"), d.get("max_diff_vs_reference"),
                         d.get("seconds_mine", 0), d.get("seconds_reference", 0), d.get("types_in_file"),
                         json.dumps(d.get("example_block"))[:400]))
    return "\n".join(o)


def s_t53(c):
    r = c.R("T5.3")
    if not r:
        return None
    o = [md_table(["Type", "Bytes per block", "Weights per block", "bpw", "Layout"],
                  [[k, v["bytes_per_block"], v["weights_per_block"], f(v["bpw"], "{:.4g}"), v["layout"]]
                   for k, v in r["bpw_by_hand"].items() if k in ("Q8_0", "Q4_0", "Q4_K")])]
    rows = []
    for fmt in ["Q8_0", "Q4_0", "Q4_K_M"]:
        d = r.get(fmt)
        if d:
            rows.append([fmt, f(d["nominal_bpw"]), f(d["predicted_bytes"] / 1e6), f(d["actual_bytes"] / 1e6),
                         "{:+.1f}%".format(d["diff_pct"]), f(d["effective_bpw_all_tensors"])])
    o.append("\nPrediction: metadata/tokenizer bytes from the F32 file ({:.2f} MB) + every 2-D weight at the "
             "nominal bpw + 1-D tensors at F32.\n".format(r["f32_header_and_metadata_bytes"] / 1e6))
    o.append(md_table(["File", "Nominal bpw", "Predicted (MB)", "Actual (MB)", "Difference", "Effective bpw"], rows))
    for fmt in ["Q8_0", "Q4_0", "Q4_K_M"]:
        d = r.get(fmt)
        if d:
            o.append("\n**{} tensor types**\n".format(fmt))
            o.append(md_table(["Type", "Tensors", "Elements", "MB"],
                              [[t, v["tensors"], "{:,}".format(v["elements"]), f(v["bytes"] / 1e6)]
                               for t, v in d["type_hist"].items()]))
            if d["non_nominal_tensors"]:
                o.append("Kept at another type: " + ", ".join("{} ({})".format(a, b) for a, b in d["non_nominal_tensors"][:12]))
    return "\n".join(o)


def s_t6(c):
    r, t22, t31, t1 = c.R("T6"), c.R("T2.2"), c.R("T3.1"), c.R("T1")
    if not r:
        return None
    o = ['ggml graph (llama-eval-callback, GPT-2 F32, prompt "{}"): {} nodes in the prompt graph; block 0 has '
         "{} nodes ({} excluding views/copies). Flash attention used: {}.".format(
             r["prompt"], r["n_nodes_first_graph"], r["block0_n_nodes"], r["block0_compute_nodes"],
             r["flash_attention_used"])]
    o.append(md_table(["ggml op (block 0)", "Count"], sorted(r["block0_hist"].items(), key = lambda kv: -kv[1])))
    rows = [["ATen (decomposed), block h.0", sum((t1.get("gpt2") or {}).get("block0_decomposed", {}).values()) or "–"],
            ["Relax after FuseTIR, kernels between ln_1 of blocks 0 and 1", (t22.get("gpt2") or {}).get("block0_n_kernels", "–")],
            ["LiteRT ops per block ({})".format((t31.get("gpt2") or {}).get("block0_method", "")),
             sum(((t31.get("gpt2") or {}).get("block0_hist") or {}).values()) or "–"],
            ["ggml nodes, block 0 (all / compute only)", "{} / {}".format(r["block0_n_nodes"], r["block0_compute_nodes"])]]
    o.append("\n" + md_table(["Representation", "Operators in one transformer block"], rows))
    if (t22.get("gpt2") or {}).get("block0_calls"):
        o.append("\nRelax/TVM block-0 kernels in order: " + " -> ".join(t22["gpt2"]["block0_calls"]))
    o.append("\n> ✍️ Where TVM fused (bias add + GELU into matmul; element-wise chains) vs ggml separate ADD/MUL "
             "nodes; ggml hand-fused ops: NORM, SOFT_MAX with scale+mask (or FLASH_ATTN_EXT), GELU.")
    return "\n".join(o)


def s_t71(c):
    r = c.R("T7.1")
    if not r:
        return None
    bw = r["bandwidth"]
    o = ["Bandwidth ({}): C OpenMP copy: {}; NumPy copy: {}. Used for predictions: {} GB/s.".format(
        bw["method"], {k: f(v) for k, v in bw.get("c", {}).items()},
        {k: f(v) for k, v in bw.get("numpy", {}).items()}, {k: f(v) for k, v in bw["used_GBps"].items()})]
    rows = []
    for key, p in r["predictions"].items():
        rows.append([key, f(p["file_mb"]), f(p["bpw_actual"]), "yes" if p["tied_embeddings"] else "no",
                     f(p["bytes_per_token"] / 1e6), f(p["pred_tg_tps"].get("1")), f(p["pred_tg_tps"].get("2")),
                     f(p["ai_decode"]), f(p["ai_prefill"])])
    o.append("\n" + md_table(["Model/format", "File (MB)", "bpw (actual)", "Tied embeddings (LM head = token_embd)",
                              "Bytes read per token (MB)", "Predicted tg bound 1T (tok/s)",
                              "Predicted tg bound 2T (tok/s)", "AI decode (FLOP/B)", "AI prefill 512 (FLOP/B)"], rows))
    q = r["predictions"].get("qwen_Q4_K_M") or next(iter(r["predictions"].values()))
    o.append("\nBytes per token breakdown ({}): ".format(q["file"].split("/")[-1]) + ", ".join(
        "{} {:.1f} MB".format(k, v / 1e6) for k, v in q["bytes_breakdown"].items()))
    cpu = r.get("cpu", {})
    o.append("\nCPU (analytical, {}): {} MHz, {} FP32 FLOP/cycle/core -> {:.1f} GFLOP/s per core; machine balance "
             "at 2 threads = {:.1f} FLOP/B.".format(cpu.get("assumption"), cpu.get("mhz"),
                                                    cpu.get("flops_per_cycle_per_core"),
                                                    cpu.get("peak_gflops_per_core") or 0,
                                                    2 * (cpu.get("peak_gflops_per_core") or 0) /
                                                    (bw["used_GBps"].get("2") or 1)))
    return "\n".join(o)


def s_t72(c):
    r, t71 = c.R("T7.2"), c.R("T7.1")
    if not r:
        return None
    rows = []
    for key, e in r.items():
        pred = ((t71.get("predictions") or {}).get("{}_{}".format(e["family"], e["type"])) or {})
        for row in e["rows"]:
            rows.append([e["family"], e["type"], e["threads"], row["test"], f(row["tps"]), f(row["std"]),
                         f(pred.get("pred_tg_tps", {}).get(str(e["threads"]))) if row["test"].startswith("tg") else "–"])
    o = [md_table(["Model", "Format", "Threads", "Test", "Mean (tok/s)", "Std", "Predicted bound (tok/s)"], rows)]
    o.append("\n![pred vs measured](figures/T7.2_pred_vs_measured_decode.png)\n\n![throughput vs bpw](figures/T7.2_throughput_vs_bpw.png)")
    return "\n".join(o)


def s_t73(c):
    r, t71 = c.R("T7.2"), c.R("T7.1")
    if not (r and t71):
        return None
    rows = []
    for key, e in r.items():
        p = (t71["predictions"].get("{}_{}".format(e["family"], e["type"])) or {})
        tg = next((x["tps"] for x in e["rows"] if x["test"].startswith("tg")), None)
        pp = next((x["tps"] for x in e["rows"] if x["test"].startswith("pp")), None)
        b = (p.get("pred_tg_tps") or {}).get(str(e["threads"]))
        rows.append([e["family"], e["type"], e["threads"], f(pp), f(tg), f(b),
                     "{:.0%}".format(tg / b) if (tg and b) else "–",
                     f(tg * p["bytes_per_token"] / 1e9) if (tg and p) else "–"])
    o = [md_table(["Model", "Format", "Threads", "pp (tok/s)", "tg (tok/s)", "tg bound (tok/s)",
                   "Fraction of bound", "Achieved GB/s in decode"], rows)]
    cpu = t71.get("cpu", {})
    o.append("\nCaches (lscpu): L1d {}, L2 {}, L3 {}. A fraction above 100% means the weights were partly served "
             "from cache (GPT-2 Q4_0 is small).".format(cpu.get("L1d"), cpu.get("L2"), cpu.get("L3")))
    o.append("\n![roofline](figures/T7.3_roofline.png)")
    o.append("\n> ✍️ Memory-bound vs compute-bound argument from tg vs pp scaling with bpw and threads; why "
             "quantization helps decode more; the gap (dequantization compute, KV reads, sync, "
             "imperfect overlap).")
    return "\n".join(o)


def s_t81(c):
    tab = t81_table(c)
    if not tab:
        return None
    o = [md_table(["Format", "Perplexity", "File size (MB)", "Decode tg, 2 threads (tok/s)", "bpw"],
                  [[t, f(p, "{:.4f}"), f(s), f(tg), f(b)] for t, p, s, tg, b in tab])]
    sel = [(t, s, p) for t, p, s, tg, b in tab if p and s]
    sel2 = [(t, tg, p) for t, p, s, tg, b in tab if p and tg]
    o.append("\nPareto-optimal (perplexity vs size): {}; (perplexity vs speed): {}.".format(
        pareto(sel, True), pareto(sel2, False)))
    o.append("\n![ppl vs size](figures/T8.1_ppl_vs_size.png)\n\n![ppl vs speed](figures/T8.1_ppl_vs_speed.png)")
    return "\n".join(o)


def s_t82(c):
    r = c.R("T8.2")
    if not r:
        return None
    rows = []
    for t in ["Q3_K_M", "Q2_K"]:
        a = (r.get("without_imatrix") or {}).get(t) or {}
        b = r.get("ppl_{}_imat".format(t)) or {}
        if a.get("ppl") and b.get("ppl"):
            rows.append([t, f(a["ppl"], "{:.4f}"), f(b["ppl"], "{:.4f}"), "{:+.2%}".format(b["ppl"] / a["ppl"] - 1)])
    f16 = ((r.get("without_imatrix") or {}).get("F16") or {}).get("ppl")
    o = [md_table(["Format", "PPL without imatrix", "PPL with imatrix", "Change"], rows),
         "\nF16 reference perplexity: {}. Calibration: WikiText-2 *train* text ({}), {} chunks of 512 on F16.".format(
             f(f16, "{:.4f}"), (r.get("imatrix") or {}).get("calibration"), (r.get("imatrix") or {}).get("chunks"))]
    o.append("\n> ✍️ Why calibration matters more at low bits (fewer levels -> larger rounding error, so "
             "putting precision where activations are large matters more).")
    return "\n".join(o)


def s_t9(c):
    r = c.R("T9")
    if not r:
        return None
    lim = r.get("constraints", {})
    rows, feas = [], []
    for cid in ["C1", "C2", "C3", "C4", "C5", "C6"]:
        d = r.get("cand_" + cid)
        if not d:
            continue
        ppl = (d.get("ppl") or {}).get("ppl")
        for config, mkey, ckey in [("default", "measured", "calc"), ("lean", "measured_lean", "calc_lean")]:
            m = d.get(mkey) or {}
            calc = d.get(ckey) or {}
            if not m:
                continue
            ok_mem = m.get("peak_rss_mb") is not None and m["peak_rss_mb"] <= lim.get("peak_rss_mb_max", 1000)
            ok_spd = m.get("tg_tps") is not None and m["tg_tps"] >= lim.get("decode_tps_min", 8)
            rows.append([cid, d["label"], d["kv_type"], config, f(d["file_mb"]), f(calc.get("weights_mb")),
                         f(calc.get("kv_mb")), f(calc.get("compute_buffer_mb")), f(calc.get("total_mb")),
                         f(m.get("peak_rss_mb")), f(m.get("tg_tps")), f(ppl, "{:.4f}"),
                         "yes" if ok_mem else "NO", "yes" if ok_spd else "NO"])
            if ok_mem and ok_spd and ppl:
                feas.append((ppl, cid, d["label"], d["kv_type"], config))
    lean_used = sorted({(r.get("cand_" + c) or {}).get("measured_lean", {}).get("runtime_flags") or ""
                        for c in ["C1", "C2", "C3", "C4", "C5", "C6"]} - {""})
    lean_errors = [a for c in ["C1", "C2", "C3", "C4", "C5", "C6"]
                   for a in ((r.get("cand_" + c) or {}).get("measured_lean", {}).get("failed_attempts") or [])]
    o = [md_table(["ID", "Model + format", "KV cache", "Runtime settings", "File (MB)", "Calc weights (MB)",
                   "Calc KV (MB)", "Calc compute buffer (MB)", "Calc total (MB)", "Measured peak RSS (MB)",
                   "Decode @ full ctx (tok/s)", "Perplexity", "<= 1 GB", ">= 8 tok/s"], rows)]
    calc_note = next(iter((r.get("calculated") or {}).values()), {})
    cfgs = r.get("configs", {})
    o.append("\nRuntime settings: default = llama-bench defaults (batch 2048, ubatch 512, mmap on); lean = `{}` "
             "(ubatch 64 shrinks the per-ubatch logits buffer, vocab x ubatch x 4 B; no mmap avoids keeping "
             "file pages resident next to the repacked weight copy). Perplexity does not depend on these "
             "settings. Memory calculation: tensor bytes + KV cache ({}) + compute buffer for one ubatch "
             "including its fp32 logits + {} MB runtime. Decode: `llama-bench {}` wrapped in peak_rss.".format(
                 cfgs.get("lean"), calc_note.get("kv_formula"), calc_note.get("runtime_mb"),
                 ((r.get("cand_C1") or {}).get("measured") or {}).get("args")))
    if r.get("imatrix_recomputed"):
        o.append("\nThe lean runs ran in a resumed session whose scratch space was empty, so the importance matrix "
                 "was computed again with the T8.2 command ({} chunks) and the imatrix files quantized again; "
                 "default-setting results and perplexities are from the original run.".format(
                     r["imatrix_recomputed"].get("chunks")))
    if lean_used:
        o.append("\nLean flags actually used: {}.".format(", ".join("`{}`".format(x) for x in lean_used)))
    if lean_errors:
        o.append("\nLean flag sets rejected by llama-bench: " + "; ".join(
            "`{}` ({})".format(a["flags"], (a.get("error") or "").splitlines()[-1][:120] if a.get("error") else "?")
            for a in lean_errors[:4]))
    if feas:
        best = min(feas)
        o.append("\n**Choice (lowest perplexity meeting both constraints): {} {} with KV {}, {} runtime settings "
                 "(PPL {:.4f}).**".format(best[1], best[2], best[3], best[4], best[0]))
    else:
        o.append("\n**No candidate met all constraints in this run.**")
    o.append("\n> ✍️ Binding constraint, accuracy of the memory calculation (logits buffer, weight repacking, "
             "mmap page residency, allocator) and the trade-off if the 0.5B model was chosen.")
    return "\n".join(o)


SECTIONS = [
    ("Environment", s_env), ("T1.1", s_t11), ("T1.2", s_t12), ("T2.1", s_t21), ("T2.2", s_t22),
    ("T2.3", s_t23), ("T2.4", s_t24), ("T3.1", s_t31), ("T3.2", s_t32), ("T3.3", s_t33),
    ("T4.1", s_t41), ("T4.2", s_t42), ("T4.3", s_t43), ("T5.1", s_t51), ("T5.2", s_t52),
    ("T5.3", s_t53), ("T6.1", s_t6), ("T7.1", s_t71), ("T7.2", s_t72), ("T7.3", s_t73),
    ("T8.1", s_t81), ("T8.2", s_t82), ("T9", s_t9),
]


def build_autofill(c):
    out = ["# AI624 Assignment 5: results draft (auto-generated)", "",
           "Every number below was produced by the pipeline run (mode `{}`). Copy tables into `results.md` and "
           "write the explanations marked ✍️. Raw data: `results/*.json`; dumps: `ir/`; logs: `logs/`.".format(c.mode), ""]
    bad = [k for k, v in c.status.items() if v.get("state") != "done"]
    if bad:
        out.append("**Incomplete tasks in this run:** {}\n".format(bad))
    for sid, fn in SECTIONS:
        out.append("## [{}]\n".format(sid) if sid != "Environment" else "## Environment\n")
        try:
            body = fn(c)
            out.append(body if body else "_No results: the job for this task did not finish; see logs/run/._")
        except Exception as e:
            out.append("_Could not build this section: {}_".format(repr(e)[:300]))
            traceback.print_exc()
        out.append("")
    return "\n".join(out)


# README
KEY_CMDS = re.compile(r"(git clone|cmake|convert_hf_to_gguf|llama-quantize|llama-bench|llama-perplexity|"
                      r"llama-imatrix|llama-eval-callback|llama-simple|benchmark_model|gcc |pip install)")


def build_readme(c, code_dir):
    cmds = []
    for p in sorted((c.work / "logs").glob("commands_*.txt")):
        for line in p.read_text().splitlines():
            if line and not line.startswith("#") and KEY_CMDS.search(line):
                line = re.sub(r"/tmp/[\w/.-]*?ai624_scratch", "$SCRATCH", line)
                line = line.replace(str(c.work), "$WORK")
                if line not in cmds:
                    cmds.append(line)
    return """# AI624 PA5: ML Compilation and Edge Runtimes - reproduction guide

## What is in this archive
- `code/pa5_run_all.ipynb`: the notebook that ran everything (Kaggle, CPU, Internet on), with outputs.
- `code/pa5_pipeline/`: the pipeline (orchestrator, per-task code, report). `code/pa5_tutorial.ipynb`: the course
  tutorial, executed unmodified as the first step of each job (installs, data, exports, helpers, checks).
- `notebooks/pa5_tutorial_<session>_executed.ipynb`: the tutorial notebook with its outputs, per session.
- `env_<session>.txt`, `verification_<session>.json`: environment reports and setup checks.
- `results/*.json`: every measured value; `report/results_autofill.md` and `report/figures/`: tables and plots.
- `ir/`: ATen graphs, Relax IR after each pass, TensorIR (annotated), LLVM IR and assembly, LiteRT op lists, ggml graph.
- `logs/`: converter, benchmark_model, llama-bench, llama-perplexity, llama-imatrix, quantize and run logs;
  `logs/commands_<session>.txt` lists every shell command in order.
- `tuning/`: MetaSchedule databases and logs (rebuild without tuning: `tvm_build(mod, tune_dir=..., tune_trials=0)`).
- Model files larger than {mx} MB are not included (see `EXCLUDED_FILES.txt`); they are rebuilt by the commands below.

## How to reproduce
1. Upload `ai624_pa5_code.zip` as a Kaggle dataset; create a notebook from `pa5_run_all.ipynb`, add the dataset
   as input, set Accelerator = None and Internet = On.
2. Save Version -> Save & Run All (commit). `MODE = 'full'` runs all tasks (about 8-10 h on a 4-vCPU Kaggle CPU);
   the notebook prints a heartbeat every minute.
3. Each job runs `python -m pa5_pipeline.runner --job <job> --mode full --tutorial pa5_tutorial.ipynb` inside the
   session's virtual environment (`/tmp/ai624_venvs/<session>`): tvm_a (T1, T2.1-T2.3), litert (T3), llama_a (T5, T6),
   llama_b (T7), llama_c (T8), llama_d (T9), tvm_b (MetaSchedule tuning, T2.3-T2.4); then `pa5_pipeline.report`.

Pinned versions: apache-tvm 0.25.0, apache-tvm-ffi 0.1.12, ai-edge-litert 2.2.0, litert-torch 0.9.4,
ai-edge-quantizer 0.9.0, llama.cpp b12223 (commit 0c6dca2), benchmark_model nightly linux_x86-64.
Seeds/inputs: fixed (torch.manual_seed(0); first 20/200 Imagenette val images; 50 x 128-token WikiText-2 windows).
Threads: 2 for every timing; all vCPUs only for perplexity, imatrix and quantization.

## Exact commands executed (paths shortened)
```bash
{cmds}
```

## Model sources
- ResNet-18: torchvision `ResNet18_Weights.IMAGENET1K_V1`; GPT-2: `openai-community/gpt2`.
- Qwen2.5-1.5B-Instruct: `Qwen/Qwen2.5-1.5B-Instruct-GGUF` (`qwen2.5-1.5b-instruct-fp16.gguf`; other formats
  quantized from it with llama-quantize; the official Q4_K_M file was downloaded only as a check).
- Qwen2.5-0.5B-Instruct (T9): `{src05}`, quantized to Q8_0.
- LiteRT conversion: `litert_torch.convert(model, (example_input,)).export(path)`; INT8: ai-edge-quantizer
  recipe `dynamic_wi8_afp32`.
""".format(mx = MAX_FILE_MB, cmds = "\n".join(cmds[:400]), src05 = c.R("T9").get("source_0.5B", "Qwen/Qwen2.5-0.5B-Instruct-GGUF"))


# Package
def package(c, code_dir, student):
    root = c.work.parent
    sub = root / "{}_PA5_submission".format(student)
    if sub.exists():
        shutil.rmtree(sub)
    sub.mkdir(parents = True)
    excluded = []

    def copy_tree(src, dst, skip = ()):
        for p in sorted(pathlib.Path(src).rglob("*")):
            if p.is_dir() or any(s in p.parts for s in skip) or p.name.endswith((".part", ".tmp")):
                continue
            rel = p.relative_to(src)
            if p.stat().st_size > MAX_FILE_MB * 1e6:
                excluded.append("{} ({:.0f} MB)".format(rel, p.stat().st_size / 1e6))
                continue
            q = dst / rel
            q.parent.mkdir(parents = True, exist_ok = True)
            shutil.copy2(p, q)
    copy_tree(c.work, sub, skip = ("model_explorer", "_no_records"))
    code_dst = sub / "code"
    if code_dir and pathlib.Path(code_dir).exists():
        copy_tree(code_dir, code_dst, skip = ("__pycache__",))
    (sub / "EXCLUDED_FILES.txt").write_text("Files over {} MB, not included (rebuilt by README commands):\n".format(
        MAX_FILE_MB) + "\n".join(excluded) + "\n")
    shutil.copy2(c.out / "README.md", sub / "README.md")
    z = root / "{}_PA5_artifacts.zip".format(student)
    with zipfile.ZipFile(z, "w", zipfile.ZIP_DEFLATED) as zf:
        for p in sorted(sub.rglob("*")):
            if p.is_file():
                zf.write(p, p.relative_to(root))
    return sub, z, excluded


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", required = True)
    ap.add_argument("--mode", default = "full")
    ap.add_argument("--code", default = None)
    ap.add_argument("--student", default = "student")
    a = ap.parse_args()
    c = Ctx(a.work, a.mode)
    try:
        made = figures(c)
        print("[PROGRESS] figures:", ", ".join(str(v if not isinstance(v, tuple) else v[0]) for v in made.values()))
    except Exception:
        traceback.print_exc()
    text = build_autofill(c)
    (c.out / "results_autofill.md").write_text(text)
    print("[PROGRESS] wrote", c.out / "results_autofill.md")
    (c.out / "README.md").write_text(build_readme(c, a.code))
    print("[PROGRESS] wrote", c.out / "README.md")
    sub, z, excluded = package(c, a.code, a.student)
    print("[PROGRESS] submission folder {} and zip {} ({:.1f} MB); {} large files excluded".format(
        sub, z, z.stat().st_size / 1e6, len(excluded)))


if __name__ == "__main__":
    main()
