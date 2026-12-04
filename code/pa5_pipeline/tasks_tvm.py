"""Tasks 1 and 2 (session 'tvm'). `g` is the tutorial notebook's namespace."""
import collections
import json
import re
import time

import numpy as np

from pa5_pipeline.common import Store, progress

CALL_TIR_RE = re.compile(r"R\.call_tir\((?:cls\.)?([A-Za-z_]\w*)")


def _models(g):
    return {"resnet18": (g["resnet"], g["ep_resnet"], g["x_img"]),
            "gpt2": (g["gpt2"], g["ep_gpt2"], g["x_ids"])}


# Task 1
def _norm_path(s):
    s = str(s)
    s = re.sub(r"L\['self'\]\.?", "", s)
    s = re.sub(r"getattr\((.*?), '(\d+)'\)", r"\1.\2", s)
    s = re.sub(r"\[(\d+)\]", r".\1", s)
    s = re.sub(r"\['([\w]+)'\]", r".\1", s)
    return s.strip(".")


def _block_hist(ep, prefix):
    """ATen operators whose nn_module_stack contains the module `prefix`."""
    c = collections.Counter()
    for n in ep.graph.nodes:
        if n.op != "call_function":
            continue
        stack = n.meta.get("nn_module_stack") or {}
        paths = [_norm_path(v[0]) for v in stack.values()]
        if any(p == prefix or p.startswith(prefix + ".") for p in paths):
            c[str(n.target)] = c[str(n.target)] + 1
    return dict(c)


def t1(g, cfg):
    torch = g["torch"]
    W = g["WORK"]
    S = Store(W, "T1")
    from torch.utils.flop_counter import FlopCounterMode
    hist = g["aten_histogram"]
    for name, (m, ep, x) in _models(g).items():
        progress("T1 {}: decompositions, histograms, export check, FLOP count".format(name))
        ep_dec = ep.run_decompositions()
        h_e, h_d = collections.Counter(hist(ep)), collections.Counter(hist(ep_dec))
        (W / "ir" / "T1_{}_aten_exported.txt".format(name)).write_text(str(ep.graph))
        (W / "ir" / "T1_{}_aten_decomposed.txt".format(name)).write_text(str(ep_dec.graph))
        em = ep.module()
        with torch.no_grad():
            if name == "resnet18":
                xs = torch.from_numpy(g["images"][:cfg.n_check_images].copy())
            else:
                xs = torch.from_numpy(g["windows"][:cfg.n_check_windows].copy())
            diffs = [(em(xs[i:i + 1]) - m(xs[i:i + 1])).abs().max().item() for i in range(len(xs))]
            with FlopCounterMode(display = False) as fc:
                m(x)
            flops = {str(k): int(v) for k, v in fc.get_flop_counts().get("Global", {}).items()}
        res = {
            "params": int(sum(p.numel() for p in m.parameters())),
            "max_abs_diff": float(max(diffs)), "n_inputs_checked": len(diffs),
            "node_kinds": dict(collections.Counter(n.op for n in ep.graph.nodes)),
            "total_ops_exported": sum(h_e.values()), "total_ops_decomposed": sum(h_d.values()),
            "top10_exported": h_e.most_common(10), "top10_decomposed": h_d.most_common(10),
            "hist_exported": dict(h_e), "hist_decomposed": dict(h_d),
            "flops_by_op": flops, "total_flops": int(sum(flops.values())),
        }
        if name == "gpt2":
            res["block0_attn_exported"] = _block_hist(ep, "m.transformer.h.0.attn")
            res["block0_attn_decomposed"] = _block_hist(ep_dec, "m.transformer.h.0.attn")
            res["block0_exported"] = _block_hist(ep, "m.transformer.h.0")
            res["block0_decomposed"] = _block_hist(ep_dec, "m.transformer.h.0")
        else:
            res["block_layer1_0_exported"] = _block_hist(ep, "layer1.0")
            res["block_layer1_0_decomposed"] = _block_hist(ep_dec, "layer1.0")
        S[name] = res
    S.update(count_choice = "after run_decompositions() (core ATen), as TVM and LiteRT import it",
             torch_version = torch.__version__,
             gpt2_export_notes = [
                 "wrapped in GPT2Logits: input_ids -> logits only (single graph output)",
                 "use_cache=False: no past_key_values outputs",
                 "attn_implementation='eager': attention exported as matmul/scale/mask/softmax/"
                 "matmul instead of one scaled_dot_product_attention call",
                 "fixed shape (1, 128) int64 input_ids; no dynamic shapes"])


