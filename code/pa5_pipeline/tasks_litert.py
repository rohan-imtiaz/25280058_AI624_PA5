"""Task 3 (session 'litert'). `g` is the tutorial notebook's namespace."""
import collections
import re
import time

import numpy as np

from pa5_pipeline.common import Store, capture_fd, progress

# ImageNet indices of the 10 Imagenette classes, in sorted wnid order (as prepare_images).
IMAGENETTE_IDX = [0, 217, 482, 491, 497, 566, 569, 571, 574, 701]


def _paths(g):
    W = g["WORK"]
    return {"resnet18": (W / "models" / "resnet18_fp32.tflite", W / "models" / "resnet18_int8.tflite"),
            "gpt2": (W / "models" / "gpt2_fp32.tflite", W / "models" / "gpt2_int8.tflite")}


def _models(g):
    # GPT-2 first: its conversion needs the most memory.
    return [("gpt2", g["gpt2"], g["x_ids"]), ("resnet18", g["resnet"], g["x_img"])]


def _stages(log_text):
    seen = []
    for m in re.finditer(r"\[START\] (.*)", log_text):
        s = m.group(1).strip()
        if s not in seen:
            seen.append(s)
    return seen


def _op_listing(g, path):
    it = g["make_interp"](path, xnnpack = False)
    tensors = {int(t["index"]): t for t in it.get_tensor_details()}
    rows = []
    for op in it._get_ops_details():
        outs = [tensors[int(i)]["name"] for i in op.get("outputs", []) if int(i) in tensors]
        ins = [tensors[int(i)]["name"] for i in op.get("inputs", []) if int(i) in tensors]
        rows.append({"index": int(op["index"]), "op": op["op_name"], "outputs": outs, "inputs": ins})
    dtypes = collections.Counter()
    elems = collections.Counter()
    for t in tensors.values():
        dn = getattr(t["dtype"], "__name__", str(t["dtype"]))
        dtypes[dn] = dtypes[dn] + 1
        elems[dn] = elems[dn] + (int(np.prod(t["shape"])) if len(t["shape"]) else 1)
    return rows, dict(dtypes), dict(elems)


BLOCK_PATTERNS = [r"GPT2Block_{}(?!\d)", r"(?<![\w.])h\.{}(?!\d)", r"h_{}(?!\d)"]


