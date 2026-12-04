"""Tasks 5 to 9 (session 'llamacpp'). `g` is the tutorial notebook's namespace."""
import collections
import inspect
import json
import os
import pathlib
import re
import shlex
import sys
import time

import numpy as np

from pa5_pipeline.common import Store, progress, run_cmd

NPROC = os.cpu_count() or 4
QWEN_TYPES = ["Q8_0", "Q6_K", "Q4_K_M", "Q3_K_M", "Q2_K"]

# Bytes per block and weights per block, from the block structs in ggml-common.h.
BLOCKS = {
    "Q8_0": (34, 32, "fp16 d (2 B) + 32 x int8 qs (32 B)"),
    "Q4_0": (18, 32, "fp16 d (2 B) + 16 B qs: 32 x 4-bit, element j in the low nibble of "
                     "byte j, element j+16 in the high nibble"),
    "Q4_K": (144, 256, "super-block of 256: fp16 d + fp16 dmin (4 B) + 12 B of 6-bit "
                       "scales and mins for 8 sub-blocks of 32 + 128 B of 4-bit quants"),
    "Q5_K": (176, 256, "d, dmin (4 B) + 12 B scales/mins + 32 B high bits + 128 B low 4 bits"),
    "Q6_K": (210, 256, "128 B low 4 bits + 64 B high 2 bits + 16 x int8 scales + fp16 d"),
    "Q3_K": (110, 256, "32 B high-bit mask + 64 B low 2 bits + 12 B 6-bit scales + fp16 d"),
    "Q2_K": (84, 256, "16 B 4-bit scales/mins + 64 B 2-bit quants + fp16 d, dmin (4 B)"),
    "F16": (2, 1, "IEEE half"), "BF16": (2, 1, "bfloat16"), "F32": (4, 1, "IEEE single"),
}


def bpw(t):
    b, n, _ = BLOCKS[t]
    return 8 * b / n


# Helpers
def _bin(g, tool):
    return "{}/{}".format(g["BIN"], tool)


def _logdir(g, sub):
    d = g["WORK"] / "logs" / sub
    d.mkdir(parents = True, exist_ok = True)
    return d


def quantize(g, src, dst, qtype, pure = False, imatrix = None):
    dst = pathlib.Path(dst)
    if dst.exists() and dst.stat().st_size > 0:
        return None
    flags = ("--pure " if pure else "") + ("--imatrix {} ".format(imatrix) if imatrix else "")
    part = dst.with_name(dst.name + ".part")
    log = _logdir(g, "quantize") / "{}.txt".format(dst.stem)
    progress("llama-quantize {} -> {} ({})".format(pathlib.Path(src).name, dst.name, qtype))
    t0 = time.perf_counter()
    rc, out = run_cmd("{} {}{} {} {} {}".format(_bin(g, "llama-quantize"), flags, src, part, qtype,
                                                NPROC), log = log, echo = False)
    if rc != 0 or not part.exists():
        raise RuntimeError("llama-quantize failed for {}: {}".format(dst.name, out[-800:]))
    os.replace(part, dst)
    return time.perf_counter() - t0


def _field_value(f):
    try:
        v = f.contents()
    except Exception:
        try:
            v = [f.parts[i].tolist() for i in f.data]
            v = v[0] if len(v) == 1 else v
        except Exception:
            return "?"
    if isinstance(v, (bytes, bytearray)):
        v = v.decode(errors = "replace")
    if isinstance(v, (list, tuple)):
        if len(v) > 8:
            return "[{} items]".format(len(v))
        v = [x.decode(errors = "replace") if isinstance(x, (bytes, bytearray)) else x for x in v]
    if hasattr(v, "tolist"):
        v = v.tolist()
    return v


def gguf_info(g, path):
    r = g["GGUFReader"](str(path))
    tensors = [{"name": t.name, "type": t.tensor_type.name, "shape": [int(s) for s in t.shape],
                "n_elements": int(t.n_elements), "n_bytes": int(t.n_bytes)} for t in r.tensors]
    meta = {k: _field_value(f) for k, f in r.fields.items()}
    return r, tensors, meta


def type_hist(tensors):
    h = collections.defaultdict(lambda: {"tensors": 0, "elements": 0, "bytes": 0})
    for t in tensors:
        e = h[t["type"]]
        e["tensors"] = e["tensors"] + 1
        e["elements"] = e["elements"] + t["n_elements"]
        e["bytes"] = e["bytes"] + t["n_bytes"]
    return dict(h)