# Task 2.1
def _block_excerpt(lines, name, max_lines = 150):
    def find(pat, start = 0):
        for i in range(start, len(lines)):
            if pat in lines[i]:
                return i
        return None
    if name == "resnet18":
        i0 = find("R.nn.max_pool2d")
        if i0 is None:
            return "\n".join(lines[:max_lines])
        ia = find("R.add(", i0 + 1)
        ie = find("R.nn.relu", ia + 1) if ia is not None else None
        end = ie if ie is not None else (ia if ia is not None else i0 + 40)
        return "\n".join(lines[i0 + 1:end + 1][:max_lines])
    ln = [i for i, l in enumerate(lines) if "R.nn.layer_norm" in l]
    if len(ln) >= 3:
        return "\n".join(lines[ln[0]:ln[2]][:max_lines])
    return "\n".join(lines[:max_lines])


def t2_1(g, cfg):
    W = g["WORK"]
    S = Store(W, "T2.1")
    CALL_RE, STRUCT = g["CALL_RE"], g["STRUCTURAL"]
    for name, (m, ep, x) in _models(g).items():
        progress("T2.1 importing {} into Relax".format(name))
        mod, params = g["tvm_import"](ep)
        (W / "ir" / "T2.1_{}_relax.py".format(name)).write_text(mod.script())
        main = mod["main"].script()
        calls = collections.Counter(CALL_RE.findall(main))
        high = {k: v for k, v in calls.items()
                if k not in STRUCT and not k.split(".")[-1][:1].isupper()}
        exc = _block_excerpt(main.splitlines(), name)
        (W / "ir" / "T2.1_{}_block_excerpt.py".format(name)).write_text(exc)
        ann = re.findall(r'R\.Tensor\(\([^)]*\),\s*dtype="\w+"\)', main)[:6]
        S[name] = {"counts": g["relax_counts"](mod), "relax_op_hist": high,
                   "relax_ops_total": int(sum(high.values())),
                   "n_params": len(params),
                   "n_param_elements": int(sum(int(np.prod([int(s) for s in p.shape])) for p in params)),
                   "excerpt": exc[:8000], "annotation_examples": ann}


# Task 2.2
def _fused_groups(relax, mod_fuseops, pats):
    groups = {}
    for gv, f in mod_fuseops.functions.items():
        if not isinstance(f, relax.Function):
            continue
        attrs = f.attrs
        if attrs is None or "Primitive" not in attrs:
            continue
        callees = CALL_TIR_RE.findall(f.script())
        groups[gv.name_hint] = [[c, str(pats.get(c, "?"))] for c in callees]
    return groups


def _pick_examples(groups, k = 3):
    # Prefer one kernel of each kind a transformer block has: matmul + bias, the GELU
    # chain, and softmax or layer norm; then fill up with the largest remaining groups.
    def ops_of(n):
        return " ".join(o for o, _ in groups[n])
    wanted = [lambda n: "matmul" in ops_of(n),
              lambda n: "tanh" in ops_of(n) or "gelu" in ops_of(n),
              lambda n: "softmax" in ops_of(n) or "layer_norm" in ops_of(n)]
    by_size = sorted(groups, key = lambda n: -len(groups[n]))
    chosen = []
    for want in wanted:
        hit = next((n for n in by_size if want(n) and n not in chosen), None)
        if hit:
            chosen.append(hit)
    for n in by_size:
        if len(chosen) >= k:
            break
        if n not in chosen:
            chosen.append(n)
    return [{"fused": n, "ops": groups[n]} for n in chosen[:k]]