def _block0_hist(rows, hist, n_layer = 12):
    # Count ops whose output tensor names point at one block, for every block, and only
    # trust a pattern that gives the same count for all 12 blocks.
    for pat in BLOCK_PATTERNS:
        per_block = []
        for i in range(n_layer):
            rx = re.compile(pat.format(i))
            per_block.append(collections.Counter(r["op"] for r in rows
                                                 if any(rx.search(n) for n in r["outputs"])))
        totals = [sum(c.values()) for c in per_block]
        if min(totals) > 0 and len(set(totals[1:])) == 1:
            pick = per_block[1] if totals[0] != totals[1] else per_block[0]
            note = "tensor names matching {} (per-block totals {})".format(pat.format("N"), totals)
            if totals[0] != totals[1]:
                note = note + "; block 0 also holds shared ops, so block 1 is reported"
            return dict(pick), note
    est = {k: v // n_layer for k, v in hist.items() if v >= n_layer}
    return est, "estimated as count // 12 for operators that occur at least 12 times"


def _write_listing(g, rows, name):
    W = g["WORK"]
    lines = ["index\top\toutputs"]
    for r in rows:
        lines.append("{}\t{}\t{}".format(r["index"], r["op"], " | ".join(r["outputs"])[:400]))
    (W / "ir" / "T3.1_{}_tflite_ops.tsv".format(name)).write_text("\n".join(lines))


def _resnet_check(g, it, imgs, ref = None):
    torch = g["torch"]
    outs = np.stack([g["run_interp"](it, imgs[i:i + 1])[0][0] for i in range(len(imgs))])
    if ref is None:
        with torch.no_grad():
            ref = np.stack([g["resnet"](torch.from_numpy(imgs[i:i + 1].copy())).numpy()[0]
                            for i in range(len(imgs))])
    return outs, ref


def t3_1(g, cfg):
    W = g["WORK"]
    S = Store(W, "T3.1")
    lt = g["litert_torch"]
    torch = g["torch"]
    for name, m, x in _models(g):
        fp32, _ = _paths(g)[name]
        log = W / "logs" / "T3.1_litert_convert_{}.txt".format(name)
        progress("T3.1 converting {} with litert-torch (log {})".format(name, log.name))
        t0 = time.perf_counter()
        with capture_fd(log):
            lt.convert(m, (x,)).export(str(fp32))
        t_conv = time.perf_counter() - t0
        progress("T3.1 {} converted in {:.0f}s; verifying".format(name, t_conv))
        it = g["make_interp"](fp32)
        if name == "resnet18":
            imgs = g["images"][:cfg.n_check_images]
            out, ref = _resnet_check(g, it, imgs)
            verify = {"max_abs_logit_err": float(np.abs(out - ref).max()),
                      "top1_agreement": float((out.argmax(-1) == ref.argmax(-1)).mean()),
                      "n_images": len(imgs)}
        else:
            out = g["run_interp"](it, x.numpy())[0]
            with torch.no_grad():
                ref = m(x).numpy()
            verify = {"max_abs_logit_err": float(np.abs(out - ref).max()),
                      "argmax_agreement": float((out.argmax(-1) == ref.argmax(-1)).mean()),
                      "positions": int(ref.shape[1])}
        hist = dict(g["tflite_ops"](fp32))
        rows, dtypes, elems = _op_listing(g, fp32)
        _write_listing(g, rows, name)
        res = {"convert_seconds": t_conv, "size_mb": fp32.stat().st_size / 1e6,
               "stages": _stages(log.read_text(errors = "replace")), "verify": verify,
               "hist": hist, "total_ops": int(sum(hist.values())),
               "tensor_dtypes": dtypes, "tensor_elements_by_dtype": elems,
               "n_transpose": hist.get("TRANSPOSE", 0)}
        if name == "gpt2":
            res["block0_hist"], res["block0_method"] = _block0_hist(rows, hist)
        S[name] = res


# Task 3.2
def _table(section, title):
    lines = section.splitlines()
    for i, line in enumerate(lines):
        if "=" * 10 in line and title in line:
            rows = []
            for row in lines[i + 2:]:
                if not row.strip() or "=" * 10 in row:
                    break
                cells = [c.strip() for c in row.split("\t") if c.strip()]
                if cells:
                    rows.append(cells)
            return rows
    return []


def _num(s):
    try:
        return float(str(s).rstrip("%"))
    except ValueError:
        return None


def parse_benchmark_model(out, header):
    d = {}
    m = re.search(r"Explicitly applied XNNPACK delegate.*|Replacing \d+ out of \d+ node\(s\).*", out)
    d["delegation"] = m.group(0).strip() if m else ""
    m1 = re.search(r"(\d+) delegate kernels", out)
    m2 = re.search(r"yielding (\d+) partitions", out)
    if m1:
        d["partitions"] = int(m1.group(1))
    elif m2:
        d["partitions"] = int(m2.group(1))
    elif "completely executed" in d["delegation"]:
        d["partitions"] = 1
    m = re.search(r"Inference \(avg\): ([\d.e+]+)", out)
    d["avg_inference_us"] = float(m.group(1)) if m else None
    sec = out[out.find(header):] if header in out else ""
    run_order = []
    for c in _table(sec, "Run Order"):
        if len(c) >= 8:
            run_order.append({"type": c[0], "avg_ms": _num(c[2]), "pct": _num(c[3]),
                              "times": _num(c[6]), "name": c[7]})
    by_type = []
    for c in _table(sec, "Summary by node type"):
        if len(c) >= 7:
            by_type.append({"type": c[0], "count": _num(c[1]), "avg_ms": _num(c[2]),
                            "pct": _num(c[3]), "times": _num(c[6])})
    d["run_order"] = run_order
    d["by_type"] = by_type
    d["top5_by_type"] = sorted(by_type, key = lambda r: -(r["avg_ms"] or 0))[:5]
    fallback = collections.Counter(r["type"] for r in run_order
                                   if not r["name"].startswith("Delegate/")
                                   and "delegate" not in r["type"].lower())
    d["fallback_ops"] = dict(fallback)
    d["delegate_nodes_in_run_order"] = sum(1 for r in run_order if "delegate" in r["type"].lower())
    return d


def _bm(g, path, xnnpack):
    extra = "--warmup_runs=10 --num_runs=20"
    out = g["run_benchmark_model"](path, xnnpack = xnnpack, extra = extra)
    problems = g["bm_problems"](out)
    if any("Unconsumed" in p for p in problems):
        out = g["run_benchmark_model"](path, xnnpack = xnnpack)
        extra = ""
        problems = g["bm_problems"](out)
    d = parse_benchmark_model(out, g["PROFILE_HEADER"])
    d["problems"] = problems[:5]
    d["extra_flags"] = extra
    return d


def _delegate_nodes(g, path):
    try:
        it = g["make_interp"](path, xnnpack = True)
        ops = it._get_ops_details()
        return sum(1 for o in ops if "DELEGATE" in str(o["op_name"]).upper())
    except Exception as e:
        return "n/a ({})".format(repr(e)[:100])


def t3_2(g, cfg):
    W = g["WORK"]
    S = Store(W, "T3.2")
    torch = g["torch"]
    for name, m, x in _models(g):
        fp32, _ = _paths(g)[name]
        res = {}
        for xnn in (True, False):
            tag = "xnnpack" if xnn else "builtin"
            progress("T3.2 {} {}: Python interpreter latency".format(name, tag))
            it = g["make_interp"](fp32, xnnpack = xnn)
            arr = x.numpy()
            lat = g["bench"](lambda: g["run_interp"](it, arr), warmup = cfg.warmup, runs = cfg.runs)
            progress("T3.2 {} {}: benchmark_model with operator profiling".format(name, tag))
            res[tag] = {"latency_python": lat, "benchmark_model": _bm(g, fp32, xnn)}
        res["delegate_nodes_python"] = _delegate_nodes(g, fp32)
        torch.set_num_threads(g["NUM_THREADS"])
        with torch.no_grad():
            res["latency_pytorch_eager"] = g["bench"](lambda: m(x), warmup = cfg.warmup, runs = cfg.runs)
        S[name] = res


# Task 3.3
def _nll(logits, ids):
    l = logits[:-1].astype(np.float64)
    mx = l.max(-1, keepdims = True)
    lse = mx[:, 0] + np.log(np.exp(l - mx).sum(-1))
    tgt = l[np.arange(len(l)), ids[1:]]
    return float((lse - tgt).sum()), len(l)


def _ppl(fn, windows):
    tot, n = 0, 0
    for w in windows:
        logits = fn(w[None])
        a, b = _nll(np.asarray(logits)[0], w)
        tot = tot + a
        n = n + b
    return float(np.exp(tot / n)), n


def t3_3(g, cfg):
    W = g["WORK"]
    S = Store(W, "T3.3")
    torch = g["torch"]
    from ai_edge_quantizer import quantizer, recipe
    for name, m, x in _models(g):
        fp32, int8 = _paths(g)[name]
        progress("T3.3 {}: dynamic-range INT8 quantization".format(name))
        if int8.exists():
            int8.unlink()
        t0 = time.perf_counter()
        qt = quantizer.Quantizer(str(fp32))
        qt.load_quantization_recipe(recipe.dynamic_wi8_afp32())
        qt.quantize().export_model(str(int8))
        t_q = time.perf_counter() - t0
        res = {"quantize_seconds": t_q, "recipe": "dynamic_wi8_afp32"}
        for tag, p in [("fp32", fp32), ("int8", int8)]:
            it = g["make_interp"](p)
            arr = x.numpy()
            lat = g["bench"](lambda: g["run_interp"](it, arr), warmup = cfg.warmup, runs = cfg.runs)
            hist = dict(g["tflite_ops"](p))
            rows, dtypes, elems = _op_listing(g, p)
            res[tag] = {"size_mb": p.stat().st_size / 1e6, "latency_xnnpack": lat, "hist": hist,
                        "total_ops": int(sum(hist.values())), "tensor_dtypes": dtypes,
                        "tensor_elements_by_dtype": elems}
        progress("T3.3 {}: benchmark_model profile of the INT8 model".format(name))
        res["int8"]["benchmark_model"] = _bm(g, int8, True)
        if name == "resnet18":
            n = cfg.n_top1_images
            imgs = g["images"][:n]
            progress("T3.3 resnet18: top-1 on {} images (FP32 vs INT8)".format(n))
            o32, ref = _resnet_check(g, g["make_interp"](fp32), imgs)
            o8, _ = _resnet_check(g, g["make_interp"](int8), imgs, ref = ref)
            labels = np.repeat(IMAGENETTE_IDX, 20)[:n] if len(g["images"]) == 200 else None
            res["accuracy"] = {
                "n_images": n,
                "top1_agreement_int8_vs_fp32": float((o8.argmax(-1) == o32.argmax(-1)).mean()),
                "top1_agreement_fp32_vs_pytorch": float((o32.argmax(-1) == ref.argmax(-1)).mean()),
                "max_abs_logit_diff_int8_vs_fp32": float(np.abs(o8 - o32).max()),
                "imagenette_top1_fp32": (float((o32.argmax(-1) == labels).mean())
                                         if labels is not None else None),
                "imagenette_top1_int8": (float((o8.argmax(-1) == labels).mean())
                                         if labels is not None else None)}
        else:
            wins = g["windows"][:cfg.n_windows]
            progress("T3.3 gpt2: perplexity on {} windows (PyTorch, FP32, INT8)".format(len(wins)))
            with torch.no_grad():
                ppl_pt, ntok = _ppl(lambda a: m(torch.from_numpy(a.copy())).numpy(), wins)
            it32, it8 = g["make_interp"](fp32), g["make_interp"](int8)
            ppl32, _ = _ppl(lambda a: g["run_interp"](it32, a)[0], wins)
            ppl8, _ = _ppl(lambda a: g["run_interp"](it8, a)[0], wins)
            res["perplexity"] = {"pytorch": ppl_pt, "fp32": ppl32, "int8": ppl8,
                                 "n_windows": len(wins), "n_tokens_scored": ntok}
        S[name] = res


# Tutorial checks
def tutorial_checks(g, cfg):
    """The tutorial's tiny model uses exact (erf) GELU. With the JAX that pip resolves on
    Kaggle, litert-torch lowers erf to a StableHLO op (fma) that its converter cannot
    serialize (vhlo.fma_v1 -> v1.19.0), so tutorial cell 40 fails and checks L2-L5 cannot
    run. aten.gelu with approximate="tanh" fails the same way. This repeats L2-L5 on the
    same tiny model with GELU written out of basic ops, as GPT-2's NewGELU is, and records
    both outcomes, without changing the tutorial's own file."""
    import json
    torch = g["torch"]
    W = g["WORK"]
    out = {"reason": "tutorial cell 40: litert-torch failed to lower exact GELU (jax erf -> "
                     "vhlo.fma_v1, not serializable to StableHLO plugin 1.19.0)",
           "original_errors": [e["error"][-600:] for e in g.get("_TUTORIAL_ERRORS", [])
                               if e["cell"] == 40]}

    class TinyNetTanh(torch.nn.Module):
        def __init__(self, base):
            super().__init__()
            self.conv, self.fc = base.conv, base.fc

        def forward(self, x):
            y = torch.relu(self.conv(x))
            y = y.mean(dim = (2, 3))
            z = self.fc(y)
            # GELU written out as GPT-2's NewGELU does: litert-torch converts these basic ops,
            # while aten.gelu (exact or tanh) goes through the failing JAX lowering.
            return 0.5 * z * (1 + torch.tanh(0.7978845608028654 * (z + 0.044715 * torch.pow(z, 3))))

    tiny = TinyNetTanh(g["tiny"]).eval()
    x = g["x_tiny"]
    with torch.no_grad():
        ref = tiny(x).numpy()
    path = W / "models" / "tiny_tanh_fp32.tflite"
    g["litert_torch"].convert(tiny, (x,)).export(str(path))
    res = {}
    for check_id, xnn in [("L2 tiny conversion (XNNPACK)", True), ("L3 XNNPACK disabled", False)]:
        o = g["run_interp"](g["make_interp"](path, xnnpack = xnn), x.numpy())[0]
        err = float(np.abs(o - ref).max())
        res[check_id] = {"pass": err < 1e-4, "detail": "max abs diff {:.2e}".format(err)}
    from ai_edge_quantizer import quantizer, recipe
    q = W / "models" / "tiny_tanh_int8.tflite"
    if q.exists():
        q.unlink()
    qt = quantizer.Quantizer(str(path))
    qt.load_quantization_recipe(recipe.dynamic_wi8_afp32())
    qt.quantize().export_model(str(q))
    oq = g["run_interp"](g["make_interp"](q), x.numpy())[0]
    res["L4 quantizer"] = {"pass": q.exists(), "detail": "{} -> {} bytes, max abs diff {:.2e}".format(
        path.stat().st_size, q.stat().st_size, float(np.abs(oq - ref).max()))}
    problems = []
    for xnn in (True, False):
        problems = problems + g["bm_problems"](g["run_benchmark_model"](path, xnnpack = xnn))
    res["L5 benchmark tool"] = {"pass": not problems, "detail": "per-operator tables printed" if
                                not problems else str(problems[:3])}
    for k, v in res.items():
        print("[{}] {} (tanh-GELU tiny model): {}".format("PASS" if v["pass"] else "FAIL", k, v["detail"]))
    out["checks_on_tanh_gelu_tiny_model"] = res
    (W / "verification_litert_supplement.json").write_text(json.dumps(out, indent = 2))