def _arch(meta):
    a = meta.get("general.architecture", "llama")
    get = lambda k, d=None: meta.get("{}.{}".format(a, k), d)
    n_embd = int(get("embedding_length"))
    n_head = int(get("attention.head_count"))
    n_kv = int(get("attention.head_count_kv", n_head) or n_head)
    d_head = int(get("attention.key_length", n_embd // n_head) or n_embd // n_head)
    return {"arch": a, "n_layer": int(get("block_count")), "n_embd": n_embd, "n_head": n_head,
            "n_kv_head": n_kv, "d_head": d_head, "n_ff": int(get("feed_forward_length", 0) or 0),
            "n_ctx_train": int(get("context_length", 0) or 0)}


def _flag_style(g):
    """Flash-attention flag syntax differs between tools and releases; read it from --help."""
    styles = {}
    for tool in ["llama-bench", "llama-perplexity"]:
        rc, out = run_cmd("{} --help".format(_bin(g, tool)), echo = False)
        line = next((l for l in out.splitlines() if "--flash-attn" in l or re.search(r"-fa\b", l)), "")
        styles[tool] = "on" if ("on|off" in line or "auto" in line) else "1"
    return styles


# GPT-2 prep
def _gpt2_files(g):
    M = g["WORK"] / "models"
    return {"F32": g["F32"], "F16": M / "gpt2-f16.gguf",
            "Q8_0_pure": g["Q8"], "Q4_0_pure": M / "gpt2-q4_0-pure.gguf",
            "Q8_0": M / "gpt2-q8_0.gguf", "Q4_0": M / "gpt2-q4_0.gguf", "Q4_K_M": M / "gpt2-q4_k_m.gguf"}


def prep_gpt2(g, cfg):
    f = _gpt2_files(g)
    if not f["F16"].exists():
        progress("converting GPT-2 to F16 GGUF")
        rc, out = run_cmd("{} {}/convert_hf_to_gguf.py {} --outtype f16 --outfile {}".format(
            sys.executable, g["LLAMA"], g["gpt2_dir"], f["F16"]),
            log = _logdir(g, "convert") / "gpt2_f16.txt", echo = False)
        if rc != 0:
            raise RuntimeError(out[-800:])
    quantize(g, f["F32"], f["Q4_0_pure"], "Q4_0", pure = True)
    for t in ["Q8_0", "Q4_0", "Q4_K_M"]:
        quantize(g, f["F32"], f[t], t)
    Store(g["WORK"], "gpt2_files").update(**{k: {"path": str(v), "mb": v.stat().st_size / 1e6}
                                             for k, v in f.items() if v.exists()})


# T5.1
HF2GGUF = [
    (r"^(?:transformer\.)?wte\.weight$", "token_embd.weight"),
    (r"^(?:transformer\.)?wpe\.weight$", "position_embd.weight"),
    (r"^(?:transformer\.)?ln_f\.(weight|bias)$", r"output_norm.\1"),
    (r"^(?:transformer\.)?h\.(\d+)\.ln_1\.(weight|bias)$", r"blk.\1.attn_norm.\2"),
    (r"^(?:transformer\.)?h\.(\d+)\.attn\.c_attn\.(weight|bias)$", r"blk.\1.attn_qkv.\2"),
    (r"^(?:transformer\.)?h\.(\d+)\.attn\.c_proj\.(weight|bias)$", r"blk.\1.attn_output.\2"),
    (r"^(?:transformer\.)?h\.(\d+)\.ln_2\.(weight|bias)$", r"blk.\1.ffn_norm.\2"),
    (r"^(?:transformer\.)?h\.(\d+)\.mlp\.c_fc\.(weight|bias)$", r"blk.\1.ffn_up.\2"),
    (r"^(?:transformer\.)?h\.(\d+)\.mlp\.c_proj\.(weight|bias)$", r"blk.\1.ffn_down.\2"),
    (r"^lm_head\.weight$", "output.weight"),
]


def hf_to_gguf(name):
    for pat, rep in HF2GGUF:
        if re.match(pat, name):
            return re.sub(pat, rep, name)
    return None


def t5_1(g, cfg):
    W = g["WORK"]
    S = Store(W, "T5.1")
    F32 = g["F32"]
    rc, dump = run_cmd("gguf-dump {}".format(F32), echo = False)
    (W / "logs" / "T5.1_gguf_dump_gpt2_f32.txt").write_text(dump)
    r, tensors, meta = gguf_info(g, F32)
    gg = {t.name: np.asarray(t.data) for t in r.tensors}
    from safetensors.numpy import load_file
    hf = load_file(str(pathlib.Path(g["gpt2_dir"]) / "model.safetensors"))
    try:
        import gguf
        tmap = gguf.get_tensor_name_map(gguf.MODEL_ARCH.GPT2, 12)
    except Exception:
        tmap = None
    rows = []
    for hname in sorted(hf, key = lambda s: [int(t) if t.isdigit() else t for t in re.split(r"(\d+)", s)]):
        arr = hf[hname]
        gname = hf_to_gguf(hname)
        row = {"hf": hname, "hf_shape": list(arr.shape), "gguf": gname}
        if tmap is not None:
            try:
                row["gguf_py_map"] = tmap.get_name(hname, try_suffixes = (".weight", ".bias"))
            except Exception:
                row["gguf_py_map"] = None
        if gname is None or gname not in gg:
            row["status"] = "dropped (not stored in the GGUF file)"
        else:
            d = gg[gname]
            row["gguf_numpy_shape"] = list(d.shape)
            row["gguf_ne"] = next(t["shape"] for t in tensors if t["name"] == gname)
            if d.shape == arr.shape and np.allclose(d, arr, rtol = 0, atol = 1e-7):
                row["status"] = "unchanged"
            elif arr.ndim == 2 and d.shape == arr.T.shape and np.allclose(d, arr.T, rtol = 0, atol = 1e-7):
                row["status"] = "transposed"
            elif d.size == arr.size and np.allclose(d.reshape(-1), arr.reshape(-1), rtol = 0, atol = 1e-7):
                row["status"] = "reshaped"
            else:
                row["status"] = "values differ"
        rows.append(row)
    mapped = {r["gguf"] for r in rows}
    S.update(metadata = meta, tensors = tensors, mapping = rows, n_tensors = len(tensors),
             file_mb = F32.stat().st_size / 1e6,
             tensor_mb = sum(t["n_bytes"] for t in tensors) / 1e6,
             gguf_not_from_hf = [t["name"] for t in tensors if t["name"] not in mapped],
             status_counts = dict(collections.Counter(re.sub(r"\d+", "N", r["status"]) for r in rows)),
             hparams = _arch(meta),
             note_tied_output = ("output.weight" not in gg))


# T5.2
def dequant_q8_0(raw):
    """block_q8_0 (ggml-common.h): fp16 d, then 32 int8 qs.  x = d * q.
    raw: uint8 array (rows, bytes_per_row) as stored in the file -> float32 (rows, cols)."""
    raw = np.ascontiguousarray(raw, dtype = np.uint8)
    rows, bpr = raw.shape
    nb = bpr // 34
    b = raw.reshape(rows, nb, 34)
    d = b[:, :, :2].copy().view(np.float16).astype(np.float32) # (rows, nb, 1)
    q = b[:, :, 2:].view(np.int8).astype(np.float32) # (rows, nb, 32)
    return (d * q).reshape(rows, nb * 32)


def dequant_q4_0(raw):
    """block_q4_0 (ggml-common.h): fp16 d, then 16 bytes qs holding 32 4-bit values.
    Byte j holds element j in its low nibble and element j + 16 in its high nibble.
    x = d * (q - 8)."""
    raw = np.ascontiguousarray(raw, dtype = np.uint8)
    rows, bpr = raw.shape
    nb = bpr // 18
    b = raw.reshape(rows, nb, 18)
    d = b[:, :, :2].copy().view(np.float16).astype(np.float32) # (rows, nb, 1)
    qs = b[:, :, 2:] # (rows, nb, 16)
    lo = (qs & 0x0F).astype(np.int8) - 8 # elements 0..15
    hi = (qs >> 4).astype(np.int8) - 8 # elements 16..31
    q = np.concatenate([lo, hi], axis = -1).astype(np.float32) # (rows, nb, 32)
    return (d * q).reshape(rows, nb * 32)


def tensor_class(name):
    if "attn_qkv" in name or "attn_output" in name or re.search(r"attn_[qkv]\.", name):
        return "attention"
    if "ffn_" in name and "norm" not in name:
        return "mlp"
    if "token_embd" in name or "position_embd" in name:
        return "embeddings"
    return "other"


def t5_2(g, cfg):
    W = g["WORK"]
    S = Store(W, "T5.2")
    f = _gpt2_files(g)
    quantize(g, f["F32"], f["Q4_0_pure"], "Q4_0", pure = True)
    GGUFReader, dequantize = g["GGUFReader"], g["dequantize"]
    orig = {t.name: np.asarray(t.data, dtype = np.float32) for t in GGUFReader(str(f["F32"])).tensors}
    out = {"code": inspect.getsource(dequant_q8_0) + "\n\n" + inspect.getsource(dequant_q4_0),
           "layouts": {k: BLOCKS[k] for k in ["Q8_0", "Q4_0"]}}
    for fmt, path, fn in [("Q8_0", f["Q8_0_pure"], dequant_q8_0), ("Q4_0", f["Q4_0_pure"], dequant_q4_0)]:
        progress("T5.2 dequantizing every {} tensor and comparing".format(fmt))
        r = GGUFReader(str(path))
        per, types = [], collections.Counter()
        agg = collections.defaultdict(lambda: {"n": 0, "sse": 0, "ssw": 0, "max_abs": 0,
                                               "tensors": 0})
        t_mine = t_ref = 0
        example = None
        for t in r.tensors:
            types[t.tensor_type.name] = types[t.tensor_type.name] + 1
            if t.tensor_type.name != fmt:
                continue
            raw = np.asarray(t.data)
            w = orig[t.name]
            t0 = time.perf_counter()
            mine = fn(raw).reshape(w.shape)
            t_mine = t_mine + (time.perf_counter() - t0)
            t0 = time.perf_counter()
            ref = dequantize(raw, t.tensor_type).reshape(w.shape)
            t_ref = t_ref + (time.perf_counter() - t0)
            e = mine.astype(np.float64) - w
            cls = tensor_class(t.name)
            row = {"name": t.name, "class": cls, "shape": list(w.shape),
                   "max_abs_err": float(np.abs(e).max()),
                   "rmse": float(np.sqrt(np.mean(e * e))),
                   "rel_err_fro": float(np.linalg.norm(e) / np.linalg.norm(w)),
                   "max_abs_w": float(np.abs(w).max()),
                   "ref_max_diff": float(np.abs(mine - ref).max()),
                   "ref_bit_exact": bool(np.array_equal(mine, ref))}
            per.append(row)
            a = agg[cls]
            a["n"] = a["n"] + e.size
            a["sse"] = a["sse"] + (float((e * e).sum()))
            a["ssw"] = a["ssw"] + (float((w.astype(np.float64) ** 2).sum()))
            a["max_abs"] = max(a["max_abs"], row["max_abs_err"])
            a["tensors"] = a["tensors"] + 1
            if example is None:
                blk = raw[0, :BLOCKS[fmt][0]]
                example = {"tensor": t.name, "first_block_bytes_hex": blk.tobytes().hex(),
                           "d": float(blk[:2].copy().view(np.float16)[0]),
                           "first_8_values_mine": mine[0, :8].tolist(),
                           "first_8_values_orig": w[0, :8].tolist()}
        classes = {c: {"tensors": a["tensors"], "max_abs_err": a["max_abs"],
                       "rmse": (a["sse"] / a["n"]) ** 0.5 if a["n"] else None,
                       "rel_err_fro": (a["sse"] / a["ssw"]) ** 0.5 if a["ssw"] else None}
                   for c, a in agg.items()}
        out[fmt] = {"file": str(path), "types_in_file": dict(types), "classes": classes,
                    "per_tensor": per, "all_bit_exact_vs_reference": all(p["ref_bit_exact"] for p in per),
                    "max_diff_vs_reference": max((p["ref_max_diff"] for p in per), default = None),
                    "seconds_mine": t_mine, "seconds_reference": t_ref, "example_block": example}
    S.update(**out)


# T5.3
def t5_3(g, cfg):
    W = g["WORK"]
    S = Store(W, "T5.3")
    f = _gpt2_files(g)
    for t in ["Q8_0", "Q4_0", "Q4_K_M"]:
        quantize(g, f["F32"], f[t], t)
    _, t32, _ = gguf_info(g, f["F32"])
    header = f["F32"].stat().st_size - sum(t["n_bytes"] for t in t32)
    nominal = {"Q8_0": "Q8_0", "Q4_0": "Q4_0", "Q4_K_M": "Q4_K"}
    res = {"bpw_by_hand": {k: {"bytes_per_block": BLOCKS[k][0], "weights_per_block": BLOCKS[k][1],
                               "bpw": bpw(k), "layout": BLOCKS[k][2]}
                           for k in ["Q8_0", "Q4_0", "Q4_K", "Q6_K", "Q5_K", "Q3_K", "Q2_K"]},
           "f32_header_and_metadata_bytes": header}
    for fmt in ["Q8_0", "Q4_0", "Q4_K_M"]:
        nb = nominal[fmt]
        blk = BLOCKS[nb][1]
        pred = header
        for t in t32:
            if len(t["shape"]) == 2 and t["shape"][0] % blk == 0:
                pred = pred + (t["n_elements"] * bpw(nb) / 8)
            else:
                pred = pred + t["n_bytes"]
        _, tq, _ = gguf_info(g, f[fmt])
        actual = f[fmt].stat().st_size
        res[fmt] = {"nominal_type": nb, "nominal_bpw": bpw(nb), "predicted_bytes": pred,
                    "actual_bytes": actual, "diff_pct": 100 * (actual - pred) / pred,
                    "tensor_bytes": sum(t["n_bytes"] for t in tq),
                    "header_bytes": actual - sum(t["n_bytes"] for t in tq),
                    "effective_bpw_all_tensors": 8 * sum(t["n_bytes"] for t in tq) /
                    sum(t["n_elements"] for t in tq),
                    "type_hist": type_hist(tq),
                    "non_nominal_tensors": [(t["name"], t["type"]) for t in tq
                                            if t["type"] not in (nb, "F32")][:40]}
    S.update(**res)


# T6
NODE_RE = re.compile(r"^\w+:\s+(\S+) = \((\w+)\)\s+(\w+)\((.*)\) = \{([^}]*)\}", re.M)


def parse_eval_callback(text):
    nodes = [{"name": m.group(1), "dtype": m.group(2), "op": m.group(3), "srcs": m.group(4),
              "shape": m.group(5)} for m in NODE_RE.finditer(text)]
    # Keep the first graph (the prompt); a second evaluation starts with 'embd' again.
    first, seen = [], 0
    for n in nodes:
        if n["name"] in ("embd", "inp_embd"):
            seen = seen + 1
            if seen > 1:
                break
        first.append(n)
    start = next((i for i, n in enumerate(first) if n["name"].endswith("-0")), None)
    end = next((i for i, n in enumerate(first) if n["name"].endswith("-1")), None)
    block = first[start:end] if start is not None else []
    return nodes, first, block


def t6(g, cfg):
    W = g["WORK"]
    S = Store(W, "T6")
    prompt = "The capital of France is"
    log = W / "logs" / "T6_eval_callback_gpt2_f32.txt"
    rc, out = run_cmd("{} -m {} -p {} -n 1 -t {}".format(_bin(g, "llama-eval-callback"), g["F32"],
                                                         shlex.quote(prompt), g["NUM_THREADS"]),
                      log = log, echo = False)
    nodes, first, block = parse_eval_callback(out)
    lines = ["name\top\tdtype\toutput_shape(ggml order)\tsources"]
    lines = lines + ["{}\t{}\t{}\t{}\t{}".format(n["name"], n["op"], n["dtype"], n["shape"], n["srcs"][:200])
              for n in first]
    (W / "ir" / "T6_ggml_graph_gpt2.tsv").write_text("\n".join(lines))
    S.update(prompt = prompt, n_nodes_total_printed = len(nodes), n_nodes_first_graph = len(first),
             first_graph_hist = dict(collections.Counter(n["op"] for n in first)),
             block0_hist = dict(collections.Counter(n["op"] for n in block)),
             block0_nodes = [[n["name"], n["op"], n["shape"]] for n in block],
             block0_n_nodes = len(block),
             block0_compute_nodes = sum(1 for n in block if n["op"] not in
                                      ("VIEW", "RESHAPE", "PERMUTE", "TRANSPOSE", "CPY", "SET_ROWS",
                                       "CONT", "DUP")),
             flash_attention_used = any(n["op"] == "FLASH_ATTN_EXT" for n in first),
             softmax_with_mask = [n["srcs"][:160] for n in block if n["op"] == "SOFT_MAX"][:2])


# Qwen prep
def qwen_f16(g):
    return pathlib.Path(g["qwen"]["qwen2.5-1.5b-instruct-fp16.gguf"])


def qwen_file(g, t, imat = False):
    if t == "F16":
        return qwen_f16(g)
    return pathlib.Path(g["QWEN"]) / "qwen2.5-1.5b-{}{}.gguf".format(t.lower(), "-imat" if imat else "")


def prep_qwen(g, cfg):
    S = Store(g["WORK"], "qwen_files")
    for t in QWEN_TYPES:
        sec = quantize(g, qwen_f16(g), qwen_file(g, t), t)
        S[t] = {"path": str(qwen_file(g, t)), "mb": qwen_file(g, t).stat().st_size / 1e6,
                "quantize_seconds": sec if sec is not None else S.get(t, {}).get("quantize_seconds")}
    S["F16"] = {"path": str(qwen_f16(g)), "mb": qwen_f16(g).stat().st_size / 1e6,
                "source": "Qwen/Qwen2.5-1.5B-Instruct-GGUF qwen2.5-1.5b-instruct-fp16.gguf"}
    off = pathlib.Path(g["qwen"]["qwen2.5-1.5b-instruct-q4_k_m.gguf"])
    if off.exists():
        _, a, _ = gguf_info(g, off)
        _, b, _ = gguf_info(g, qwen_file(g, "Q4_K_M"))
        S["official_vs_own_Q4_K_M"] = {"official_mb": off.stat().st_size / 1e6,
                                       "own_mb": qwen_file(g, "Q4_K_M").stat().st_size / 1e6,
                                       "official_types": type_hist(a), "own_types": type_hist(b)}


# T7.1
COPY_C = r"""
#include <stdio.h>
#include <stdlib.h>
#include <omp.h>
/* Large-array copy b[i] = a[i]; bandwidth counts bytes read + bytes written. */
int main(int argc, char **argv) {
    size_t bytes = argc > 1 ? strtoull(argv[1], 0, 10) : (1ULL << 30);
    int reps = argc > 2 ? atoi(argv[2]) : 10;
    size_t n = bytes / sizeof(double);
    double *a = aligned_alloc(64, n * sizeof(double)), *b = aligned_alloc(64, n * sizeof(double));
    #pragma omp parallel for schedule(static)
    for (size_t i = 0; i < n; i++) { a[i] = (double)(i & 1023); b[i] = 0.0; }
    double best = 1e30, sum = 0.0;
    for (int r = 0; r < reps; r++) {
        double t0 = omp_get_wtime();
        #pragma omp parallel for schedule(static)
        for (size_t i = 0; i < n; i++) b[i] = a[i];
        double t = omp_get_wtime() - t0;
        if (t < best) best = t;
        sum += b[(r * 7919) % n];
    }
    printf("threads=%d array_bytes=%zu best_s=%.6f GBps=%.3f check=%.1f\n",
           omp_get_max_threads(), n * sizeof(double), best, 2.0 * n * sizeof(double) / best / 1e9, sum);
    return 0;
}
"""


def measure_bandwidth(g, cfg):
    W = g["WORK"]
    d = W / "code_t7"
    d.mkdir(parents = True, exist_ok = True)
    (d / "copy_bw.c").write_text(COPY_C)
    exe = d / "copy_bw"
    rc, out = run_cmd("gcc -O2 -march=native -fopenmp -o {} {}".format(exe, d / "copy_bw.c"), echo = False)
    res = {"method": "C OpenMP copy b[i]=a[i], two {:.2f} GiB arrays, best of {} reps; "
                     "bytes = read + written".format(cfg.bw_bytes / 2 ** 30, cfg.bw_reps),
           "source": COPY_C, "c": {}}
    if rc == 0:
        for t in sorted({1, 2, NPROC}):
            # Spread threads over physical cores: with 2 threads on 2 hyperthreads of one core
            # the copy is limited by that core and underestimates the bandwidth llama.cpp gets.
            rc, out = run_cmd("OMP_NUM_THREADS={} OMP_PLACES=cores OMP_PROC_BIND=spread {} {} {}".format(
                t, exe, cfg.bw_bytes, cfg.bw_reps), echo = False)
            m = re.search(r"GBps=([\d.]+)", out)
            res["c"][str(t)] = float(m.group(1)) if m else None
    else:
        res["compile_error"] = out[-500:]
    # NumPy cross-check (np.copyto releases the GIL, so two Python threads run in parallel).
    from concurrent.futures import ThreadPoolExecutor
    n = cfg.bw_bytes // 8
    a = np.ones(n)
    b = np.empty_like(a)
    np_res = {}
    for t in (1, 2):
        best = 1e30
        bounds = [(i * n // t, (i + 1) * n // t) for i in range(t)]
        with ThreadPoolExecutor(t) as ex:
            for _ in range(max(3, cfg.bw_reps // 2)):
                t0 = time.perf_counter()
                list(ex.map(lambda se: np.copyto(b[se[0]:se[1]], a[se[0]:se[1]]), bounds))
                best = min(best, time.perf_counter() - t0)
        np_res[str(t)] = 2 * n * 8 / best / 1e9
    del a, b
    res["numpy"] = np_res
    # The bound uses the best copy bandwidth measured with that many threads.
    bw = {t: max(v for v in (res["c"].get(t), np_res.get(t)) if v) for t in ("1", "2")}
    res["used_GBps"] = bw
    return res


def bytes_per_token(tensors, hp, n_kv_avg, kv_bytes_per_elem = 2):
    names = {t["name"] for t in tensors}
    tied = "output.weight" not in names
    parts = collections.Counter()
    mat_params = 0
    for t in tensors:
        n, nb = t["name"], t["n_bytes"]
        if n == "token_embd.weight":
            rows = t["shape"][1] if len(t["shape"]) > 1 else 1
            parts["token_embd: 1 row lookup"] = parts["token_embd: 1 row lookup"] + (nb / rows)
            if tied:
                parts["token_embd as tied LM head (full read)"] = parts["token_embd as tied LM head (full read)"] + nb
                mat_params = mat_params + t["n_elements"]
        elif n == "position_embd.weight":
            parts["position_embd: 1 row"] = parts["position_embd: 1 row"] + (nb / (t["shape"][1] if len(t["shape"]) > 1 else 1))
        elif n == "output.weight":
            parts["output (LM head)"] = parts["output (LM head)"] + nb
            mat_params = mat_params + t["n_elements"]
        elif len(t["shape"]) >= 2:
            key = "attention weights" if "attn" in n else ("FFN weights" if "ffn" in n else "other matrices")
            parts[key] = parts[key] + nb
            mat_params = mat_params + t["n_elements"]
        else:
            parts["norms and biases (1-D)"] = parts["norms and biases (1-D)"] + nb
    kv = 2 * hp["n_layer"] * n_kv_avg * hp["n_kv_head"] * hp["d_head"] * kv_bytes_per_elem
    parts["KV cache read (avg {} positions)".format(n_kv_avg)] = parts["KV cache read (avg {} positions)".format(n_kv_avg)] + kv
    return float(sum(parts.values())), dict(parts), int(mat_params), tied


def _peak_flops():
    """Analytical peak FP32 FLOP/s per core from lscpu (assumes 2 FMA units per core)."""
    info = {}
    try:
        out = os.popen("lscpu").read()
        flags = re.search(r"Flags:\s*(.*)", out)
        flags = flags.group(1).split() if flags else []
        mhz = None
        for key in ["CPU max MHz", "CPU MHz"]:
            m = re.search(r"{}:\s*([\d.]+)".format(key), out)
            if m:
                mhz = float(m.group(1))
                break
        if mhz is None:
            m = re.search(r"@\s*([\d.]+)GHz", out)
            mhz = float(m.group(1)) * 1000 if m else None
        if mhz is None:
            m = re.search(r"cpu MHz\s*:\s*([\d.]+)", open("/proc/cpuinfo").read())
            mhz = float(m.group(1)) if m else 2000
        lanes = 16 if "avx512f" in flags else (8 if "avx2" in flags else 4)
        fma = 2 if ("fma" in flags or "avx512f" in flags) else 1
        per_cycle = lanes * 2 * 2 if fma == 2 else lanes * 2
        info = {"mhz": mhz, "simd_fp32_lanes": lanes, "flops_per_cycle_per_core": per_cycle,
                "peak_gflops_per_core": mhz * 1e6 * per_cycle / 1e9,
                "assumption": "2 FMA units per core, all cores at the listed clock"}
        for k in ["L1d", "L2", "L3"]:
            m = re.search(r"{} cache:\s*(.*)".format(k), out)
            info[k] = m.group(1).strip() if m else None
        m = re.search(r"Model name:\s*(.*)", out)
        info["model"] = m.group(1).strip() if m else None
    except Exception as e:
        info["error"] = repr(e)
    return info


def _predict(g, path, bw, n_kv_avg, pp):
    _, tensors, meta = gguf_info(g, path)
    hp = _arch(meta)
    bpt, parts, mat_params, tied = bytes_per_token(tensors, hp, n_kv_avg)
    attn_dec = 4 * hp["n_layer"] * n_kv_avg * hp["n_head"] * hp["d_head"]
    flops_dec = 2 * mat_params + attn_dec
    flops_pre = pp * 2 * mat_params + 4 * hp["n_layer"] * hp["n_head"] * hp["d_head"] * pp * (pp + 1) / 2
    weight_bytes = bpt - parts.get("KV cache read (avg {} positions)".format(n_kv_avg), 0)
    kv_write = 2 * hp["n_layer"] * pp * hp["n_kv_head"] * hp["d_head"] * 2
    params_total = sum(t["n_elements"] for t in tensors)
    return {"file": str(path), "file_mb": pathlib.Path(path).stat().st_size / 1e6,
            "params_total": params_total, "matmul_params_per_token": mat_params,
            "bpw_actual": 8 * pathlib.Path(path).stat().st_size / params_total,
            "type_hist": type_hist(tensors), "hparams": hp, "tied_embeddings": tied,
            "bytes_per_token": bpt, "bytes_breakdown": parts,
            "pred_tg_tps": {t: (bw[t] * 1e9 / bpt if bw.get(t) else None) for t in bw},
            "flops_per_token_decode": flops_dec, "ai_decode": flops_dec / bpt,
            "flops_prefill": flops_pre, "bytes_prefill": weight_bytes + kv_write,
            "ai_prefill": flops_pre / (weight_bytes + kv_write), "prefill_tokens": pp}


def t7_1(g, cfg):
    W = g["WORK"]
    S = Store(W, "T7.1")
    progress("T7.1 measuring memory bandwidth (1 GiB arrays)")
    bwres = measure_bandwidth(g, cfg)
    bw = bwres["used_GBps"]
    n_kv_avg = cfg.tg // 2
    preds = {}
    for t in ["F16", "Q8_0", "Q4_K_M", "Q2_K"]:
        if t != "F16":
            quantize(g, qwen_f16(g), qwen_file(g, t), t)
        preds["qwen_" + t] = _predict(g, qwen_file(g, t), bw, n_kv_avg, 512)
    gf = _gpt2_files(g)
    for t in ["F16", "Q8_0", "Q4_0"]:
        preds["gpt2_" + t] = _predict(g, gf[t], bw, n_kv_avg, 512)
    S.update(bandwidth = bwres, predictions = preds, n_kv_avg = n_kv_avg, cpu = _peak_flops())


# T7.2
def _json_array(text):
    i, j = text.find("["), text.rfind("]")
    if i < 0 or j < 0:
        return []
    try:
        return json.loads(text[i:j + 1])
    except Exception:
        return []


def llama_bench(g, model, args, tag):
    d = _logdir(g, "bench")
    err = d / "{}.stderr.txt".format(tag)
    cmd = "{} -m {} {} -o json 2> {}".format(_bin(g, "llama-bench"), model, args, err)
    rc, out = run_cmd(cmd, log = d / "{}.json".format(tag), echo = True)
    rows = []
    for e in _json_array(out):
        npr, ng = int(e.get("n_prompt", 0)), int(e.get("n_gen", 0))
        test = "pp{}".format(npr) if ng == 0 else "tg{}".format(ng)
        if e.get("n_depth"):
            test = test + (" @ d{}".format(e["n_depth"]))
        rows.append({"test": test, "threads": int(e.get("n_threads", 0)), "tps": float(e["avg_ts"]),
                     "std": float(e.get("stddev_ts", 0)), "model_size": e.get("model_size"),
                     "n_params": e.get("model_n_params"), "type_k": e.get("type_k"),
                     "type_v": e.get("type_v"), "flash_attn": e.get("flash_attn")})
    if not rows:
        raise RuntimeError("llama-bench produced no results for {}: {}".format(tag, out[-500:]))
    return rows


def t7_2(g, cfg):
    W = g["WORK"]
    S = Store(W, "T7.2")
    gf = _gpt2_files(g)
    models = [("qwen", t, qwen_file(g, t)) for t in ["F16", "Q8_0", "Q4_K_M", "Q2_K"]]
    models = models + ([("gpt2", t, gf[t]) for t in ["F16", "Q8_0", "Q4_0"]])
    for fam, t, path in models:
        for th in (1, 2):
            key = "{}_{}_t{}".format(fam, t, th)
            if key in S:
                continue
            progress("T7.2 llama-bench {} {} threads={} (-p {} -n {} -r {})".format(
                fam, t, th, cfg.pp, cfg.tg, cfg.bench_r))
            S[key] = {"family": fam, "type": t, "threads": th,
                      "rows": llama_bench(g, path, "-p {} -n {} -r {} -t {}".format(
                          cfg.pp, cfg.tg, cfg.bench_r, th), key)}


# T8
def perplexity(g, cfg, model, tag, extra = ""):
    log = _logdir(g, "perplexity") / "{}.txt".format(tag)
    progress("llama-perplexity {} ({} chunks of 512, {} threads)".format(tag, cfg.ppl_chunks, NPROC))
    t0 = time.perf_counter()
    rc, out = run_cmd("{} -m {} -f {} -c 512 --chunks {} -t {} {}".format(
        _bin(g, "llama-perplexity"), model, g["WIKI_RAW"], cfg.ppl_chunks, NPROC, extra),
        log = log, echo = True)
    m = re.search(r"Final estimate: PPL = ([\d.]+)(?:\s*\+/-\s*([\d.]+))?", out)
    if not m:
        raise RuntimeError("no perplexity for {}: {}".format(tag, out[-600:]))
    return {"ppl": float(m.group(1)), "pm": float(m.group(2)) if m.group(2) else None,
            "seconds": time.perf_counter() - t0, "extra_flags": extra, "chunks": cfg.ppl_chunks}


def t8_1(g, cfg):
    W = g["WORK"]
    S = Store(W, "T8.1")
    for t in ["F16"] + QWEN_TYPES:
        if t != "F16":
            quantize(g, qwen_f16(g), qwen_file(g, t), t)
        key = "ppl_" + t
        if key not in S:
            S[key] = perplexity(g, cfg, qwen_file(g, t), "qwen_" + t)
        _, tensors, _ = gguf_info(g, qwen_file(g, t))
        S["size_" + t] = {"mb": qwen_file(g, t).stat().st_size / 1e6,
                          "bpw": 8 * qwen_file(g, t).stat().st_size / sum(x["n_elements"] for x in tensors),
                          "type_hist": type_hist(tensors)}
    # Decode speed for the formats not measured in T7.2 (same tg settings, 2 threads).
    for t in ["Q6_K", "Q3_K_M"]:
        key = "tg_" + t
        if key not in S:
            progress("T8.1 decode speed {} (2 threads)".format(t))
            S[key] = llama_bench(g, qwen_file(g, t), "-p 0 -n {} -r {} -t 2".format(cfg.tg, cfg.bench_r),
                                 "qwen_{}_tg_t2".format(t))


def ensure_imatrix(g, cfg):
    """The importance matrix lives in SCRATCH, which a new session starts without. Restore it
    from the copy kept in WORK, or compute it again with the same command."""
    import shutil
    imat = pathlib.Path(g["QWEN"]) / "qwen2.5-1.5b-imatrix.gguf"
    keep = g["WORK"] / "models" / imat.name
    info = None
    if not imat.exists() and keep.exists():
        shutil.copy2(keep, imat)
    if not imat.exists():
        progress("llama-imatrix on F16 ({} chunks of 512, calibration = WikiText-2 train)".format(
            cfg.imat_chunks))
        t0 = time.perf_counter()
        part = imat.with_name(imat.name + ".part.gguf")
        rc, out = run_cmd("{} -m {} -f {} -o {} -c 512 --chunks {} -t {}".format(
            _bin(g, "llama-imatrix"), qwen_f16(g), g["CALIB"], part, cfg.imat_chunks, NPROC),
            log = _logdir(g, "imatrix") / "qwen_imatrix.txt", echo = True)
        if rc != 0 or not part.exists():
            raise RuntimeError("llama-imatrix failed: " + out[-600:])
        os.replace(part, imat)
        info = {"seconds": time.perf_counter() - t0, "chunks": cfg.imat_chunks,
                "calibration": str(g["CALIB"]), "file": str(imat)}
    if not keep.exists():
        shutil.copy2(imat, keep)
    return imat, info


def t8_2(g, cfg):
    W = g["WORK"]
    S = Store(W, "T8.2")
    imat, info = ensure_imatrix(g, cfg)
    if info:
        S["imatrix"] = info
    for t in ["Q3_K_M", "Q2_K"]:
        quantize(g, qwen_f16(g), qwen_file(g, t, imat = True), t, imatrix = imat)
        key = "ppl_{}_imat".format(t)
        if key not in S:
            S[key] = perplexity(g, cfg, qwen_file(g, t, imat = True), "qwen_{}_imat".format(t))
        S["size_{}_imat".format(t)] = qwen_file(g, t, imat = True).stat().st_size / 1e6
    base = Store(W, "T8.1")
    S["without_imatrix"] = {t: base.get("ppl_" + t) for t in ["Q3_K_M", "Q2_K", "F16"]}


# T9
def _download_05b(g):
    from huggingface_hub import hf_hub_download, list_repo_files
    repo = "Qwen/Qwen2.5-0.5B-Instruct-GGUF"
    name = "qwen2.5-0.5b-instruct-fp16.gguf"
    try:
        files = list_repo_files(repo)
        cands = [f for f in files if "fp16" in f.lower() and f.endswith(".gguf")]
        name = cands[0] if cands else name
    except Exception:
        pass
    return pathlib.Path(hf_hub_download(repo, name, local_dir = str(g["QWEN"]))), "{}/{}".format(repo, name)


def kv_elem_bytes(t):
    return {"f16": 2, "q8_0": 34 / 32, "q4_0": 18 / 32}[t]


def memory_estimate(g, path, n_ctx, kv_type, n_ubatch = 512, runtime_mb = 60):
    _, tensors, meta = gguf_info(g, path)
    hp = _arch(meta)
    vocab = next((t["shape"][1] for t in tensors if t["name"] == "token_embd.weight"), 0)
    w = sum(t["n_bytes"] for t in tensors)
    kv = 2 * hp["n_layer"] * n_ctx * hp["n_kv_head"] * hp["d_head"] * kv_elem_bytes(kv_type)
    # Compute buffer estimate for one ubatch: attention scores, FFN activations, residual
    # stream copies and the fp32 logits of every token in the ubatch. An estimate.
    comp = 4 * n_ubatch * (hp["n_head"] * min(n_ctx, n_ubatch) + 3 * hp["n_ff"] + 6 * hp["n_embd"]
                           + vocab)
    total = w + kv + comp + runtime_mb * 1e6
    return {"weights_mb": w / 1e6, "kv_mb": kv / 1e6, "compute_buffer_mb": comp / 1e6,
            "runtime_mb": runtime_mb, "total_mb": total / 1e6, "hparams": hp,
            "kv_formula": "2 x {n_layer} layers x {n_ctx} ctx x {n_kv} kv heads x {d} dims x {b} B".format(
                n_layer = hp["n_layer"], n_ctx = n_ctx, n_kv = hp["n_kv_head"], d = hp["d_head"],
                b = kv_elem_bytes(kv_type))}


T9_CONFIGS = {"default": "", "lean": "-b 64 -ub 64 -mmp 0"}


def _lean_options(g):
    """Lean runtime flags this llama-bench accepts, most complete first."""
    rc, help_text = run_cmd("{} --help".format(_bin(g, "llama-bench")), echo = False)

    def has(*names):
        return any(re.search(r"(^|[\s,]){}([\s,<=]|$)".format(re.escape(n)), help_text, re.M) for n in names)
    batch = "-b 64" if has("-b", "--batch-size") else ""
    ubatch = "-ub 64" if has("-ub", "--ubatch-size") else ""
    mmap = "-mmp 0" if has("-mmp", "--mmap") else ""
    options = [" ".join(x for x in (batch, ubatch, mmap) if x), " ".join(x for x in (ubatch, mmap) if x),
               " ".join(x for x in (batch, ubatch) if x), ubatch]
    seen = []
    for o in options:
        if o and o not in seen:
            seen.append(o)
    return seen, help_text


def _bench_rss(g, cfg, model, kv, fa_bench, config = "default", runtime_flags = None):
    kvflags = "" if kv == "f16" else "-ctk {0} -ctv {0} -fa {1}".format(kv, fa_bench)
    flags = T9_CONFIGS[config] if runtime_flags is None else runtime_flags
    args = " ".join(x for x in ["-p 0 -n {} -d {} -r {} -t 2".format(cfg.t9_n, cfg.t9_depth, cfg.t9_r),
                                kvflags, flags] if x)
    cmd = "{} -c {} {} -m {} {}".format(sys.executable, shlex.quote(g["RSS_WRAPPER"]),
                                        _bin(g, "llama-bench"), model, args)
    rc, out = run_cmd(cmd, log = _logdir(g, "T9") / "{}_{}_{}.txt".format(pathlib.Path(model).stem, kv,
                                                                          config), echo = True)
    m = re.search(r"Maximum resident set size \(kbytes\): (\d+)", out)
    rss_mb = int(m.group(1)) * 1024 / 1e6 if m else None
    tps, std = None, None
    for line in out.splitlines():
        if line.startswith("|") and "tg{}".format(cfg.t9_n) in line:
            cell = [c.strip() for c in line.strip("|").split("|")][-1]
            m2 = re.match(r"([\d.]+)\s*±\s*([\d.]+)", cell)
            if m2:
                tps, std = float(m2.group(1)), float(m2.group(2))
    res = {"args": args, "peak_rss_mb": rss_mb, "tg_tps": tps, "tg_std": std, "rc": rc}
    if tps is None:
        lines = [l for l in out.splitlines() if l.strip() and "sitecustomize" not in l and "wrapt" not in l]
        res["error"] = "\n".join(lines[-12:])[-1200:]
    return res


def _bench_lean(g, cfg, model, kv, fa_bench, options):
    attempts = []
    for flags in options:
        r = _bench_rss(g, cfg, model, kv, fa_bench, "lean", flags)
        r["runtime_flags"] = flags
        if r["tg_tps"] is not None:
            r["failed_attempts"] = attempts
            return r
        progress("T9 lean flags '{}' failed: {}".format(flags, (r.get("error") or "")[-200:].replace("\n", " | ")))
        attempts.append({"flags": flags, "error": r.get("error")})
    return {"tg_tps": None, "peak_rss_mb": None, "failed_attempts": attempts}


def t9(g, cfg):
    W = g["WORK"]
    S = Store(W, "T9")
    styles = _flag_style(g)
    fa_bench, fa_ppl = styles["llama-bench"], styles["llama-perplexity"]
    S["flag_styles"] = styles
    f05, src05 = _download_05b(g)
    q05 = pathlib.Path(g["QWEN"]) / "qwen2.5-0.5b-q8_0.gguf"
    quantize(g, f05, q05, "Q8_0")
    imat, imat_info = ensure_imatrix(g, cfg)
    if imat_info:
        S["imatrix_recomputed"] = dict(imat_info, note = "SCRATCH was empty in this session; the matrix was "
                                       "computed again with the T8.2 command")
    for t in ["Q3_K_M", "Q2_K"]:
        quantize(g, qwen_f16(g), qwen_file(g, t, imat = True), t, imatrix = imat)
    quantize(g, qwen_f16(g), qwen_file(g, "Q4_K_M"), "Q4_K_M")
    t8, t82 = Store(W, "T8.1"), Store(W, "T8.2")
    cands = [
        ("C1", "1.5B Q3_K_M (imatrix)", qwen_file(g, "Q3_K_M", True), "f16", t82.get("ppl_Q3_K_M_imat")),
        ("C2", "1.5B Q3_K_M (imatrix)", qwen_file(g, "Q3_K_M", True), "q8_0", None),
        ("C3", "1.5B Q2_K (imatrix)", qwen_file(g, "Q2_K", True), "f16", t82.get("ppl_Q2_K_imat")),
        ("C4", "1.5B Q2_K (imatrix)", qwen_file(g, "Q2_K", True), "q8_0", None),
        ("C5", "0.5B Q8_0", q05, "f16", None),
        ("C6", "1.5B Q4_K_M", qwen_file(g, "Q4_K_M"), "q8_0", None),
    ]
    S["source_0.5B"] = src05
    S["constraints"] = {"peak_rss_mb_max": 1000, "decode_tps_min": 8, "n_ctx": 2048, "threads": 2,
                        "note": "1 GB taken as 1e9 bytes"}
    # (a) calculate before measuring
    calc = {cid: memory_estimate(g, path, 2048, kv) for cid, _, path, kv, _ in cands}
    calc_lean = {cid: memory_estimate(g, path, 2048, kv, n_ubatch = 64) for cid, _, path, kv, _ in cands}
    S["calculated"] = calc
    S["calculated_lean"] = calc_lean
    S["configs"] = T9_CONFIGS
    lean_options, help_text = _lean_options(g)
    S["lean_options"] = lean_options
    S["llama_bench_help"] = help_text[-4000:]
    for cid, label, path, kv, ppl in cands:
        key = "cand_" + cid
        old_entry = S.get(key) or {}
        have_default = (old_entry.get("measured") or {}).get("tg_tps") is not None
        have_lean = (old_entry.get("measured_lean") or {}).get("tg_tps") is not None
        if old_entry.get("ppl") and have_default and have_lean:
            continue
        if old_entry.get("ppl") and have_default:
            # Resumed run: keep the default measurement and perplexity, redo only the lean run.
            progress("T9 {}: lean runtime settings only (default run and perplexity kept)".format(cid))
            entry = dict(old_entry)
            entry["measured_lean"] = _bench_lean(g, cfg, path, kv, fa_bench, lean_options)
            entry["calc_lean"] = calc_lean[cid]
            S[key] = entry
            continue
        progress("T9 {} {} KV {}: decode @ depth {} + peak RSS".format(cid, label, kv, cfg.t9_depth))
        meas = _bench_rss(g, cfg, path, kv, fa_bench, "default")
        progress("T9 {}: same candidate with lean runtime settings".format(cid))
        meas_lean = _bench_lean(g, cfg, path, kv, fa_bench, lean_options)
        if ppl is None:
            extra = "" if kv == "f16" else "-ctk {0} -ctv {0} -fa {1}".format(kv, fa_ppl)
            ppl = perplexity(g, cfg, path, "t9_{}_{}".format(cid, kv), extra)
        S[key] = {"id": cid, "label": label, "file": str(path),
                  "file_mb": pathlib.Path(path).stat().st_size / 1e6, "kv_type": kv,
                  "calc": calc[cid], "calc_lean": calc_lean[cid], "measured": meas,
                  "measured_lean": meas_lean, "ppl": ppl}
