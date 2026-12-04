# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis

@T.prim_func(private=True, s_tir=True)
def main(lv88: T.Buffer((T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_mlp_c_fc_weight: T.Buffer((T.int64(768), T.int64(3072)), "float32"), p_m_transformer_h_0_mlp_c_fc_bias: T.Buffer((T.int64(3072),), "float32"), T_add_intermediate: T.Buffer((T.int64(128), T.int64(3072)), "float32")):    # <-- kernel (PrimFunc): its arguments are the input/output buffers
    T.func_attr({"tirx.is_scheduled": True, "tirx.noalias": True})
    # with T.sblock("root"):    # <-- block: one unit of computation
    matmul_intermediate = T.sblock_alloc_buffer((T.int64(128), T.int64(3072)))
    for i0_0_i1_0_i0_1_fused_fused in T.parallel(T.int64(64)):    # <-- parallel loop -> TVMBackendParallelLaunch (multi-core)
        for i1_1 in range(T.int64(2)):    # <-- loop
            for i0_2_init, i1_2_init, i0_3_init in T.grid(T.int64(8), T.int64(6), T.int64(8)):    # <-- serial loop nest
                for i1_3_fused_init in T.vectorized(T.int64(8)):    # <-- vectorized loop -> SIMD instructions
                    with T.sblock("matmul_init"):    # <-- block: one unit of computation
                        v_i0 = T.axis.spatial(T.int64(128), i0_0_i1_0_i0_1_fused_fused % T.int64(2) * T.int64(64) + i0_2_init * T.int64(8) + i0_3_init)    # <-- spatial axis
                        v_i1 = T.axis.spatial(T.int64(3072), i0_0_i1_0_i0_1_fused_fused // T.int64(2) * T.int64(96) + i1_1 * T.int64(48) + i1_2_init * T.int64(8) + i1_3_fused_init)    # <-- spatial axis
                        T.reads()    # <-- buffer regions read
                        T.writes(matmul_intermediate[v_i0, v_i1])    # <-- buffer region written
                        T.sblock_attr({"meta_schedule.tiling_structure": "SSRSRS"})
                        matmul_intermediate[v_i0, v_i1] = T.float32(0.0)
            for k_0, i0_2, i1_2, k_1, i0_3 in T.grid(T.int64(48), T.int64(8), T.int64(6), T.int64(16), T.int64(8)):    # <-- serial loop nest
                for i1_3_fused in T.vectorized(T.int64(8)):    # <-- vectorized loop -> SIMD instructions
                    with T.sblock("matmul_update"):    # <-- block: one unit of computation
                        v_i0 = T.axis.spatial(T.int64(128), i0_0_i1_0_i0_1_fused_fused % T.int64(2) * T.int64(64) + i0_2 * T.int64(8) + i0_3)    # <-- spatial axis
                        v_i1 = T.axis.spatial(T.int64(3072), i0_0_i1_0_i0_1_fused_fused // T.int64(2) * T.int64(96) + i1_1 * T.int64(48) + i1_2 * T.int64(8) + i1_3_fused)    # <-- spatial axis
                        v_k = T.axis.reduce(T.int64(768), k_0 * T.int64(16) + k_1)    # <-- reduction axis
                        T.reads(matmul_intermediate[v_i0, v_i1], lv88[v_i0, v_k], p_m_transformer_h_0_mlp_c_fc_weight[v_k, v_i1])    # <-- buffer regions read
                        T.writes(matmul_intermediate[v_i0, v_i1])    # <-- buffer region written
                        T.sblock_attr({"meta_schedule.tiling_structure": "SSRSRS"})
                        matmul_intermediate[v_i0, v_i1] = matmul_intermediate[v_i0, v_i1] + lv88[v_i0, v_k] * p_m_transformer_h_0_mlp_c_fc_weight[v_k, v_i1]
            for ax0 in range(T.int64(64)):    # <-- loop
                for ax1_fused in T.vectorized(T.int64(48)):    # <-- vectorized loop -> SIMD instructions
                    with T.sblock("T_add"):    # <-- block: one unit of computation
                        v_ax0 = T.axis.spatial(T.int64(128), i0_0_i1_0_i0_1_fused_fused % T.int64(2) * T.int64(64) + ax0)    # <-- spatial axis
                        v_ax1 = T.axis.spatial(T.int64(3072), i0_0_i1_0_i0_1_fused_fused // T.int64(2) * T.int64(96) + i1_1 * T.int64(48) + ax1_fused)    # <-- spatial axis
                        T.reads(p_m_transformer_h_0_mlp_c_fc_bias[v_ax1], matmul_intermediate[v_ax0, v_ax1])    # <-- buffer regions read
                        T.writes(T_add_intermediate[v_ax0, v_ax1])    # <-- buffer region written
                        T_add_intermediate[v_ax0, v_ax1] = p_m_transformer_h_0_mlp_c_fc_bias[v_ax1] + matmul_intermediate[v_ax0, v_ax1]