def t2_2(g, cfg):
    relax = g["relax"]
    W = g["WORK"]
    S = Store(W, "T2.2")
    for name, (m, ep, x) in _models(g).items():
        progress("T2.2 pass-by-pass lowering for {}".format(name))
        mod, _ = g["tvm_import"](ep)
        mod = g["fix_bool_ops"](mod) # the same module tvm_build compiles
        final, rows, stages = g["run_passes"](mod, "T2.2_{}".format(name))
        pats = {k: str(v) for k, v in g["op_patterns"](stages["AnnotateTIROpPattern"]).items()}
        groups = _fused_groups(relax, stages["FuseOps"], pats)
        calls = CALL_TIR_RE.findall(final["main"].script())
        cc = collections.Counter(calls)
        unfused = {k: {"calls": v, "pattern": pats.get(k, "?")} for k, v in cc.items()
                   if not k.startswith("fused")}
        res = {"rows": [[n, c] for n, c in rows], "patterns": pats, "fused_groups": groups,
               "final_call_counts": dict(cc), "unfused": unfused,
               "pattern_hist": dict(collections.Counter(pats.values())),
               "n_final_primfuncs": len(g["primfuncs"](final)), "n_call_sites": len(calls),
               "examples": _pick_examples(groups)}
        if name == "gpt2":
            idx = [i for i, c in enumerate(calls) if "layer_norm" in c]
            seg = calls[idx[0]:idx[2]] if len(idx) >= 3 else []
            res["block0_calls"] = seg
            res["block0_hist"] = dict(collections.Counter(re.sub(r"\d+$", "", c) for c in seg))
            res["block0_n_kernels"] = len(seg)
        S[name] = res


# Task 2.3
def _kernel_calls(mod):
    return CALL_TIR_RE.findall(mod["main"].script())


def _select_kernel(mod, name):
    uniq = list(dict.fromkeys(_kernel_calls(mod)))
    if name == "resnet18":
        convs = [k for k in uniq if "conv2d" in k]
        relu = [k for k in convs if "relu" in k or "T.max(" in mod[k].script()]
        cand = relu or convs or uniq
        return cand[1] if len(cand) > 1 else cand[0]
    mats = [k for k in uniq if "matmul" in k]
    if not mats:
        return uniq[0]

    def score(k):
        s = mod[k].script()
        return 2 * ("T.tanh" in s or "tanh" in k or "gelu" in k) + ("3072" in s)
    return max(mats, key = lambda k: (score(k), -mats.index(k)))


ASM_LABEL = re.compile(r"^([A-Za-z_$][\w$.]*):")


def _extract_asm(asm, kname):
    out, cur = [], False
    for line in asm.splitlines():
        m = ASM_LABEL.match(line)
        if m and not m.group(1).startswith("."):
            lab = m.group(1)
            cur = lab == kname or lab.startswith(kname + "_compute")
        if cur:
            out.append(line)
    return "\n".join(out)


def _extract_ll(ll, kname):
    out, cur = [], False
    pat = re.compile(r'^define\b.*@"?({}(?:_compute_\w*)?)"?\('.format(re.escape(kname)))
    for line in ll.splitlines():
        if line.startswith("define"):
            cur = bool(pat.match(line))
        if cur:
            out.append(line)
            if line.startswith("}"):
                cur = False
                out.append("")
    return "\n".join(out)


def _annotate_tir(text):
    out = []
    for ln in text.splitlines():
        s = ln.strip()
        note = ""
        if s.startswith("def "):
            note = "kernel (PrimFunc): its arguments are the input/output buffers"
        elif re.search(r"\bT\.Buffer\(", s) and "alloc" not in s:
            note = "buffer argument (shape, dtype)"
        elif "T.alloc_buffer" in s:
            note = "intermediate buffer inside the fused kernel (never written back between ops)"
        elif s.startswith("for ") and "T.parallel" in s:
            note = "parallel loop -> TVMBackendParallelLaunch (multi-core)"
        elif s.startswith("for ") and "T.vectorized" in s:
            note = "vectorized loop -> SIMD instructions"
        elif s.startswith("for ") and "T.unroll" in s:
            note = "unrolled loop"
        elif s.startswith("for ") and "T.grid" in s:
            note = "serial loop nest"
        elif s.startswith("for "):
            note = "loop"
        elif "T.sblock(" in s or "T.block(" in s:
            note = "block: one unit of computation"
        elif "T.axis.remap" in s:
            m = re.search(r'remap\("([SR]+)"', s)
            kinds = m.group(1) if m else ""
            note = "axes: {} spatial (S), {} reduction (R)".format(kinds.count("S"), kinds.count("R"))
        elif "T.axis.reduce" in s:
            note = "reduction axis"
        elif "T.axis.spatial" in s:
            note = "spatial axis"
        elif s.startswith("with T.init()"):
            note = "reduction init: accumulator set to 0 before the R loops"
        elif s.startswith("T.reads"):
            note = "buffer regions read"
        elif s.startswith("T.writes"):
            note = "buffer region written"
        out.append(ln + ("    # <-- " + note if note else ""))
    return "\n".join(out)


