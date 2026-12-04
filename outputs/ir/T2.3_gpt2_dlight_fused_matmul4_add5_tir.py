# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis

@T.prim_func(private=True, s_tir=True)
def main(lv88: T.Buffer((T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_mlp_c_fc_weight: T.Buffer((T.int64(768), T.int64(3072)), "float32"), p_m_transformer_h_0_mlp_c_fc_bias: T.Buffer((T.int64(3072),), "float32"), T_add_intermediate: T.Buffer((T.int64(128), T.int64(3072)), "float32")):
    T.func_attr({"tirx.is_scheduled": True, "tirx.noalias": True})
    # with T.sblock("root"):
    matmul_intermediate = T.sblock_alloc_buffer((T.int64(128), T.int64(3072)))
    for ax0_ax1_fused in T.parallel(T.int64(393216)):
        for ax0, ax1, ax2_0 in T.grid(T.int64(1), T.int64(1), T.int64(48)):
            for ax2_1 in T.serial(T.int64(16), annotations={"pragma_auto_unroll_max_step": 16, "pragma_unroll_explicit": 1}):
                with T.sblock("matmul"):
                    v0 = T.axis.spatial(T.int64(128), ax0_ax1_fused // T.int64(3072) + ax0)
                    v1 = T.axis.spatial(T.int64(3072), ax0_ax1_fused % T.int64(3072) + ax1)
                    v2 = T.axis.reduce(T.int64(768), ax2_0 * T.int64(16) + ax2_1)
                    T.reads(lv88[v0, v2], p_m_transformer_h_0_mlp_c_fc_weight[v2, v1])
                    T.writes(matmul_intermediate[v0, v1])
                    with T.init():
                        matmul_intermediate[v0, v1] = T.float32(0.0)
                    matmul_intermediate[v0, v1] = matmul_intermediate[v0, v1] + lv88[v0, v2] * p_m_transformer_h_0_mlp_c_fc_weight[v2, v1]
        with T.sblock("T_add"):
            v0 = T.axis.spatial(T.int64(128), ax0_ax1_fused // T.int64(3072))
            v1 = T.axis.spatial(T.int64(3072), ax0_ax1_fused % T.int64(3072))
            T.reads(p_m_transformer_h_0_mlp_c_fc_bias[v1], matmul_intermediate[v0, v1])
            T.writes(T_add_intermediate[v0, v1])
            T_add_intermediate[v0, v1] = p_m_transformer_h_0_mlp_c_fc_bias[v1] + matmul_intermediate[v0, v1]