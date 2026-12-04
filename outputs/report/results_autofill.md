# AI624 Assignment 5: results draft (auto-generated)

Every number below was produced by the pipeline run (mode `full`). Copy tables into `results.md` and write the explanations marked ✍️. Raw data: `results/*.json`; dumps: `ir/`; logs: `logs/`.

## Environment

- **tvm** session: CPU `Intel(R) Xeon(R) CPU @ 2.20GHz`, 4 vCPUs (2 threads/core), RAM 31Gi, L1d 64 KiB (2 instances), L2 512 KiB (2 instances), L3 55 MiB (1 instance), Python 3.13.18. Packages: apache-tvm 0.25.0; apache-tvm-ffi 0.1.12; numpy 2.5.4; torch 2.13.0+cpu; torchvision 0.28.0+cpu; transformers 5.24.1; xgboost 3.4.1
- **litert** session: CPU `Intel(R) Xeon(R) CPU @ 2.20GHz`, 4 vCPUs (2 threads/core), RAM 31Gi, L1d 64 KiB (2 instances), L2 512 KiB (2 instances), L3 55 MiB (1 instance), Python 3.13.18. Packages: ai-edge-litert 2.2.0; ai-edge-quantizer 0.9.0; jax 0.12.1; jaxlib 0.12.1; jaxtyping 0.3.11; litert-converter 0.4.0; litert-lm-builder 0.20.0; litert-torch 0.9.4; numpy 2.5.4; torch 2.13.0+cpu; torchao 0.18.0; torchvision 0.28.0+cpu; transformers 5.25.0
- **llamacpp** session: CPU `Intel(R) Xeon(R) CPU @ 2.20GHz`, 4 vCPUs (2 threads/core), RAM 31Gi, L1d 64 KiB (2 instances), L2 512 KiB (2 instances), L3 55 MiB (1 instance), Python 3.13.18. Packages: numpy 2.5.4; torch 2.13.0+cpu; torchvision 0.28.0+cpu; transformers 5.25.0
- llama.cpp: tag b12223, b12223 (commit 0c6dca2); version: 0.9.0-dev (build 1, commit 0c6dca2)
built with GNU 13.3.0 for Linux x86_64; build: `cmake -B build -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF` (native CPU flags, OpenMP), targets llama-simple llama-bench llama-quantize llama-perplexity llama-imatrix llama-eval-callback.
- LiteRT tutorial checks L2-L5: tutorial cell 40: litert-torch failed to lower exact GELU (jax erf -> vhlo.fma_v1, not serializable to StableHLO plugin 1.19.0). The unmodified cell therefore still reports L4/L5 FAIL in `verification_litert.json`; this is the JAX `vhlo.fma_v1` serialization bug, not a setup error. Repeated on the same tiny model with GELU written out of basic ops (GPT-2's NewGELU form): L2 PASS, L3 PASS, L4 PASS, L5 PASS (`verification_litert_supplement.json`). ResNet-18 and GPT-2 conversions are unaffected.
- Cache sizes (lscpu, llama.cpp session): L1d 64 KiB (2 instances), L2 512 KiB (2 instances), L3 55 MiB (1 instance).
- Changes to the setup: everything ran unattended in one Kaggle CPU notebook (`pa5_run_all.ipynb`). Each session (tvm, litert, llamacpp) runs in its own virtual environment, as `setup_local.sh` does, and each job executes the unmodified course tutorial notebook first (installs, data, export, helpers, verification), then the assignment tasks. Threads: `NUM_THREADS = 2` (OMP/TVM env vars, `torch.set_num_threads(2)`, LiteRT `num_threads=2`, llama.cpp `-t 2`); accuracy-only llama.cpp runs (perplexity, imatrix, quantize) use all vCPUs.

## [T1.1]

Counting choice: **after run_decompositions() (core ATen), as TVM and LiteRT import it**. Operator nodes are graph nodes with `op == "call_function"`.

| Model | Parameters | Op nodes (exported) | Op nodes (after run_decompositions) | Max abs diff exported vs eager | Inputs checked |
|---|---|---|---|---|---|
| resnet18 | 11,689,512 | 69 | 91 | 0.00e+00 | 20 |
| gpt2 | 124,439,808 | 618 | 763 | 0.00e+00 | 5 |

**resnet18: 10 most frequent operators** (after decompositions; exported counts in brackets)

| ATen operator | Count |
|---|---|
| &lt;built-in function getitem&gt; | 21 |
| aten.convolution.default | 20 |
| aten._native_batch_norm_legit_no_training.default | 20 |
| aten.relu.default | 17 |
| aten.add.Tensor | 8 |
| aten.max_pool2d_with_indices.default | 1 |
| aten.mean.dim | 1 |
| aten.view.default | 1 |
| aten.permute.default | 1 |
| aten.addmm.default | 1 |

As exported: aten.conv2d.default (20), aten.batch_norm.default (20), aten.relu_.default (17), aten.add_.Tensor (8), aten.max_pool2d.default (1), aten.adaptive_avg_pool2d.default (1), aten.flatten.using_ints (1), aten.linear.default (1)

**gpt2: 10 most frequent operators** (after decompositions; exported counts in brackets)

| ATen operator | Count |
|---|---|
| aten.view.default | 220 |
| aten.add.Tensor | 64 |
| &lt;built-in function getitem&gt; | 61 |
| aten.permute.default | 61 |
| aten.mul.Tensor | 60 |
| aten.expand.default | 50 |
| aten.clone.default | 49 |
| aten.addmm.default | 48 |
| aten.native_layer_norm.default | 25 |
| aten.bmm.default | 24 |

As exported: aten.view.default (134), aten.add.Tensor (64), aten.transpose.int (60), aten.mul.Tensor (60), aten.addmm.default (48), aten.dropout.default (37), <built-in function getitem> (36), aten.layer_norm.default (25), aten.matmul.default (24), aten._assert_tensor_metadata.default (15)

**ATen operators in one GPT-2 attention block** (`m.transformer.h.0.attn`, from `nn_module_stack`):

| Operator | Count (decomposed) |
|---|---|
| aten.view.default | 14 |
| aten.permute.default | 5 |
| aten.expand.default | 4 |
| &lt;built-in function getitem&gt; | 3 |
| aten.clone.default | 3 |
| aten.addmm.default | 2 |
| aten.bmm.default | 2 |
| aten.split_with_sizes.default | 1 |
| aten.mul.Tensor | 1 |
| aten.add.Tensor | 1 |
| aten._softmax.default | 1 |
| aten._assert_tensor_metadata.default | 1 |

As exported: aten.view.default (7), aten.transpose.int (5), <built-in function getitem> (3), aten.addmm.default (2), aten.matmul.default (2), aten.dropout.default (2), aten.split.Tensor (1), aten.mul.Tensor (1), aten.add.Tensor (1), aten.softmax.int (1), aten._assert_tensor_metadata.default (1), aten.to.dtype (1), aten.reshape.default (1)

Changes needed to export GPT-2: wrapped in GPT2Logits: input_ids -> logits only (single graph output); use_cache=False: no past_key_values outputs; attn_implementation='eager': attention exported as matmul/scale/mask/softmax/matmul instead of one scaled_dot_product_attention call; fixed shape (1, 128) int64 input_ids; no dynamic shapes.

## [T1.2]

> ✍️ Add the two Model Explorer screenshots (files in `ai624_a5/model_explorer/tvm/`; install the PyTorch version in `TORCH_VERSION.txt` there) and label residual adds, BatchNorm / LayerNorm and the softmax.

**resnet18** FLOPs by operator (PyTorch FlopCounterMode, total 3.63 GFLOP): aten.convolution 100.0%, aten.addmm 0.0%
**gpt2** FLOPs by operator (PyTorch FlopCounterMode, total 32.23 GFLOP): aten.addmm 67.5%, aten.mm 30.7%, aten.bmm 1.9%

Prediction (draft): convolutions dominate ResNet-18 and the linear layers (addmm/mm) dominate GPT-2, because they hold almost all FLOPs above; element-wise ops and normalization are memory-bound but small. Revisited in T2.4 and T3.2.

## [T2.1]

| Model | ATen ops (exported) | ATen ops (decomposed) | Relax ops in main | Parameters as inputs |
|---|---|---|---|---|
| resnet18 | 69 | 91 | 72 | 62 |
| gpt2 | 618 | 763 | 690 | 149 |

resnet18 Relax operators: R.nn.conv2d (20), R.nn.batch_norm (20), R.nn.relu (17), R.add (9), R.nn.max_pool2d (1), R.zeros_like (1), R.mean (1), R.reshape (1), R.permute_dims (1), R.matmul (1)

gpt2 Relax operators: R.reshape (224), R.add (112), R.matmul (73), R.permute_dims (61), R.multiply (60), R.broadcast_to (50), R.nn.layer_norm (25), R.split (12), R.nn.softmax (12), R.power (12), R.tanh (12), R.expand_dims (10)

**resnet18 block (excerpt; full text in `ir/T2.1_resnet18_block_excerpt.py`)**
```python
        lv5: R.Tensor((1, 64, 56, 56), dtype="float32") = R.zeros_like(lv4, dtype="void")
        lv6: R.Tuple(R.Tensor((1, 64, 56, 56), dtype="float32"), R.Tensor((1, 64, 56, 56), dtype="float32")) = lv4, lv5
        lv7: R.Tensor((1, 64, 56, 56), dtype="float32") = lv6[0]
        lv8: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.conv2d(lv7, p_layer1_0_conv1_weight, strides=[1, 1], padding=[1, 1, 1, 1], dilation=[1, 1], groups=1, data_layout="NCHW", kernel_layout="OIHW", out_layout="NCHW", out_dtype="float32")
        lv9: R.Tuple(R.Tensor((1, 64, 56, 56), dtype="float32"), R.Tensor((64,), dtype="float32"), R.Tensor((64,), dtype="float32")) = R.nn.batch_norm(lv8, p_layer1_0_bn1_weight, p_layer1_0_bn1_bias, metadata["relax.expr.Constant"][2], metadata["relax.expr.Constant"][3], axis=1, epsilon=1.0000000000000001e-05, center=True, scale=True, momentum=0.10000000000000001, training=False)
        lv10: R.Tensor((1, 64, 56, 56), dtype="float32") = lv9[0]
        lv11: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.relu(lv10)
        lv12: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.conv2d(lv11, p_layer1_0_conv2_weight, strides=[1, 1], padding=[1, 1, 1, 1], dilation=[1, 1], groups=1, data_layout="NCHW", kernel_layout="OIHW", out_layout="NCHW", out_dtype="float32")
        lv13: R.Tuple(R.Tensor((1, 64, 56, 56), dtype="float32"), R.Tensor((64,), dtype="float32"), R.Tensor((64,), dtype="float32")) = R.nn.batch_norm(lv12, p_layer1_0_bn2_weight, p_layer1_0_bn2_bias, metadata["relax.expr.Constant"][4], metadata["relax.expr.Constant"][5], axis=1, epsilon=1.0000000000000001e-05, center=True, scale=True, momentum=0.10000000000000001, training=False)
        lv14: R.Tensor((1, 64, 56, 56), dtype="float32") = lv13[0]
        lv15: R.Tensor((1, 64, 56, 56), dtype="float32") = R.add(lv14, lv7)
        lv16: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.relu(lv15)
```

**gpt2 block (excerpt; full text in `ir/T2.1_gpt2_block_excerpt.py`)**
```python
        lv49: R.Tensor((1, 128, 768), dtype="float32") = R.nn.layer_norm(lv12, p_m_transformer_h_0_ln_1_weight, p_m_transformer_h_0_ln_1_bias, axes=[-1], epsilon=1.0000000000000001e-05, center=True, scale=True)
        lv50: R.Tensor((128, 768), dtype="float32") = R.reshape(lv49, R.shape([128, 768]))
        lv51: R.Tensor((128, 2304), dtype="float32") = R.matmul(lv50, p_m_transformer_h_0_attn_c_attn_weight, out_dtype="float32")
        lv52: R.Tensor((128, 2304), dtype="float32") = R.add(p_m_transformer_h_0_attn_c_attn_bias, lv51)
        lv53: R.Tensor((1, 128, 2304), dtype="float32") = R.reshape(lv52, R.shape([1, 128, 2304]))
        lv54: R.Tuple(R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")) = R.split(lv53, indices_or_sections=[768, 1536], axis=2)
        lv55: R.Tensor((1, 128, 768), dtype="float32") = lv54[0]
        lv56: R.Tensor((1, 128, 768), dtype="float32") = lv54[1]
        lv57: R.Tensor((1, 128, 768), dtype="float32") = lv54[2]
        lv58: R.Tensor((1, 128, 12, 64), dtype="float32") = R.reshape(lv56, R.shape([1, 128, 12, 64]))
        lv59: R.Tensor((1, 12, 128, 64), dtype="float32") = R.permute_dims(lv58, axes=[0, 2, 1, 3])
        lv60: R.Tensor((1, 128, 12, 64), dtype="float32") = R.reshape(lv57, R.shape([1, 128, 12, 64]))
        lv61: R.Tensor((1, 12, 128, 64), dtype="float32") = R.permute_dims(lv60, axes=[0, 2, 1, 3])
        lv62: R.Tensor((1, 128, 12, 64), dtype="float32") = R.reshape(lv55, R.shape([1, 128, 12, 64]))
        lv63: R.Tensor((1, 12, 128, 64), dtype="float32") = R.permute_dims(lv62, axes=[0, 2, 1, 3])
        lv64: R.Tensor((1, 12, 64, 128), dtype="float32") = R.permute_dims(lv59, axes=[0, 1, 3, 2])
        lv65: R.Tensor((1, 12, 128, 64), dtype="float32") = R.broadcast_to(lv63, R.shape([1, 12, 128, 64]))
        lv66: R.Tensor((12, 128, 64), dtype="float32") = R.reshape(lv65, R.shape([12, 128, 64]))
        lv67: R.Tensor((1, 12, 64, 128), dtype="float32") = R.broadcast_to(lv64, R.shape([1, 12, 64, 128]))
        lv68: R.Tensor((12, 64, 128), dtype="float32") = R.reshape(lv67, R.shape([12, 64, 128]))
        lv69: R.Tensor((12, 128, 128), dtype="float32") = R.matmul(lv66, lv68, out_dtype="float32")
        lv70: R.Tensor((1, 12, 128, 128), dtype="float32") = R.reshape(lv69, R.shape([1, 12, 128, 128]))
        lv71: R.Tensor((1, 12, 128, 128), dtype="float32") = R.multiply(lv70, R.const(0.125, "float32"))
        lv72: R.Tensor((1, 12, 128, 128), dtype="float32") = R.add(lv71, lv48)
        lv73: R.Tensor((1, 12, 128, 128), dtype="float32") = R.nn.softmax(lv72, axis=-1)
        lv74: R.Tensor((1, 12, 128, 128), dtype="float32") = R.broadcast_to(lv73, R.shape([1, 12, 128, 128]))
        lv75: R.Tensor((12, 128, 128), dtype="float32") = R.reshape(lv74, R.shape([12, 128, 128]))
        lv76: R.Tensor((1, 12, 128, 64), dtype="float32") = R.broadcast_to(lv61, R.shape([1, 12, 128, 64]))
        lv77: R.Tensor((12, 128, 64), dtype="float32") = R.reshape(lv76, R.shape([12, 128, 64]))
        lv78: R.Tensor((12, 128, 64), dtype="float32") = R.matmul(lv75, lv77, out_dtype="float32")
        lv79: R.Tensor((1, 12, 128, 64), dtype="float32") = R.reshape(lv78, R.shape([1, 12, 128, 64]))
        lv80: R.Tensor((1, 128, 12, 64), dtype="float32") = R.permute_dims(lv79, axes=[0, 2, 1, 3])
        lv81: R.Tensor((1, 128, 768), dtype="float32") = R.reshape(lv80, R.shape([1, 128, 768]))
        lv82: R.Tensor((128, 768), dtype="float32") = R.reshape(lv81, R.shape([128, 768]))
        lv83: R.Tensor((128, 768), dtype="float32") = R.matmul(lv82, p_m_transformer_h_0_attn_c_proj_weight, out_dtype="float32")
        lv84: R.Tensor((128, 768), dtype="float32") = R.add(p_m_transformer_h_0_attn_c_proj_bias, lv83)
        lv85: R.Tensor((1, 128, 768), dtype="float32") = R.reshape(lv84, R.shape([1, 128, 768]))
        lv86: R.Tensor((1, 128, 768), dtype="float32") = R.add(lv85, lv12)
        lv87: R.Tensor((1, 128, 768), dtype="float32") = R.nn.layer_norm(lv86, p_m_transformer_h_0_ln_2_weight, p_m_transformer_h_0_ln_2_bias, axes=[-1], epsilon=1.0000000000000001e-05, center=True, scale=True)
        lv88: R.Tensor((128, 768), dtype="float32") = R.reshape(lv87, R.shape([128, 768]))
```

Every Relax value carries a static struct info, e.g. `R.Tensor((1, 128), dtype="int64")`, `R.Tensor((50257, 768), dtype="float32")`, `R.Tensor((1024, 768), dtype="float32")`: full shape and dtype, known at compile time.

> ✍️ Explain differences: the importer runs `run_decompositions()`; one ATen op can become several Relax ops (e.g. linear -> permute_dims + matmul + add) and some (dropout, _assert_tensor_metadata, getitem) disappear.

## [T2.2]


**resnet18**

| Stage | High-level Relax ops in main | R.call_tir sites | Fused fn calls | PrimFuncs |
|---|---|---|---|---|
| import | 72 | 0 | 0 | 0 |
| LegalizeOps | 1 | 72 | 0 | 32 |
| AnnotateTIROpPattern | 1 | 72 | 0 | 32 |
| FuseOps | 1 | 25 | 0 | 32 |
| FuseTIR | 0 | 42 | 0 | 28 |
| DeadCodeElimination | 0 | 42 | 0 | 28 |

Operator patterns (AnnotateTIROpPattern): 14 OutEWiseFusable, 7 Injective, 11 ElemWise

**gpt2**

| Stage | High-level Relax ops in main | R.call_tir sites | Fused fn calls | PrimFuncs |
|---|---|---|---|---|
| import | 694 | 0 | 0 | 0 |
| LegalizeOps | 3 | 689 | 0 | 82 |
| AnnotateTIROpPattern | 3 | 689 | 0 | 82 |
| FuseOps | 1 | 96 | 0 | 82 |
| FuseTIR | 1 | 274 | 0 | 39 |
| DeadCodeElimination | 1 | 274 | 0 | 39 |

Operator patterns (AnnotateTIROpPattern): 23 Injective, 35 ElemWise, 6 Opaque, 9 Broadcast, 9 OutEWiseFusable

**Three fused GPT-2 PrimFuncs and the operators they contain**

| Fused PrimFunc | Original operators (pattern) |
|---|---|
| fused_matmul_add2 | matmul (OutEWiseFusable), add2 (ElemWise) |
| fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13 | reshape12 (Injective), multiply1 (ElemWise), power (ElemWise), multiply2 (ElemWise), add6 (ElemWise), multiply3 (ElemWise), tir_tanh (ElemWise), add7 (ElemWise), multiply4 (ElemWise), reshape13 (Injective) |
| fused_softmax_broadcast_to4 | softmax (OutEWiseFusable), broadcast_to4 (ElemWise) |

**Unfused kernels after FuseTIR (GPT-2)**

| Kernel | Calls | Pattern |
|---|---|---|
| layer_norm | 25 | OutEWiseFusable |
| reshape3 | 24 | Injective |
| matmul1 | 12 | OutEWiseFusable |
| reshape9 | 12 | Injective |
| matmul2 | 12 | OutEWiseFusable |
| take | 1 | Opaque |
| take1 | 1 | Opaque |
| cast2 | 1 | ElemWise |
| broadcast_to | 1 | ElemWise |
| index_tensor1 | 1 | Opaque |
| index_tensor | 1 | Opaque |
| index_tensor2 | 1 | Opaque |
| index_tensor3 | 1 | Opaque |
| transpose3 | 1 | Injective |
| matmul6 | 1 | OutEWiseFusable |
| reshape15 | 1 | Injective |

> ✍️ Explain: ElemWise/Broadcast/Injective ops fuse into a neighbour, OutEWiseFusable ops (matmul) absorb following element-wise ops, while CommReduce (softmax, layer_norm parts) and Opaque ops end a group; injective ops on weights (permute_dims) stay alone.

## [T2.3]

Target: `{"kind":"llvm","tag":"","keys":["cpu"],"num-cores":2,"mcpu":"broadwell"}`
| Model | Kernel | Build | Kernel ms/call-run | T.parallel | T.vectorized | ymm refs | zmm refs | vfmadd | ParallelLaunch |
|---|---|---|---|---|---|---|---|---|---|
| resnet18 | fused_conv2d1_subtract1_divide1_expand_dims_m | unscheduled | 334 | 0 | 0 | 206 | 0 | 18 | 0 |
| resnet18 | fused_conv2d1_subtract1_divide1_expand_dims_m | dlight | 303 | 1 | 6 | 122 | 0 | 18 | 2 |
| resnet18 | fused_conv2d1_subtract1_divide1_expand_dims_m | tuned | 11.1 | 2 | 4 | 1050 | 0 | 120 | 3 |
| gpt2 | fused_matmul4_add5 | unscheduled | 1.28e+04 | 0 | 0 | 32 | 0 | 9 | 0 |
| gpt2 | fused_matmul4_add5 | dlight | 4.76e+03 | 1 | 0 | 0 | 0 | 32 | 2 |
| gpt2 | fused_matmul4_add5 | tuned | 100 | 1 | 3 | 194 | 0 | 16 | 2 |

resnet18 tuned kernel, top vector instructions: vmovups (250), vinsertps (168), vmovaps (80), vfmadd213ps (66), vsubps (64), vdivps (64), vcmpltps (64), vandps (64), vfmadd231ps (49), vxorps (42)

```asm
	vmovaps	.LCPI27_0(%rip), %ymm0
	vmovups	%ymm1, 192(%rsi,%rax,4)
	vmovups	%ymm1, 160(%rsi,%rax,4)
	vmovups	%ymm1, 128(%rsi,%rax,4)
	vmovups	%ymm1, 96(%rsi,%rax,4)
	vmovups	%ymm1, 64(%rsi,%rax,4)
	vmovups	%ymm1, 32(%rsi,%rax,4)
	vmovups	%ymm1, (%rsi,%rax,4)
	vmaskmovps	-228(%rax), %ymm0, %ymm2
	vmovups	-196(%rax), %ymm3
	vmovups	%ymm2, (%r13,%rcx,4)
	vmovups	%ymm3, 32(%r13,%rcx,4)
```

resnet18 unscheduled TensorIR (auto-annotated; full: `ir/T2.3_resnet18_unscheduled_*_tir_annotated.py`)
```python
# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis

@T.prim_func(private=True, s_tir=True)
def main(lv4: T.Buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)), "float32"), p_layer1_0_conv1_weight: T.Buffer((T.int64(64), T.int64(64), T.int64(3), T.int64(3)), "float32"), param_0: T.Buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)), "float32"), param_1: T.Buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)), "float32"), p_layer1_0_bn1_weight: T.Buffer((T.int64(64),), "float32"), p_layer1_0_bn1_bias: T.Buffer((T.int64(64),), "float32"), compute_intermediate: T.Buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)), "float32")):    # <-- kernel (PrimFunc): its arguments are the input/output buffers
    T.func_attr({"tirx.noalias": True})
    # with T.sblock("root"):    # <-- block: one unit of computation
    pad_temp = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(58), T.int64(58)))
    conv2d_nchw_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    T_subtract_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    T_divide_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    expand_dims_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)))
    T_multiply_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    expand_dims_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)))
    T_add_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(64), T.int64(58), T.int64(58)):    # <-- serial loop nest
        with T.sblock("pad_temp"):    # <-- block: one unit of computation
            v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])    # <-- axes: 4 spatial (S), 0 reduction (R)
            T.reads(lv4[v_i0, v_i1, v_i2 - T.int64(1), v_i3 - T.int64(1)])    # <-- buffer regions read
            T.writes(pad_temp[v_i0, v_i1, v_i2, v_i3])    # <-- buffer region written
            pad_temp[v_i0, v_i1, v_i2, v_i3] = T.if_then_else(T.int64(1) <= v_i2 and v_i2 < T.int64(57) and T.int64(1) <= v_i3 and v_i3 < T.int64(57), lv4[v_i0, v_i1, v_i2 - T.int64(1), v_i3 - T.int64(1)], T.float32(0.0))
    for nn, ff, yy, xx, rc, ry, rx in T.grid(T.int64(1), T.int64(64), T.int64(56), T.int64(56), T.int64(64), T.int64(3), T.int64(3)):    # <-- serial loop nest
        with T.sblock("conv2d_nchw"):    # <-- block: one unit of computation
            v_nn, v_ff, v_yy, v_xx, v_rc, v_ry, v_rx = T.axis.remap("SSSSRRR", [nn, ff, yy, xx, rc, ry, rx])    # <-- axes: 4 spatial (S), 3 reduction (R)
            T.reads(pad_temp[v_nn, v_rc, v_yy + v_ry, v_xx + v_rx], p_layer1_0_conv1_weight[v_ff, v_rc, v_ry, v_rx])    # <-- buffer regions read
            T.writes(conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx])    # <-- buffer region written
            with T.init():    # <-- reduction init: accumulator set to 0 before the R loops
                conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx] = T.float32(0.0)
            conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx] = conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx] + pad_temp[v_nn, v_rc, v_yy + v_ry, v_xx + v_rx] * p_layer1_0_conv1_weight[v_ff, v_rc, v_ry, v_rx]
    for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(64), T.int64(56), T.int64(56)):    # <-- serial loop nest
        with T.sblock("T_subtract"):    # <-- block: one unit of computation
            v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])    # <-- axes: 4 spatial (S), 0 reduction (R)
            T.reads(conv2d_nchw_intermediate[v_ax0, v_ax1, v_ax2, v_ax3], param_0[v_ax0, v_ax1, T.int64(0), T.int64(0)])    # <-- buffer regions read
            T.writes(T_subtract_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])    # <-- buffer region written
            T_subtract_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = conv2d_nchw_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] - param_0[v_ax0, v_ax1, T.int64(0), T.int64(0)]
    for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(64), T.int64(56), T.int64(56)):    # <-- serial loop nest
        with T.sblock("T_divide"):    # <-- block: one unit of computation
            v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])    # <-- axes: 4 spatial (S), 0 reduction (R)
            T.reads(T_subtract_intermediate[v_ax0, v_ax1, v_ax2, v_ax3], param_1[v_ax0, v_ax1, T.int64(0), T.int64(0)])    # <-- buffer regions read
            T.writes(T_divide_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])    # <-- buffer region written
            T_divide_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_subtract_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] / param_1[v_ax0, v_ax1, T.int64(0), T.int64(0)]
    for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(64), T.int64(1), T.int64(1)):    # <-- serial loo
```

gpt2 tuned kernel, top vector instructions: vmovss (96), vinsertps (72), vmovups (32), vmovaps (26), vaddps (24), vbroadcastss (16), vfmadd231ps (16), vinsertf128 (12), vzeroupper (2)

```asm
	vmovups	(%r15,%r10,4), %ymm7
	vmovups	192(%r15,%r10,4), %ymm6
	vmovups	384(%r15,%r10,4), %ymm5
	vmovups	576(%r15,%r10,4), %ymm4
	vmovups	768(%r15,%r10,4), %ymm3
	vmovups	960(%r15,%r10,4), %ymm2
	vmovups	1152(%r15,%r10,4), %ymm1
	vmovups	1344(%r15,%r10,4), %ymm0
	vmovaps	(%r13,%r11,4), %ymm8
	vfmadd231ps	%ymm9, %ymm8, %ymm7
	vfmadd231ps	%ymm9, %ymm8, %ymm6
	vfmadd231ps	%ymm9, %ymm8, %ymm5
```

gpt2 unscheduled TensorIR (auto-annotated; full: `ir/T2.3_gpt2_unscheduled_*_tir_annotated.py`)
```python
# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis

@T.prim_func(private=True, s_tir=True)
def main(lv88: T.Buffer((T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_mlp_c_fc_weight: T.Buffer((T.int64(768), T.int64(3072)), "float32"), p_m_transformer_h_0_mlp_c_fc_bias: T.Buffer((T.int64(3072),), "float32"), T_add_intermediate: T.Buffer((T.int64(128), T.int64(3072)), "float32")):    # <-- kernel (PrimFunc): its arguments are the input/output buffers
    T.func_attr({"tirx.noalias": True})
    # with T.sblock("root"):    # <-- block: one unit of computation
    matmul_intermediate = T.sblock_alloc_buffer((T.int64(128), T.int64(3072)))
    for i0, i1, k in T.grid(T.int64(128), T.int64(3072), T.int64(768)):    # <-- serial loop nest
        with T.sblock("matmul"):    # <-- block: one unit of computation
            v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])    # <-- axes: 2 spatial (S), 1 reduction (R)
            T.reads(lv88[v_i0, v_k], p_m_transformer_h_0_mlp_c_fc_weight[v_k, v_i1])    # <-- buffer regions read
            T.writes(matmul_intermediate[v_i0, v_i1])    # <-- buffer region written
            with T.init():    # <-- reduction init: accumulator set to 0 before the R loops
                matmul_intermediate[v_i0, v_i1] = T.float32(0.0)
            matmul_intermediate[v_i0, v_i1] = matmul_intermediate[v_i0, v_i1] + lv88[v_i0, v_k] * p_m_transformer_h_0_mlp_c_fc_weight[v_k, v_i1]
    for ax0, ax1 in T.grid(T.int64(128), T.int64(3072)):    # <-- serial loop nest
        with T.sblock("T_add"):    # <-- block: one unit of computation
            v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])    # <-- axes: 2 spatial (S), 0 reduction (R)
            T.reads(p_m_transformer_h_0_mlp_c_fc_bias[v_ax1], matmul_intermediate[v_ax0, v_ax1])    # <-- buffer regions read
            T.writes(T_add_intermediate[v_ax0, v_ax1])    # <-- buffer region written
            T_add_intermediate[v_ax0, v_ax1] = p_m_transformer_h_0_mlp_c_fc_bias[v_ax1] + matmul_intermediate[v_ax0, v_ax1]
```

> ✍️ Explain how the schedule changed the loops (tiling, parallel outer loop, vectorized inner loop) and why latency dropped (multi-core + SIMD + cache-friendly tiles).

## [T2.4]

| Model | Max abs logit error vs PyTorch | Top-1 / argmax agreement | Over |
|---|---|---|---|
| resnet18 | 2.29e-05 | 1 | 20 images |
| gpt2 | 1.28e-03 | 1 | 128 positions |

| Model | PyTorch eager (ms) | TVM fused+DLight (ms) | TVM tuned (ms) | MetaSchedule budget, tuning time | Compile from records (s) |
|---|---|---|---|---|---|
| resnet18 | 49.2 | 1.44e+03 | 81.8 | 512 trials (32 / task), 36.0 min | 14.3 |
| gpt2 | 375 | 3.65e+04 | 1.08e+03 | 224 trials (32 / task), 15.2 min | 3.82 |

All latencies: median, 2 threads, batch 1; untuned GPT-2 uses 2 warm-up + 5 timed runs (~30 s per run), as allowed.

**resnet18 top 5 kernels (tuned)** - conv/matmul share of kernel time: 95.7%

| Kernel | ms/run | calls/run | % of kernel time |
|---|---|---|---|
| fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand | 11.4 | 2 | 14.0% |
| fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand | 11 | 2 | 13.5% |
| fused_conv2d9_subtract4_divide4_expand_dims3_multiply4_expan | 10.8 | 2 | 13.2% |
| fused_conv2d6_subtract3_divide3_expand_dims2_multiply3_expan | 8.35 | 2 | 10.2% |
| fused_conv2d3_subtract2_divide2_expand_dims1_multiply2_expan | 8.21 | 2 | 10.0% |

**gpt2 top 5 kernels (tuned)** - conv/matmul share of kernel time: 47.9%

| Kernel | ms/run | calls/run | % of kernel time |
|---|---|---|---|
| transpose3 | 400 | 1 | 37.0% |
| matmul6 | 151 | 1 | 13.9% |
| fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir | 132 | 12 | 12.2% |
| fused_matmul_add2 | 124 | 12 | 11.4% |
| fused_matmul5_add4 | 107 | 12 | 9.9% |

> ✍️ Compare with your T1.2 prediction.

## [T3.1]

| Model | Conversion time (s) | .tflite size (MB) | Max abs logit error | Top-1 / argmax agreement | LiteRT ops | TRANSPOSE ops |
|---|---|---|---|---|---|---|
| resnet18 | 7.23 | 46.8 | 2.10e-05 | 1 | 37 | 1 |
| gpt2 | 28.3 | 495 | 1.33e-03 | 1 | 645 | 48 |

**resnet18 operator histogram**

| LiteRT op | Count |
|---|---|
| CONV_2D | 20 |
| ADD | 8 |
| PAD | 4 |
| TRANSPOSE | 1 |
| PADV2 | 1 |
| MAX_POOL_2D | 1 |
| SUM | 1 |
| FULLY_CONNECTED | 1 |

**gpt2 operator histogram**

| LiteRT op | Count |
|---|---|
| RESHAPE | 185 |
| ADD | 88 |
| MUL | 63 |
| MEAN | 50 |
| FULLY_CONNECTED | 49 |
| TRANSPOSE | 48 |
| SLICE | 36 |
| SQUARED_DIFFERENCE | 25 |
| RSQRT | 25 |
| SUB | 25 |
| BATCH_MATMUL | 24 |
| SOFTMAX | 12 |
| GELU | 12 |
| CAST | 1 |
| EMBEDDING_LOOKUP | 1 |
| SELECT_V2 | 1 |

Fusion evidence (ResNet-18): ATen has 17 relu and 20 batch_norm nodes; LiteRT has 0 RELU and no BatchNorm op, i.e. ReLU became a fused activation of CONV_2D/ADD and BatchNorm was folded into the convolution weights.

Conversion stages from the converter log:
- LiteRT-Torch Convert
- LiteRT-Torch Convert > Torch Export: serving_default
- LiteRT-Torch Convert > Torch Export: serving_default >
- LiteRT-Torch Convert > Run FX Passes
- LiteRT-Torch Convert > Run FX Passes > ExportedProgram Run
- LiteRT-Torch Convert > Lower to MLIR: serving_default
- LiteRT-Torch Convert > Lower to MLIR: serving_default >
- LiteRT-Torch Convert > Lower to MLIR: serving_default > Create
- LiteRT-Torch Convert > Merge MLIR Modules
- LiteRT-Torch Convert > Run LiteRT Converter Passes
- Write Model to /kaggle/working/ai624_a5/models/gpt2_fp32.tflite

> ✍️ Show one fused op, one decomposed op (e.g. GELU/LayerNorm in GPT-2) and one TRANSPOSE in Model Explorer. MLIR: StableHLO -> TFL dialect inside the converter; the .tflite FlatBuffer stores only the final op graph + weights.

## [T3.2]

| Model | Kernels | Python Interpreter median (ms) | benchmark_model avg (ms) | Delegate partitions | Ops left on built-in kernels |
|---|---|---|---|---|---|
| resnet18 | xnnpack | 36.2 | 34.4 | 2 | PADV2x1 |
| resnet18 | builtin | 112 | 53.7 | – | – |
| gpt2 | xnnpack | 278 | 299 | 13 | GELUx12, CASTx1, RESHAPEx1, EMBEDDING_LOOKUPx1, SELECT_V2x1 |
| gpt2 | builtin | 2.07e+03 | 747 | – | – |

resnet18 delegation: Explicitly applied XNNPACK delegate, and the model graph will be partially executed by the delegate w/ 2 delegate kernels.

**resnet18 top 5 operator types (xnnpack)**

| Node type | Count | avg ms | % |
|---|---|---|---|
| Convolution (NHWC, F32) IGEMM | 19 | 32.9 | 95.7 |
| PADV2 | 1 | 0.63 | 1.83 |
| Unary Elementwise (NC) | 8 | 0.22 | 0.641 |
| Max Pooling (NHWC, F32) | 1 | 0.209 | 0.609 |
| Binary Elementwise (ND) | 8 | 0.17 | 0.495 |

**resnet18 top 5 operator types (builtin)**

| Node type | Count | avg ms | % |
|---|---|---|---|
| CONV_2D | 20 | 51 | 95 |
| MAX_POOL_2D | 1 | 0.864 | 1.61 |
| TRANSPOSE | 1 | 0.562 | 1.05 |
| PADV2 | 1 | 0.449 | 0.837 |
| ADD | 8 | 0.387 | 0.722 |

gpt2 delegation: Explicitly applied XNNPACK delegate, and the model graph will be partially executed by the delegate w/ 13 delegate kernels.

**gpt2 top 5 operator types (xnnpack)**

| Node type | Count | avg ms | % |
|---|---|---|---|
| Fully Connected (NC, F32) GEMM | 5 | 271 | 90.9 |
| GELU | 12 | 14.5 | 4.87 |
| Batch Matrix Multiply (NC, F32) GEMM | 2 | 5.86 | 1.96 |
| Binary Elementwise (ND) | 18 | 2.42 | 0.809 |
| Transpose (ND, X32) Transpose | 4 | 1.34 | 0.451 |

**gpt2 top 5 operator types (builtin)**

| Node type | Count | avg ms | % |
|---|---|---|---|
| FULLY_CONNECTED | 49 | 381 | 51 |
| BATCH_MATMUL | 24 | 321 | 43 |
| GELU | 12 | 14.4 | 1.93 |
| SQUARED_DIFFERENCE | 25 | 9.81 | 1.31 |
| SOFTMAX | 12 | 6.24 | 0.836 |

> ✍️ Why partitions matter: each partition boundary hands tensors between XNNPACK and the interpreter, prevents fusion across it, and adds dispatch overhead.

## [T3.3]

| Model | Format | Size (MB) | Latency XNNPACK, 2 threads (ms) | Accuracy | Ops |
|---|---|---|---|---|---|
| resnet18 | FP32 | 46.8 | 35.4 | top-1 agreement with FP32: 1.0 (reference); Imagenette top-1: 0.72 | 37 |
| resnet18 | INT8 | 11.8 | 43.3 | top-1 agreement with FP32: 0.985; Imagenette top-1: 0.72 | 37 |
| gpt2 | FP32 | 495 | 278 | perplexity 64.772 (PyTorch 64.772) | 645 |
| gpt2 | INT8 | 126 | 294 | perplexity 99.545 (PyTorch 64.772) | 645 |

resnet18 op changes FP32 -> INT8: none (same ops, INT8 weights); tensor dtypes INT8 model: {'float32': 82, 'int8': 62, 'int32': 69, 'int64': 1}

gpt2 op changes FP32 -> INT8: none (same ops, INT8 weights); tensor dtypes INT8 model: {'int64': 1, 'float32': 845, 'int8': 98, 'int32': 264, 'bool': 1}

> ✍️ Which model gained more and why (weight bytes vs compute; dynamic-range kernels quantize activations at run time).

## [T4.1]


**resnet18**

| Level | TVM | LiteRT | How inspected |
|---|---|---|---|
| Framework graph | ExportedProgram (.pt2): 91 ATen ops (decomposed) | same ExportedProgram | graph printout, Model Explorer |
| High-level IR | Relax `main`: 72 ops | StableHLO / TFL MLIR inside the converter (not saved); stages in log | `mod.show()` / converter log |
| Lowered IR | TensorIR: 28 PrimFuncs after FuseTIR+DCE | .tflite FlatBuffer: 37 built-in ops | IR text dumps / Model Explorer |
| Kernels | 19 generated kernels (LLVM, host CPU) | XNNPACK delegate ops (40 in run order) + built-in fallbacks | LLVM IR / asm dumps; benchmark_model |
| Dispatch / profile | 24 kernel calls per run (Relax VM) | 2 delegate partition(s); 40 profiled ops | profile_vm / benchmark_model --enable_op_profiling |

**gpt2**

| Level | TVM | LiteRT | How inspected |
|---|---|---|---|
| Framework graph | ExportedProgram (.pt2): 763 ATen ops (decomposed) | same ExportedProgram | graph printout, Model Explorer |
| High-level IR | Relax `main`: 690 ops | StableHLO / TFL MLIR inside the converter (not saved); stages in log | `mod.show()` / converter log |
| Lowered IR | TensorIR: 39 PrimFuncs after FuseTIR+DCE | .tflite FlatBuffer: 645 built-in ops | IR text dumps / Model Explorer |
| Kernels | 30 generated kernels (LLVM, host CPU) | XNNPACK delegate ops (71 in run order) + built-in fallbacks | LLVM IR / asm dumps; benchmark_model |
| Dispatch / profile | 231 kernel calls per run (Relax VM) | 13 delegate partition(s); 71 profiled ops | profile_vm / benchmark_model --enable_op_profiling |

## [T4.2]

| Stack | ResNet-18 (ms) | GPT-2 (ms) |
|---|---|---|
| PyTorch eager | 49.2 | 375 |
| TVM fused + DLight (untuned) | 1.44e+03 | 3.65e+04 |
| TVM MetaSchedule-tuned | 81.8 | 1.08e+03 |
| LiteRT FP32 XNNPACK | 36.2 | 278 |
| LiteRT FP32 built-in | 112 | 2.07e+03 |
| LiteRT INT8 XNNPACK | 43.3 | 294 |

| Model | TVM tuning + compilation | LiteRT conversion (s) | INT8 quantization (s) |
|---|---|---|---|
| resnet18 | 36.0 min tuning + 14.3 s compile | 7.23 | 0.0962 |
| gpt2 | 15.2 min tuning + 3.8 s compile | 28.3 | 1.08 |

![T4.2](figures/T4.2_latency.png)

## [T4.3]

- ResNet-18: TVM tuned 81.75 ms vs LiteRT/XNNPACK 36.20 ms -> LiteRT faster by 2.26x.
- GPT-2: TVM tuned 1079.78 ms vs LiteRT/XNNPACK 278.20 ms -> LiteRT faster by 3.88x.

> ✍️ Explain with the top kernels from T2.4/T3.2; compile/conversion vs load/run-time decisions; new-op question (TVM generates a kernel from TensorIR; XNNPACK would fall back to a built-in kernel and split the graph).

## [T5.1]

148 GGUF tensors, 499.5 MB (497.8 MB tensor data). Mapping for the non-block tensors and block 0 (blocks 1-11 follow the same pattern):

| Hugging Face | GGUF | HF shape | GGUF ne (ggml order) | Status |
|---|---|---|---|---|
| h.0.attn.bias | – | 1x1x1024x1024 | – | dropped (not stored in the GGUF file) |
| h.0.attn.c_attn.bias | blk.0.attn_qkv.bias | 2304 | [2304] | unchanged |
| h.0.attn.c_attn.weight | blk.0.attn_qkv.weight | 768x2304 | [768, 2304] | transposed |
| h.0.attn.c_proj.bias | blk.0.attn_output.bias | 768 | [768] | unchanged |
| h.0.attn.c_proj.weight | blk.0.attn_output.weight | 768x768 | [768, 768] | transposed |
| h.0.ln_1.bias | blk.0.attn_norm.bias | 768 | [768] | unchanged |
| h.0.ln_1.weight | blk.0.attn_norm.weight | 768 | [768] | unchanged |
| h.0.ln_2.bias | blk.0.ffn_norm.bias | 768 | [768] | unchanged |
| h.0.ln_2.weight | blk.0.ffn_norm.weight | 768 | [768] | unchanged |
| h.0.mlp.c_fc.bias | blk.0.ffn_up.bias | 3072 | [3072] | unchanged |
| h.0.mlp.c_fc.weight | blk.0.ffn_up.weight | 768x3072 | [768, 3072] | transposed |
| h.0.mlp.c_proj.bias | blk.0.ffn_down.bias | 768 | [768] | unchanged |
| h.0.mlp.c_proj.weight | blk.0.ffn_down.weight | 3072x768 | [3072, 768] | transposed |
| ln_f.bias | output_norm.bias | 768 | [768] | unchanged |
| ln_f.weight | output_norm.weight | 768 | [768] | unchanged |
| wpe.weight | position_embd.weight | 1024x768 | [768, 1024] | unchanged |
| wte.weight | token_embd.weight | 50257x768 | [768, 50257] | unchanged |

Status counts over all tensors: {'dropped (not stored in the GGUF file)': 12, 'unchanged': 100, 'transposed': 48}. GGUF tensors not taken from a HF tensor: none. Tied LM head (no output.weight): True.

Metadata keys (25): `GGUF.version`, `GGUF.tensor_count`, `GGUF.kv_count`, `general.architecture`, `general.type`, `general.name`, `general.finetune`, `general.size_label`, `gpt2.block_count`, `gpt2.context_length`, `gpt2.embedding_length`, `gpt2.feed_forward_length`, `gpt2.attention.head_count`, `gpt2.attention.layer_norm_epsilon`, `general.file_type`, `general.quantization_version`, `tokenizer.ggml.model`, `tokenizer.ggml.pre`, `tokenizer.ggml.tokens`, `tokenizer.ggml.token_type`, `tokenizer.ggml.merges`, `tokenizer.ggml.bos_token_id`, `tokenizer.ggml.eos_token_id`, `tokenizer.ggml.add_bos_token`, `tokenizer.ggml.add_eos_token`

| Content | GGUF (gpt2-f32.gguf, 500 MB) | .tflite (495 MB) | TVM executable (.so, 0.455 MB) |
|---|---|---|---|
| Weights | yes (F32 here; quantized blocks in other files) | yes (constant buffers) | no (keep_params_as_input: passed at run time) |
| Graph | no (built in C++ from general.architecture) | yes (FlatBuffer op list) | yes (Relax VM bytecode) |
| Generated code | no | no (kernels live in the runtime / XNNPACK) | yes (LLVM-compiled kernels) |
| Tokenizer | yes (tokenizer.ggml.*) | no | no |
| Hyperparameters | yes (gpt2.* keys) | implicit in shapes | implicit in shapes |

## [T5.2]

Block layouts (ggml-common.h): **Q8_0**: 34 B per 32 weights, fp16 d (2 B) + 32 x int8 qs (32 B); **Q4_0**: 18 B per 32 weights, fp16 d (2 B) + 16 B qs: 32 x 4-bit, element j in the low nibble of byte j, element j+16 in the high nibble

```python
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

```
| Format | Class | Tensors | Max abs error | RMSE | Relative error (Frobenius norm of error / of weights) |
|---|---|---|---|---|---|
| Q8_0 | attention | 24 | 3.532e-02 | 7.509e-04 | 0.551% |
| Q8_0 | embeddings | 1 | 6.914e-03 | 7.968e-04 | 0.554% |
| Q8_0 | mlp | 24 | 6.414e-02 | 7.280e-04 | 0.570% |
| Q4_0 | attention | 24 | 6.385e-01 | 1.204e-02 | 8.831% |
| Q4_0 | embeddings | 1 | 1.066e-01 | 1.277e-02 | 8.888% |
| Q4_0 | mlp | 24 | 1.026e+00 | 1.155e-02 | 9.042% |

Q8_0: agreement with gguf-py reference dequantizer: bit-exact for all tensors = True, max difference 0.0; mine 0.54s vs reference 0.60s. Types in file: {'F32': 99, 'Q8_0': 49}. Example block: {"tensor": "token_embd.weight", "first_block_bytes_hex": "bc17c6eb1247e6d681d10dc7a0dc27f70642ffd5127dd7eef4cf47dde519dad017d1", "d": 0.001888275146484375, "first_8_values_mine": [-0.10951995849609375, -0.039653778076171875, 0.03398895263671875, 0.13406753540039062, -0.04909515380859375, -0.07930755615234375, -0.23981094360351562, -0.08874893188476562], "first_8_values_orig": [-0.11010301113128662

Q4_0: agreement with gguf-py reference dequantizer: bit-exact for all tensors = True, max difference 0.0; mine 0.53s vs reference 0.90s. Types in file: {'F32': 99, 'Q4_0': 49}. Example block: {"tensor": "token_embd.weight", "first_block_bytes_hex": "ac27845799fc56757055c96462a66a57985c", "d": 0.02996826171875, "first_8_values_mine": [-0.119873046875, -0.02996826171875, 0.02996826171875, 0.119873046875, -0.0599365234375, -0.08990478515625, -0.23974609375, -0.08990478515625], "first_8_values_orig": [-0.11010301113128662, -0.03926672413945198, 0.03310750797390938, 0.13382644951343536, -0.

## [T5.3]

| Type | Bytes per block | Weights per block | bpw | Layout |
|---|---|---|---|---|
| Q8_0 | 34 | 32 | 8.5 | fp16 d (2 B) + 32 x int8 qs (32 B) |
| Q4_0 | 18 | 32 | 4.5 | fp16 d (2 B) + 16 B qs: 32 x 4-bit, element j in the low nibble of byte j, element j+16 in the high nibble |
| Q4_K | 144 | 256 | 4.5 | super-block of 256: fp16 d + fp16 dmin (4 B) + 12 B of 6-bit scales and mins for 8 sub-blocks of 32 + 128 B of 4-bit quants |

Prediction: metadata/tokenizer bytes from the F32 file (1.78 MB) + every 2-D weight at the nominal bpw + 1-D tensors at F32.

| File | Nominal bpw | Predicted (MB) | Actual (MB) | Difference | Effective bpw |
|---|---|---|---|---|---|
| Q8_0 | 8.5 | 134 | 137 | +1.7% | 8.67 |
| Q4_0 | 4.5 | 72.2 | 84.8 | +17.5% | 5.34 |
| Q4_K_M | 4.5 | 72.2 | 91.2 | +26.4% | 5.75 |

**Q8_0 tensor types**

| Type | Tensors | Elements | MB |
|---|---|---|---|
| F32 | 99 | 907,776 | 3.63 |
| Q8_0 | 49 | 123,532,032 | 131 |

**Q4_0 tensor types**

| Type | Tensors | Elements | MB |
|---|---|---|---|
| F32 | 99 | 907,776 | 3.63 |
| Q6_K | 1 | 38,597,376 | 31.7 |
| Q4_0 | 48 | 84,934,656 | 47.8 |
Kept at another type: token_embd.weight (Q6_K)

**Q4_K_M tensor types**

| Type | Tensors | Elements | MB |
|---|---|---|---|
| F32 | 99 | 907,776 | 3.63 |
| Q6_K | 13 | 63,369,984 | 52 |
| Q4_K | 36 | 60,162,048 | 33.8 |
Kept at another type: token_embd.weight (Q6_K), blk.0.attn_qkv.weight (Q6_K), blk.0.ffn_down.weight (Q6_K), blk.3.attn_qkv.weight (Q6_K), blk.3.ffn_down.weight (Q6_K), blk.6.attn_qkv.weight (Q6_K), blk.6.ffn_down.weight (Q6_K), blk.9.attn_qkv.weight (Q6_K), blk.9.ffn_down.weight (Q6_K), blk.10.attn_qkv.weight (Q6_K), blk.10.ffn_down.weight (Q6_K), blk.11.attn_qkv.weight (Q6_K)

## [T6.1]

ggml graph (llama-eval-callback, GPT-2 F32, prompt "The capital of France is"): 276 nodes in the prompt graph; block 0 has 22 nodes (18 excluding views/copies). Flash attention used: True.
| ggml op (block 0) | Count |
|---|---|
| ADD | 8 |
| MUL_MAT | 4 |
| VIEW | 3 |
| NORM | 2 |
| MUL | 2 |
| FLASH_ATTN_EXT | 1 |
| RESHAPE | 1 |
| GELU | 1 |

| Representation | Operators in one transformer block |
|---|---|
| ATen (decomposed), block h.0 | 59 |
| Relax after FuseTIR, kernels between ln_1 of blocks 0 and 1 | 21 |
| LiteRT ops per block (tensor names matching GPT2Block_N(?!\d) (per-block totals [96, 52, 52, 52, 52, 52, 52, 52, 52, 52, 52, 52]); block 0 also holds shared ops, so block 1 is reported) | 52 |
| ggml nodes, block 0 (all / compute only) | 22 / 18 |

Relax/TVM block-0 kernels in order: layer_norm -> reshape3 -> fused_matmul_add2 -> fused_reshape4_split -> fused_reshape5_transpose_broadcast_to2_reshape6 -> fused_reshape5_transpose_transpose1_broadcast_to3_reshape7 -> fused_reshape5_transpose_broadcast_to2_reshape6 -> matmul1 -> fused_reshape8_multiply_add3 -> fused_softmax_broadcast_to4 -> reshape9 -> matmul2 -> fused_reshape10_transpose2_reshape11_reshape3 -> fused_matmul3_add4 -> fused_reshape2_add1 -> layer_norm -> reshape3 -> fused_matmul4_add5 -> fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13 -> fused_matmul5_add4 -> fused_reshape2_add11

> ✍️ Where TVM fused (bias add + GELU into matmul; element-wise chains) vs ggml separate ADD/MUL nodes; ggml hand-fused ops: NORM, SOFT_MAX with scale+mask (or FLASH_ATTN_EXT), GELU.

## [T7.1]

Bandwidth (C OpenMP copy b[i]=a[i], two 1.00 GiB arrays, best of 10 reps; bytes = read + written): C OpenMP copy: {'1': '10.6', '2': '20.7', '4': '23.6'}; NumPy copy: {'1': '10.1', '2': '13.7'}. Used for predictions: {'1': '10.6', '2': '20.7'} GB/s.

| Model/format | File (MB) | bpw (actual) | Tied embeddings (LM head = token_embd) | Bytes read per token (MB) | Predicted tg bound 1T (tok/s) | Predicted tg bound 2T (tok/s) | AI decode (FLOP/B) | AI prefill 512 (FLOP/B) |
|---|---|---|---|---|---|---|---|---|
| qwen_F16 | 3.56e+03 | 16 | no | 3.09e+03 | 3.44 | 6.69 | 1 | 517 |
| qwen_Q8_0 | 1.89e+03 | 8.53 | no | 1.64e+03 | 6.48 | 12.6 | 1.89 | 969 |
| qwen_Q4_K_M | 1.12e+03 | 5.03 | no | 982 | 10.8 | 21 | 3.16 | 1.61e+03 |
| qwen_Q2_K | 753 | 3.39 | no | 672 | 15.8 | 30.7 | 4.61 | 2.34e+03 |
| gpt2_F16 | 252 | 16.2 | yes | 250 | 42.6 | 82.6 | 0.998 | 493 |
| gpt2_Q8_0 | 137 | 8.79 | yes | 134 | 79.3 | 154 | 1.86 | 872 |
| gpt2_Q4_0 | 84.8 | 5.45 | yes | 82.3 | 129 | 251 | 3.03 | 1.33e+03 |

Bytes per token breakdown (qwen2.5-1.5b-q4_k_m.gguf): output (LM head) 191.4 MB, norms and biases (1-D) 0.6 MB, token_embd: 1 row lookup 0.0 MB, attention weights 88.1 MB, FFN weights 700.0 MB, KV cache read (avg 64 positions) 1.8 MB

CPU (analytical, 2 FMA units per core, all cores at the listed clock): 2200.0 MHz, 32 FP32 FLOP/cycle/core -> 70.4 GFLOP/s per core; machine balance at 2 threads = 6.8 FLOP/B.

## [T7.2]

| Model | Format | Threads | Test | Mean (tok/s) | Std | Predicted bound (tok/s) |
|---|---|---|---|---|---|---|
| qwen | F16 | 1 | pp512 | 17.5 | 0.0333 | – |
| qwen | F16 | 1 | tg128 | 2.93 | 0.00548 | 3.44 |
| qwen | F16 | 2 | pp512 | 31.3 | 5.96 | – |
| qwen | F16 | 2 | tg128 | 5.43 | 0.0105 | 6.69 |
| qwen | Q8_0 | 1 | pp512 | 15 | 0.0248 | – |
| qwen | Q8_0 | 1 | tg128 | 4.79 | 0.00571 | 6.48 |
| qwen | Q8_0 | 2 | pp512 | 28.5 | 0.973 | – |
| qwen | Q8_0 | 2 | tg128 | 8.2 | 1.28 | 12.6 |
| qwen | Q4_K_M | 1 | pp512 | 20.4 | 0.033 | – |
| qwen | Q4_K_M | 1 | tg128 | 6.74 | 0.00507 | 10.8 |
| qwen | Q4_K_M | 2 | pp512 | 39.5 | 0.163 | – |
| qwen | Q4_K_M | 2 | tg128 | 12.2 | 0.0419 | 21 |
| qwen | Q2_K | 1 | pp512 | 19.9 | 0.0455 | – |
| qwen | Q2_K | 1 | tg128 | 7.07 | 0.762 | 15.8 |
| qwen | Q2_K | 2 | pp512 | 38.7 | 0.153 | – |
| qwen | Q2_K | 2 | tg128 | 14.1 | 0.0421 | 30.7 |
| gpt2 | F16 | 1 | pp512 | 235 | 1.94 | – |
| gpt2 | F16 | 1 | tg128 | 32.5 | 0.114 | 42.6 |
| gpt2 | F16 | 2 | pp512 | 462 | 1.88 | – |
| gpt2 | F16 | 2 | tg128 | 59.4 | 0.622 | 82.6 |
| gpt2 | Q8_0 | 1 | pp512 | 201 | 1.67 | – |
| gpt2 | Q8_0 | 1 | tg128 | 52.5 | 0.299 | 79.3 |
| gpt2 | Q8_0 | 2 | pp512 | 384 | 8.78 | – |
| gpt2 | Q8_0 | 2 | tg128 | 92.1 | 1.43 | 154 |
| gpt2 | Q4_0 | 1 | pp512 | 234 | 1.93 | – |
| gpt2 | Q4_0 | 1 | tg128 | 67.5 | 0.445 | 129 |
| gpt2 | Q4_0 | 2 | pp512 | 447 | 8.2 | – |
| gpt2 | Q4_0 | 2 | tg128 | 119 | 1.52 | 251 |

![pred vs measured](figures/T7.2_pred_vs_measured_decode.png)

![throughput vs bpw](figures/T7.2_throughput_vs_bpw.png)

## [T7.3]

| Model | Format | Threads | pp (tok/s) | tg (tok/s) | tg bound (tok/s) | Fraction of bound | Achieved GB/s in decode |
|---|---|---|---|---|---|---|---|
| qwen | F16 | 1 | 17.5 | 2.93 | 3.44 | 85% | 9.05 |
| qwen | F16 | 2 | 31.3 | 5.43 | 6.69 | 81% | 16.8 |
| qwen | Q8_0 | 1 | 15 | 4.79 | 6.48 | 74% | 7.86 |
| qwen | Q8_0 | 2 | 28.5 | 8.2 | 12.6 | 65% | 13.5 |
| qwen | Q4_K_M | 1 | 20.4 | 6.74 | 10.8 | 62% | 6.62 |
| qwen | Q4_K_M | 2 | 39.5 | 12.2 | 21 | 58% | 12 |
| qwen | Q2_K | 1 | 19.9 | 7.07 | 15.8 | 45% | 4.76 |
| qwen | Q2_K | 2 | 38.7 | 14.1 | 30.7 | 46% | 9.46 |
| gpt2 | F16 | 1 | 235 | 32.5 | 42.6 | 76% | 8.12 |
| gpt2 | F16 | 2 | 462 | 59.4 | 82.6 | 72% | 14.8 |
| gpt2 | Q8_0 | 1 | 201 | 52.5 | 79.3 | 66% | 7.04 |
| gpt2 | Q8_0 | 2 | 384 | 92.1 | 154 | 60% | 12.4 |
| gpt2 | Q4_0 | 1 | 234 | 67.5 | 129 | 52% | 5.55 |
| gpt2 | Q4_0 | 2 | 447 | 119 | 251 | 47% | 9.79 |

Caches (lscpu): L1d 64 KiB (2 instances), L2 512 KiB (2 instances), L3 55 MiB (1 instance). A fraction above 100% means the weights were partly served from cache (GPT-2 Q4_0 is small).

![roofline](figures/T7.3_roofline.png)

> ✍️ Memory-bound vs compute-bound argument from tg vs pp scaling with bpw and threads; why quantization helps decode more; the gap (dequantization compute, KV reads, sync, imperfect overlap).

## [T8.1]

| Format | Perplexity | File size (MB) | Decode tg, 2 threads (tok/s) | bpw |
|---|---|---|---|---|
| F16 | 9.1549 | 3.56e+03 | 5.43 | 16 |
| Q8_0 | 9.1630 | 1.89e+03 | 8.2 | 8.53 |
| Q6_K | 9.2240 | 1.46e+03 | 9.27 | 6.59 |
| Q4_K_M | 9.5798 | 1.12e+03 | 12.2 | 5.03 |
| Q3_K_M | 10.2655 | 924 | 11.3 | 4.16 |
| Q2_K | 15.2370 | 753 | 14.1 | 3.39 |

Pareto-optimal (perplexity vs size): ['F16', 'Q8_0', 'Q6_K', 'Q4_K_M', 'Q3_K_M', 'Q2_K']; (perplexity vs speed): ['F16', 'Q8_0', 'Q6_K', 'Q4_K_M', 'Q2_K'].

![ppl vs size](figures/T8.1_ppl_vs_size.png)

![ppl vs speed](figures/T8.1_ppl_vs_speed.png)

## [T8.2]

| Format | PPL without imatrix | PPL with imatrix | Change |
|---|---|---|---|
| Q3_K_M | 10.2655 | 10.1320 | -1.30% |
| Q2_K | 15.2370 | 12.9995 | -14.68% |

F16 reference perplexity: 9.1549. Calibration: WikiText-2 *train* text (/kaggle/working/ai624_a5/data/calib.train.txt), 40 chunks of 512 on F16.

> ✍️ Why calibration matters more at low bits (fewer levels -> larger rounding error, so putting precision where activations are large matters more).

## [T9]

| ID | Model + format | KV cache | Runtime settings | File (MB) | Calc weights (MB) | Calc KV (MB) | Calc compute buffer (MB) | Calc total (MB) | Measured peak RSS (MB) | Decode @ full ctx (tok/s) | Perplexity | &lt;= 1 GB | &gt;= 8 tok/s |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| C1 | 1.5B Q3_K_M (imatrix) | f16 | default | 924 | 919 | 58.7 | 398 | 1.43e+03 | 1.43e+03 | 8.35 | 10.1320 | NO | yes |
| C1 | 1.5B Q3_K_M (imatrix) | f16 | lean | 924 | 919 | 58.7 | 48.3 | 1.09e+03 | 1.37e+03 | 8.88 | 10.1320 | NO | yes |
| C2 | 1.5B Q3_K_M (imatrix) | q8_0 | default | 924 | 919 | 31.2 | 398 | 1.41e+03 | 1.38e+03 | 8.02 | 10.1339 | NO | yes |
| C2 | 1.5B Q3_K_M (imatrix) | q8_0 | lean | 924 | 919 | 31.2 | 48.3 | 1.06e+03 | 1.31e+03 | 8.63 | 10.1339 | NO | yes |
| C3 | 1.5B Q2_K (imatrix) | f16 | default | 753 | 747 | 58.7 | 398 | 1.26e+03 | 1.02e+03 | 9.46 | 12.9995 | NO | yes |
| C3 | 1.5B Q2_K (imatrix) | f16 | lean | 753 | 747 | 58.7 | 48.3 | 914 | 951 | 7.92 | 12.9995 | yes | NO |
| C4 | 1.5B Q2_K (imatrix) | q8_0 | default | 753 | 747 | 31.2 | 398 | 1.24e+03 | 959 | 9.27 | 13.0531 | yes | yes |
| C4 | 1.5B Q2_K (imatrix) | q8_0 | lean | 753 | 747 | 31.2 | 48.3 | 886 | 894 | 10.1 | 13.0531 | yes | yes |
| C5 | 0.5B Q8_0 | f16 | default | 676 | 670 | 25.2 | 367 | 1.12e+03 | 828 | 17 | 14.2154 | yes | yes |
| C5 | 0.5B Q8_0 | f16 | lean | 676 | 670 | 25.2 | 44.2 | 799 | 791 | 17.9 | 14.2154 | yes | yes |
| C6 | 1.5B Q4_K_M | q8_0 | default | 1.12e+03 | 1.11e+03 | 31.2 | 398 | 1.6e+03 | 1.94e+03 | 8.45 | 9.5805 | NO | yes |
| C6 | 1.5B Q4_K_M | q8_0 | lean | 1.12e+03 | 1.11e+03 | 31.2 | 48.3 | 1.25e+03 | 1.87e+03 | 8.66 | 9.5805 | NO | yes |

Runtime settings: default = llama-bench defaults (batch 2048, ubatch 512, mmap on); lean = `-b 64 -ub 64` (ubatch 64 shrinks the per-ubatch logits buffer, vocab x ubatch x 4 B). `-mmp 0` (no mmap) was also planned, to stop file pages staying resident next to the repacked weight copy, but this llama-bench build rejected it, so mmap stayed on in the lean runs. Perplexity does not depend on these settings. Memory calculation: tensor bytes + KV cache (2 x 28 layers x 2048 ctx x 2 kv heads x 128 dims x 2 B) + compute buffer for one ubatch including its fp32 logits + 60 MB runtime. Decode: `llama-bench -p 0 -n 64 -d 2048 -r 3 -t 2` wrapped in peak_rss.

The lean runs ran in a resumed session whose scratch space was empty, so the importance matrix was computed again with the T8.2 command (40 chunks) and the imatrix files quantized again; default-setting results and perplexities are from the original run.

Lean flags actually used: `-b 64 -ub 64`.

Notes on the measurements:
- Accuracy of the memory calculation (default settings): the calculation overestimates the Q2_K and 0.5B configs (C4: 1.24 GB calculated vs 959 MB measured; C3: 1.26 GB vs 1.02 GB; C5: 1.12 GB vs 828 MB). The 398 MB compute-buffer term, which assumes fp32 logits for a full 512-token ubatch, is too pessimistic for decode.
- C6 goes the other way (Q4_K_M: 1.6 GB calculated vs 1.94 GB measured; 1.25 GB vs 1.87 GB lean). This fits Q4_K weights being repacked into a second CPU copy while the mmapped file pages stay resident, so the weights are effectively counted twice. With `-mmp 0` unavailable, the lean settings could not remove this.
- The lean settings saved only about 60-70 MB of RSS per config, far less than the calculated 350 MB drop, because the logits term was already overstated and the mmap/repack residency was unchanged.
- C3 lean decodes slower than C3 default (7.92 vs 9.46 tok/s), unlike every other config, where lean was equal or faster. This is likely small-batch overhead or run-to-run noise (3 repetitions), not a real effect of the settings on single-token decode.

**Choice (lowest perplexity meeting both constraints): C4 1.5B Q2_K (imatrix) with KV q8_0, default runtime settings (PPL 13.0531).**

> ✍️ Binding constraint, accuracy of the memory calculation (logits buffer, weight repacking, mmap page residency, allocator) and the trade-off if the 0.5B model was chosen.