def _tir_summary(text):
    return {"blocks": re.findall(r'T\.s?block\("([^"]+)"\)', text),
            "axis_kinds": re.findall(r'remap\("([SR]+)"', text),
            "n_loops": len(re.findall(r"^\s*for ", text, re.M)),
            "parallel": len(re.findall(r"T\.parallel", text)),
            "vectorized": len(re.findall(r"T\.vectorized", text)),
            "unroll": len(re.findall(r"T\.unroll", text)),
            "buffers": re.findall(r"T\.Buffer\(\(([^)]*)\)", text)[:8],
            "alloc_buffers": len(re.findall(r"T\.alloc_buffer", text))}


def _codegen_report(g, ex, kname, tag):
    W = g["WORK"]
    sources = g["dump_sources"](ex)
    asm = "".join(s for (i, k, f), s in sources.items() if f == "asm")
    ll = "".join(s for (i, k, f), s in sources.items() if f == "ll")
    (W / "ir" / "T2.3_{}_module.s".format(tag)).write_text(asm)
    (W / "ir" / "T2.3_{}_module.ll".format(tag)).write_text(ll)
    k_asm = _extract_asm(asm, kname)
    k_ll = _extract_ll(ll, kname)
    (W / "ir" / "T2.3_{}_{}.s".format(tag, kname[:60])).write_text(k_asm)
    (W / "ir" / "T2.3_{}_{}.ll".format(tag, kname[:60])).write_text(k_ll)
    markers = {k: len(re.findall(p, k_asm)) for k, p in g["MARKERS"].items()}
    markers_module = {k: len(re.findall(p, asm)) for k, p in g["MARKERS"].items()}
    mnem = collections.Counter(re.findall(r"^\s+(v[a-z0-9]+)\b", k_asm, re.M))
    ll_vec = collections.Counter(re.findall(r"<(\d+) x float>", k_ll))
    par = len(re.findall(r"TVMBackendParallelLaunch", k_ll + k_asm))
    lines = k_asm.splitlines()
    vec_lines = [l for l in lines if re.search(r"\bv\w+ps\b.*%[yz]mm", l)][:12]
    return {"kernel_asm_lines": len(lines), "markers_kernel": markers,
            "markers_module": markers_module, "vector_mnemonics_top": mnem.most_common(15),
            "llvm_vector_types": {"<{} x float>".format(k): v for k, v in ll_vec.items()},
            "parallel_launch_refs": par, "asm_excerpt": "\n".join(vec_lines)}


def _kernel_ms(rows, kname):
    for n, ms, calls in rows:
        if n == kname:
            return ms, calls
    return None, None


def _correctness_one(g, ex, params, name, m, x):
    torch = g["torch"]
    vm, args = g["tvm_vm"](ex, [x.numpy()], params)
    out = g["to_numpy"](vm["main"](*args))
    with torch.no_grad():
        ref = m(x).numpy()
    err = float(np.abs(out - ref).max())
    agree = float((out.argmax(-1) == ref.argmax(-1)).mean())
    return err, agree


