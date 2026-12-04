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