def t2_3a(g, cfg):
    """Unscheduled and DLight builds of the tuning pipeline (same fusion as the tuned build)."""
    W = g["WORK"]
    S = Store(W, "T2.3")
    S.update(target = str(g["TARGET"]), target_config = g["TARGET_CONFIG"])
    empty = W / "tuning" / "_no_records"
    empty.mkdir(parents = True, exist_ok = True)
    for name, (m, ep, x) in _models(g).items():
        mod, params = g["tvm_import"](ep)
        info = S.get(name, {}) or {}
        for variant, dl in [("unscheduled", False), ("dlight", True)]:
            progress("T2.3 {} {} build".format(name, variant))
            ex, t_c, built = g["tvm_build"](mod, tune_dir = empty, tune_trials = 0, dlight = dl)
            if variant == "unscheduled":
                kname = _select_kernel(built, name)
                info["kernel"] = kname
                info["kernels_in_module"] = len(g["primfuncs"](built))
            kname = info["kernel"]
            tir = built[kname].script()
            (W / "ir" / "T2.3_{}_{}_{}_tir.py".format(name, variant, kname[:60])).write_text(tir)
            (W / "ir" / "T2.3_{}_{}_{}_tir_annotated.py".format(name, variant, kname[:60])).write_text(
                _annotate_tir(tir))
            cg = _codegen_report(g, ex, kname, "{}_{}".format(name, variant))
            if name == "gpt2":
                w, r = cfg.gpt2_untuned
                progress("T2.3 gpt2 {}: profiling ({} warm-up + {} runs, ~30-60 s each)".format(
                    variant, 1, max(1, r // 2)))
                rows = g["profile_vm"](ex, [x.numpy()], params, runs = max(1, r // 2), warmup = 1)
                if variant == "dlight":
                    progress("T2.3 gpt2 dlight: latency ({} warm-up + {} timed runs)".format(w, r))
                    vm, args = g["tvm_vm"](ex, [x.numpy()], params)
                    lat = g["bench"](lambda: vm["main"](*args), warmup = w, runs = r)
                else:
                    lat = {"median_ms": sum(rr[1] for rr in rows), "note": "sum of profiled calls"}
            else:
                rows = g["profile_vm"](ex, [x.numpy()], params, runs = 5, warmup = 1)
                vm, args = g["tvm_vm"](ex, [x.numpy()], params)
                lat = g["bench"](lambda: vm["main"](*args), warmup = cfg.warmup, runs = cfg.runs)
            err, agree = _correctness_one(g, ex, params, name, m, x)
            k_ms, k_calls = _kernel_ms(rows, kname)
            info[variant] = {"compile_s": t_c, "latency": lat, "max_abs_err": err,
                             "argmax_agreement": agree, "kernel_ms": k_ms, "kernel_calls": k_calls,
                             "profile_top10": [r for r in rows if not r[0].startswith("vm.builtin")][:10],
                             "schedule": {k: len(v) for k, v in g["schedule_report"](built).items()},
                             "tir_summary": _tir_summary(tir), "codegen": cg,
                             "tir_excerpt": _annotate_tir(tir)[:5000]}
            S[name] = info


# Task 2.4
def _tuned_build(g, cfg, name, mod):
    W = g["WORK"]
    tdir = W / "tuning" / "{}_{}".format(name, cfg.mode)
    flag = tdir / "TUNING_DONE.json"
    ops = ["conv2d", "matmul"] if name == "resnet18" else ["matmul"]
    trials, per = cfg.tune[name]
    if flag.exists():
        progress("T2.4 {}: reusing saved MetaSchedule records in {}".format(name, tdir))
        meta = json.loads(flag.read_text())
    else:
        progress("T2.4 {}: MetaSchedule tuning, {} trials, {} per task, ops {} (long)".format(
            name, trials, per, ops))
        t0 = time.perf_counter()
        g["tvm_build"](mod, tune_dir = tdir, tune_trials = trials, trials_per_task = per, tune_ops = ops)
        meta = {"tune_seconds": time.perf_counter() - t0, "tune_trials": trials,
                "trials_per_task": per, "tune_ops": ops}
        flag.write_text(json.dumps(meta))
    ex, t_compile, built = g["tvm_build"](mod, tune_dir = tdir, tune_trials = 0)
    meta["compile_from_records_s"] = t_compile

    def nlines(p):
        return sum(1 for _ in open(p)) if p.exists() else 0
    meta["n_workloads"] = nlines(tdir / "database_workload.json")
    meta["n_records"] = nlines(tdir / "database_tuning_record.json")
    return ex, built, meta


def t2_4(g, cfg):
    torch = g["torch"]
    tvm = g["tvm"]
    W = g["WORK"]
    S = Store(W, "T2.4")
    g["_TUNED"] = {}
    for name, (m, ep, x) in _models(g).items():
        mod, params = g["tvm_import"](ep)
        ex, built, meta = _tuned_build(g, cfg, name, mod)
        g["_TUNED"][name] = (ex, built, params)
        progress("T2.4 {}: correctness".format(name))
        dev = tvm.cpu()
        vm, args = g["tvm_vm"](ex, [x.numpy()], params)
        corr = {}
        with torch.no_grad():
            if name == "resnet18":
                imgs = g["images"][:cfg.n_check_images]
                errs, agree = [], 0
                for i in range(len(imgs)):
                    args[0] = g["tvm_tensor"](np.ascontiguousarray(imgs[i:i + 1]), dev)
                    o = g["to_numpy"](vm["main"](*args))
                    r = m(torch.from_numpy(imgs[i:i + 1].copy())).numpy()
                    errs.append(float(np.abs(o - r).max()))
                    agree = agree + (int(o.argmax() == r.argmax()))
                corr = {"max_abs_logit_err": max(errs), "top1_agreement": agree / len(imgs),
                        "n_images": len(imgs)}
                args[0] = g["tvm_tensor"](x.numpy(), dev)
            else:
                o = g["to_numpy"](vm["main"](*args))
                r = m(x).numpy()
                corr = {"max_abs_logit_err": float(np.abs(o - r).max()),
                        "argmax_agreement": float((o.argmax(-1) == r.argmax(-1)).mean()),
                        "positions": int(r.shape[1])}
        progress("T2.4 {}: latency (TVM tuned and PyTorch eager, {} threads)".format(
            name, g["NUM_THREADS"]))
        lat = g["bench"](lambda: vm["main"](*args), warmup = cfg.warmup, runs = cfg.runs)
        torch.set_num_threads(g["NUM_THREADS"])
        with torch.no_grad():
            lat_pt = g["bench"](lambda: m(x), warmup = cfg.warmup, runs = cfg.runs)
        progress("T2.4 {}: per-kernel profile".format(name))
        rows = g["profile_vm"](ex, [x.numpy()], params, runs = cfg.prof_runs, warmup = cfg.prof_warmup)
        kernels = [r for r in rows if not r[0].startswith("vm.builtin")]
        k_total = sum(r[1] for r in kernels)
        heavy = sum(r[1] for r in kernels if any(t in r[0] for t in ("conv2d", "matmul", "dense")))
        lib = W / "models" / "{}_tvm_tuned.so".format(name)
        try:
            ex.export_library(str(lib))
            lib_mb = lib.stat().st_size / 1e6
        except Exception as e:
            lib_mb = "export failed: {}".format(repr(e)[:200])
        S[name] = {"tuning": meta, "correctness": corr, "latency_tvm_tuned": lat,
                   "latency_pytorch_eager": lat_pt, "profile": rows[:40],
                   "top5": kernels[:5], "kernel_total_ms": k_total,
                   "conv_matmul_ms": heavy, "conv_matmul_fraction": heavy / k_total if k_total else None,
                   "builtin_ms": sum(r[1] for r in rows if r[0].startswith("vm.builtin")),
                   "n_kernel_calls_per_run": int(sum(r[2] for r in kernels)),
                   "n_distinct_kernels": len(kernels),
                   "schedule": {k: len(v) for k, v in g["schedule_report"](built).items()},
                   "exported_library_mb": lib_mb, "num_threads": g["NUM_THREADS"],
                   "schedule_applied": "MetaSchedule (conv2d/matmul tasks, fixed budget) + DLight "
                                       "for the remaining kernels"}


def t2_3b(g, cfg):
    """Generated code and kernel latency of the selected kernels in the tuned build."""
    W = g["WORK"]
    S = Store(W, "T2.3")
    tuned = g.get("_TUNED") or {}
    for name, (m, ep, x) in _models(g).items():
        if name in tuned:
            ex, built, params = tuned[name]
        else:
            mod, params = g["tvm_import"](ep)
            ex, built, _ = _tuned_build(g, cfg, name, mod)
        info = S.get(name, {}) or {}
        kname = info.get("kernel")
        if not kname or kname not in [k for k in g["primfuncs"](built)]:
            kname = _select_kernel(built, name)
            info["kernel_tuned_build"] = kname
        tir = built[kname].script()
        (W / "ir" / "T2.3_{}_tuned_{}_tir.py".format(name, kname[:60])).write_text(tir)
        (W / "ir" / "T2.3_{}_tuned_{}_tir_annotated.py".format(name, kname[:60])).write_text(
            _annotate_tir(tir))
        cg = _codegen_report(g, ex, kname, "{}_tuned".format(name))
        rows = g["profile_vm"](ex, [x.numpy()], params, runs = cfg.prof_runs, warmup = cfg.prof_warmup)
        k_ms, k_calls = _kernel_ms(rows, kname)
        info["tuned"] = {"kernel_ms": k_ms, "kernel_calls": k_calls, "tir_summary": _tir_summary(tir),
                         "codegen": cg, "tir_excerpt": _annotate_tir(tir)[:5000]}
        S[name] = info
