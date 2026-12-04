# from tvm.script import ir as I
# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis
# from tvm.script import relax as R

@I.ir_module
class Module:
    @T.prim_func(private=True, s_tir=True)
    def broadcast_to(lv7: T.Buffer((T.int64(1), T.int64(128)), "int64"), T_broadcast_to: T.Buffer((T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv7[v_ax0, v_ax1])
                T.writes(T_broadcast_to[v_ax0, v_ax1])
                T_broadcast_to[v_ax0, v_ax1] = lv7[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def cast2(lv1: T.Buffer((T.int64(1), T.int64(128)), "int64"), compute: T.Buffer((T.int64(1), T.int64(128)), "bool")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("compute"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(lv1[v_i0, v_i1])
                T.writes(compute[v_i0, v_i1])
                compute[v_i0, v_i1] = T.Cast("bool", lv1[v_i0, v_i1])

    @T.prim_func(private=True, s_tir=True)
    def fused_add_expand_dims(lv5: T.Buffer((T.int64(128),), "int64"), expand_dims_intermediate: T.Buffer((T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_add_intermediate = T.sblock_alloc_buffer((T.int64(128),), "int64")
        for ax0 in range(T.int64(128)):
            with T.sblock("T_add"):
                v_ax0 = T.axis.spatial(T.int64(128), ax0)
                T.reads(lv5[v_ax0])
                T.writes(T_add_intermediate[v_ax0])
                T_add_intermediate[v_ax0] = lv5[v_ax0]
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("expand_dims"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(T_add_intermediate[v_i1])
                T.writes(expand_dims_intermediate[v_i0, v_i1])
                expand_dims_intermediate[v_i0, v_i1] = T_add_intermediate[v_i1]

    @T.prim_func(private=True, s_tir=True)
    def fused_add_expand_dims_expand_dims4_expand_dims5(lv23: T.Buffer((T.int64(128),), "int64"), expand_dims_intermediate_1_2: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_add_intermediate = T.sblock_alloc_buffer((T.int64(128),), "int64")
        expand_dims_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128)), "int64")
        expand_dims_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128)), "int64")
        for ax0 in range(T.int64(128)):
            with T.sblock("T_add"):
                v_ax0 = T.axis.spatial(T.int64(128), ax0)
                T.reads(lv23[v_ax0])
                T.writes(T_add_intermediate[v_ax0])
                T_add_intermediate[v_ax0] = lv23[v_ax0]
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("expand_dims"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(T_add_intermediate[v_i1])
                T.writes(expand_dims_intermediate[v_i0, v_i1])
                expand_dims_intermediate[v_i0, v_i1] = T_add_intermediate[v_i1]
        for i0, i1, i2 in T.grid(T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("expand_dims1"):
                v_i0, v_i1, v_i2 = T.axis.remap("SSS", [i0, i1, i2])
                T.reads(expand_dims_intermediate[v_i0, v_i2])
                T.writes(expand_dims_intermediate_1[v_i0, v_i1, v_i2])
                expand_dims_intermediate_1[v_i0, v_i1, v_i2] = expand_dims_intermediate[v_i0, v_i2]
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("expand_dims2"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(expand_dims_intermediate_1[v_i0, v_i1, v_i2])
                T.writes(expand_dims_intermediate_1_2[v_i0, v_i1, v_i2, v_i3])
                expand_dims_intermediate_1_2[v_i0, v_i1, v_i2, v_i3] = expand_dims_intermediate_1[v_i0, v_i1, v_i2]

    @T.prim_func(private=True, s_tir=True)
    def fused_add_expand_dims_expand_dims4_expand_dims6(lv25: T.Buffer((T.int64(128),), "int64"), expand_dims_intermediate_1_2: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_add_intermediate = T.sblock_alloc_buffer((T.int64(128),), "int64")
        expand_dims_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128)), "int64")
        expand_dims_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128)), "int64")
        for ax0 in range(T.int64(128)):
            with T.sblock("T_add"):
                v_ax0 = T.axis.spatial(T.int64(128), ax0)
                T.reads(lv25[v_ax0])
                T.writes(T_add_intermediate[v_ax0])
                T_add_intermediate[v_ax0] = lv25[v_ax0]
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("expand_dims"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(T_add_intermediate[v_i1])
                T.writes(expand_dims_intermediate[v_i0, v_i1])
                expand_dims_intermediate[v_i0, v_i1] = T_add_intermediate[v_i1]
        for i0, i1, i2 in T.grid(T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("expand_dims1"):
                v_i0, v_i1, v_i2 = T.axis.remap("SSS", [i0, i1, i2])
                T.reads(expand_dims_intermediate[v_i0, v_i2])
                T.writes(expand_dims_intermediate_1[v_i0, v_i1, v_i2])
                expand_dims_intermediate_1[v_i0, v_i1, v_i2] = expand_dims_intermediate[v_i0, v_i2]
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("expand_dims2"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(expand_dims_intermediate_1[v_i0, v_i1, v_i3])
                T.writes(expand_dims_intermediate_1_2[v_i0, v_i1, v_i2, v_i3])
                expand_dims_intermediate_1_2[v_i0, v_i1, v_i2, v_i3] = expand_dims_intermediate_1[v_i0, v_i1, v_i3]

    @T.prim_func(private=True, s_tir=True)
    def fused_cast_reshape1(lv7: T.Buffer((T.int64(1), T.int64(128)), "int64"), T_reshape_intermediate: T.Buffer((T.int64(128),), "int32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        compute_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128)), "int32")
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("compute"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(lv7[v_i0, v_i1])
                T.writes(compute_intermediate[v_i0, v_i1])
                compute_intermediate[v_i0, v_i1] = T.Cast("int32", lv7[v_i0, v_i1])
        for ax0 in range(T.int64(128)):
            with T.sblock("T_reshape"):
                v_ax0 = T.axis.spatial(T.int64(128), ax0)
                T.reads(compute_intermediate[T.int64(0), v_ax0 % T.int64(128)])
                T.writes(T_reshape_intermediate[v_ax0])
                T_reshape_intermediate[v_ax0] = compute_intermediate[T.int64(0), v_ax0 % T.int64(128)]

    @T.prim_func(private=True, s_tir=True)
    def fused_expand_dims1_expand_dims2_expand_dims3(lv22: T.Buffer((T.int64(1),), "int64"), expand_dims_intermediate_1_2: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(1)), "int64")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        expand_dims_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(1)), "int64")
        expand_dims_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(1)), "int64")
        for i0, i1 in T.grid(T.int64(1), T.int64(1)):
            with T.sblock("expand_dims"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(lv22[v_i0])
                T.writes(expand_dims_intermediate[v_i0, v_i1])
                expand_dims_intermediate[v_i0, v_i1] = lv22[v_i0]
        for i0, i1, i2 in T.grid(T.int64(1), T.int64(1), T.int64(1)):
            with T.sblock("expand_dims1"):
                v_i0, v_i1, v_i2 = T.axis.remap("SSS", [i0, i1, i2])
                T.reads(expand_dims_intermediate[v_i0, v_i1])
                T.writes(expand_dims_intermediate_1[v_i0, v_i1, v_i2])
                expand_dims_intermediate_1[v_i0, v_i1, v_i2] = expand_dims_intermediate[v_i0, v_i1]
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(1)):
            with T.sblock("expand_dims2"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(expand_dims_intermediate_1[v_i0, v_i1, v_i2])
                T.writes(expand_dims_intermediate_1_2[v_i0, v_i1, v_i2, v_i3])
                expand_dims_intermediate_1_2[v_i0, v_i1, v_i2, v_i3] = expand_dims_intermediate_1[v_i0, v_i1, v_i2]

    @T.prim_func(private=True, s_tir=True)
    def fused_full_less_equal_bitwise_and_cast3_cast4_equal_bitwise_and1_broadcast_to1_full1_where(lv38: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64"), lv37: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64"), lv41: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "bool"), lv42: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "bool"), lv47: T.Buffer((), "float32"), T_where_intermediate: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_full_intermediate = T.sblock_alloc_buffer((), "bool")
        T_less_equal_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")
        T_bitwise_and_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")
        compute_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int8")
        compute_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int8")
        T_equal_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")
        T_bitwise_and_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")
        T_broadcast_to_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")
        T_full_intermediate_1 = T.sblock_alloc_buffer(())
        with T.sblock("T_full"):
            vi = T.axis.spatial(1, T.int64(0))
            T.reads()
            T.writes(T_full_intermediate[()])
            T_full_intermediate[()] = T.bool(True)
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_less_equal"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv38[v_ax0, v_ax1, T.int64(0), v_ax3], lv37[v_ax0, v_ax1, v_ax2, T.int64(0)])
                T.writes(T_less_equal_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_less_equal_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = lv38[v_ax0, v_ax1, T.int64(0), v_ax3] <= lv37[v_ax0, v_ax1, v_ax2, T.int64(0)]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_bitwise_and"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_full_intermediate[()], T_less_equal_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_bitwise_and_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_bitwise_and_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T.bitwise_and(T_full_intermediate[()], T_less_equal_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("compute"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(lv41[v_i0, v_i1, v_i2, v_i3])
                T.writes(compute_intermediate[v_i0, v_i1, v_i2, v_i3])
                compute_intermediate[v_i0, v_i1, v_i2, v_i3] = T.Cast("int8", lv41[v_i0, v_i1, v_i2, v_i3])
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("compute1"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(lv42[v_i0, v_i1, v_i2, v_i3])
                T.writes(compute_intermediate_1[v_i0, v_i1, v_i2, v_i3])
                compute_intermediate_1[v_i0, v_i1, v_i2, v_i3] = T.Cast("int8", lv42[v_i0, v_i1, v_i2, v_i3])
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_equal"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(compute_intermediate[v_ax0, v_ax1, v_ax2, T.int64(0)], compute_intermediate_1[v_ax0, v_ax1, T.int64(0), v_ax3])
                T.writes(T_equal_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_equal_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = compute_intermediate[v_ax0, v_ax1, v_ax2, T.int64(0)] == compute_intermediate_1[v_ax0, v_ax1, T.int64(0), v_ax3]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_bitwise_and1"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_bitwise_and_intermediate[v_ax0, v_ax1, v_ax2, v_ax3], T_equal_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_bitwise_and_intermediate_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T_bitwise_and_intermediate_1[v_ax0, v_ax1, v_ax2, v_ax3] = T.bitwise_and(T_bitwise_and_intermediate[v_ax0, v_ax1, v_ax2, v_ax3], T_equal_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_bitwise_and_intermediate_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_bitwise_and_intermediate_1[v_ax0, v_ax1, v_ax2, v_ax3]
        with T.sblock("T_full1"):
            vi = T.axis.spatial(1, T.int64(0))
            T.reads()
            T.writes(T_full_intermediate_1[()])
            T_full_intermediate_1[()] = T.float32(0.0)
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_where"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3], T_full_intermediate_1[()], lv47[()])
                T.writes(T_where_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_where_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T.Select(T.int64(0) < T.Cast("int64", T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3]), T_full_intermediate_1[()], lv47[()])

    @T.prim_func(private=True, s_tir=True)
    def fused_matmul3_add4(lv82: T.Buffer((T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_attn_c_proj_weight: T.Buffer((T.int64(768), T.int64(768)), "float32"), p_m_transformer_h_0_attn_c_proj_bias: T.Buffer((T.int64(768),), "float32"), T_add_intermediate: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        matmul_intermediate = T.sblock_alloc_buffer((T.int64(128), T.int64(768)))
        for i0, i1, k in T.grid(T.int64(128), T.int64(768), T.int64(768)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv82[v_i0, v_k], p_m_transformer_h_0_attn_c_proj_weight[v_k, v_i1])
                T.writes(matmul_intermediate[v_i0, v_i1])
                with T.init():
                    matmul_intermediate[v_i0, v_i1] = T.float32(0.0)
                matmul_intermediate[v_i0, v_i1] = matmul_intermediate[v_i0, v_i1] + lv82[v_i0, v_k] * p_m_transformer_h_0_attn_c_proj_weight[v_k, v_i1]
        for ax0, ax1 in T.grid(T.int64(128), T.int64(768)):
            with T.sblock("T_add"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_transformer_h_0_attn_c_proj_bias[v_ax1], matmul_intermediate[v_ax0, v_ax1])
                T.writes(T_add_intermediate[v_ax0, v_ax1])
                T_add_intermediate[v_ax0, v_ax1] = p_m_transformer_h_0_attn_c_proj_bias[v_ax1] + matmul_intermediate[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def fused_matmul4_add5(lv88: T.Buffer((T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_mlp_c_fc_weight: T.Buffer((T.int64(768), T.int64(3072)), "float32"), p_m_transformer_h_0_mlp_c_fc_bias: T.Buffer((T.int64(3072),), "float32"), T_add_intermediate: T.Buffer((T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        matmul_intermediate = T.sblock_alloc_buffer((T.int64(128), T.int64(3072)))
        for i0, i1, k in T.grid(T.int64(128), T.int64(3072), T.int64(768)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv88[v_i0, v_k], p_m_transformer_h_0_mlp_c_fc_weight[v_k, v_i1])
                T.writes(matmul_intermediate[v_i0, v_i1])
                with T.init():
                    matmul_intermediate[v_i0, v_i1] = T.float32(0.0)
                matmul_intermediate[v_i0, v_i1] = matmul_intermediate[v_i0, v_i1] + lv88[v_i0, v_k] * p_m_transformer_h_0_mlp_c_fc_weight[v_k, v_i1]
        for ax0, ax1 in T.grid(T.int64(128), T.int64(3072)):
            with T.sblock("T_add"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_transformer_h_0_mlp_c_fc_bias[v_ax1], matmul_intermediate[v_ax0, v_ax1])
                T.writes(T_add_intermediate[v_ax0, v_ax1])
                T_add_intermediate[v_ax0, v_ax1] = p_m_transformer_h_0_mlp_c_fc_bias[v_ax1] + matmul_intermediate[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def fused_matmul5_add4(lv100: T.Buffer((T.int64(128), T.int64(3072)), "float32"), p_m_transformer_h_0_mlp_c_proj_weight: T.Buffer((T.int64(3072), T.int64(768)), "float32"), p_m_transformer_h_0_mlp_c_proj_bias: T.Buffer((T.int64(768),), "float32"), T_add_intermediate: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        matmul_intermediate = T.sblock_alloc_buffer((T.int64(128), T.int64(768)))
        for i0, i1, k in T.grid(T.int64(128), T.int64(768), T.int64(3072)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv100[v_i0, v_k], p_m_transformer_h_0_mlp_c_proj_weight[v_k, v_i1])
                T.writes(matmul_intermediate[v_i0, v_i1])
                with T.init():
                    matmul_intermediate[v_i0, v_i1] = T.float32(0.0)
                matmul_intermediate[v_i0, v_i1] = matmul_intermediate[v_i0, v_i1] + lv100[v_i0, v_k] * p_m_transformer_h_0_mlp_c_proj_weight[v_k, v_i1]
        for ax0, ax1 in T.grid(T.int64(128), T.int64(768)):
            with T.sblock("T_add"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_transformer_h_0_mlp_c_proj_bias[v_ax1], matmul_intermediate[v_ax0, v_ax1])
                T.writes(T_add_intermediate[v_ax0, v_ax1])
                T_add_intermediate[v_ax0, v_ax1] = p_m_transformer_h_0_mlp_c_proj_bias[v_ax1] + matmul_intermediate[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def fused_matmul_add2(lv50: T.Buffer((T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_attn_c_attn_weight: T.Buffer((T.int64(768), T.int64(2304)), "float32"), p_m_transformer_h_0_attn_c_attn_bias: T.Buffer((T.int64(2304),), "float32"), T_add_intermediate: T.Buffer((T.int64(128), T.int64(2304)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        matmul_intermediate = T.sblock_alloc_buffer((T.int64(128), T.int64(2304)))
        for i0, i1, k in T.grid(T.int64(128), T.int64(2304), T.int64(768)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv50[v_i0, v_k], p_m_transformer_h_0_attn_c_attn_weight[v_k, v_i1])
                T.writes(matmul_intermediate[v_i0, v_i1])
                with T.init():
                    matmul_intermediate[v_i0, v_i1] = T.float32(0.0)
                matmul_intermediate[v_i0, v_i1] = matmul_intermediate[v_i0, v_i1] + lv50[v_i0, v_k] * p_m_transformer_h_0_attn_c_attn_weight[v_k, v_i1]
        for ax0, ax1 in T.grid(T.int64(128), T.int64(2304)):
            with T.sblock("T_add"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_transformer_h_0_attn_c_attn_bias[v_ax1], matmul_intermediate[v_ax0, v_ax1])
                T.writes(T_add_intermediate[v_ax0, v_ax1])
                T_add_intermediate[v_ax0, v_ax1] = p_m_transformer_h_0_attn_c_attn_bias[v_ax1] + matmul_intermediate[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape10_transpose2_reshape11_reshape3(lv78: T.Buffer((T.int64(12), T.int64(128), T.int64(64)), "float32"), T_reshape_intermediate_1_2: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)))
        T_transpose_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(12), T.int64(64)))
        T_reshape_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(768)))
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(64)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv78[((v_ax3 // T.int64(64) + v_ax2) // T.int64(128) + v_ax1) % T.int64(12), (v_ax3 // T.int64(64) + v_ax2) % T.int64(128), v_ax3 % T.int64(64)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = lv78[((v_ax3 // T.int64(64) + v_ax2) // T.int64(128) + v_ax1) % T.int64(12), (v_ax3 // T.int64(64) + v_ax2) % T.int64(128), v_ax3 % T.int64(64)]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(128), T.int64(12), T.int64(64)):
            with T.sblock("T_transpose"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_reshape_intermediate[v_ax0, v_ax2, v_ax1, v_ax3])
                T.writes(T_transpose_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_transpose_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_reshape_intermediate[v_ax0, v_ax2, v_ax1, v_ax3]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_reshape1"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_transpose_intermediate[T.int64(0), (v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768) // T.int64(64), v_ax2 % T.int64(64)])
                T.writes(T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2] = T_transpose_intermediate[T.int64(0), (v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768) // T.int64(64), v_ax2 % T.int64(64)]
        for ax0, ax1 in T.grid(T.int64(128), T.int64(768)):
            with T.sblock("T_reshape2"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(T_reshape_intermediate_1[T.int64(0), (v_ax1 // T.int64(768) + v_ax0) % T.int64(128), v_ax1 % T.int64(768)])
                T.writes(T_reshape_intermediate_1_2[v_ax0, v_ax1])
                T_reshape_intermediate_1_2[v_ax0, v_ax1] = T_reshape_intermediate_1[T.int64(0), (v_ax1 // T.int64(768) + v_ax0) % T.int64(128), v_ax1 % T.int64(768)]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13(lv90: T.Buffer((T.int64(128), T.int64(3072)), "float32"), T_reshape_intermediate_1: T.Buffer((T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(3072)))
        T_multiply_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(3072)))
        T_power_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(3072)))
        T_multiply_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(3072)))
        T_add_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(3072)))
        T_multiply_intermediate_1_2 = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(3072)))
        compute_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(3072)))
        T_add_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(3072)))
        T_multiply_intermediate_1_2_3 = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(3072)))
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv90[(v_ax2 // T.int64(3072) + v_ax1) % T.int64(128), v_ax2 % T.int64(3072)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2] = lv90[(v_ax2 // T.int64(3072) + v_ax1) % T.int64(128), v_ax2 % T.int64(3072)]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_multiply"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T.writes(T_multiply_intermediate[v_ax0, v_ax1, v_ax2])
                T_multiply_intermediate[v_ax0, v_ax1, v_ax2] = T_reshape_intermediate[v_ax0, v_ax1, v_ax2] * T.float32(0.5)
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_power"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T.writes(T_power_intermediate[v_ax0, v_ax1, v_ax2])
                T_power_intermediate[v_ax0, v_ax1, v_ax2] = T.pow(T_reshape_intermediate[v_ax0, v_ax1, v_ax2], T.float32(3.0))
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_multiply1"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_power_intermediate[v_ax0, v_ax1, v_ax2])
                T.writes(T_multiply_intermediate_1[v_ax0, v_ax1, v_ax2])
                T_multiply_intermediate_1[v_ax0, v_ax1, v_ax2] = T_power_intermediate[v_ax0, v_ax1, v_ax2] * T.float32(0.044714998453855515)
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_reshape_intermediate[v_ax0, v_ax1, v_ax2], T_multiply_intermediate_1[v_ax0, v_ax1, v_ax2])
                T.writes(T_add_intermediate[v_ax0, v_ax1, v_ax2])
                T_add_intermediate[v_ax0, v_ax1, v_ax2] = T_reshape_intermediate[v_ax0, v_ax1, v_ax2] + T_multiply_intermediate_1[v_ax0, v_ax1, v_ax2]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_multiply2"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_add_intermediate[v_ax0, v_ax1, v_ax2])
                T.writes(T_multiply_intermediate_1_2[v_ax0, v_ax1, v_ax2])
                T_multiply_intermediate_1_2[v_ax0, v_ax1, v_ax2] = T_add_intermediate[v_ax0, v_ax1, v_ax2] * T.float32(0.79788458347320557)
        for i0, i1, i2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("compute"):
                v_i0, v_i1, v_i2 = T.axis.remap("SSS", [i0, i1, i2])
                T.reads(T_multiply_intermediate_1_2[v_i0, v_i1, v_i2])
                T.writes(compute_intermediate[v_i0, v_i1, v_i2])
                compute_intermediate[v_i0, v_i1, v_i2] = T.tanh(T_multiply_intermediate_1_2[v_i0, v_i1, v_i2])
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_add1"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(compute_intermediate[v_ax0, v_ax1, v_ax2])
                T.writes(T_add_intermediate_1[v_ax0, v_ax1, v_ax2])
                T_add_intermediate_1[v_ax0, v_ax1, v_ax2] = compute_intermediate[v_ax0, v_ax1, v_ax2] + T.float32(1.0)
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_multiply3"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_multiply_intermediate[v_ax0, v_ax1, v_ax2], T_add_intermediate_1[v_ax0, v_ax1, v_ax2])
                T.writes(T_multiply_intermediate_1_2_3[v_ax0, v_ax1, v_ax2])
                T_multiply_intermediate_1_2_3[v_ax0, v_ax1, v_ax2] = T_multiply_intermediate[v_ax0, v_ax1, v_ax2] * T_add_intermediate_1[v_ax0, v_ax1, v_ax2]
        for ax0, ax1 in T.grid(T.int64(128), T.int64(3072)):
            with T.sblock("T_reshape1"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(T_multiply_intermediate_1_2_3[T.int64(0), (v_ax1 // T.int64(3072) + v_ax0) % T.int64(128), v_ax1 % T.int64(3072)])
                T.writes(T_reshape_intermediate_1[v_ax0, v_ax1])
                T_reshape_intermediate_1[v_ax0, v_ax1] = T_multiply_intermediate_1_2_3[T.int64(0), (v_ax1 // T.int64(3072) + v_ax0) % T.int64(128), v_ax1 % T.int64(3072)]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape14_reshape3(lv721: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_reshape_intermediate_1: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(768)))
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv721[T.int64(0), (v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2] = lv721[T.int64(0), (v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)]
        for ax0, ax1 in T.grid(T.int64(128), T.int64(768)):
            with T.sblock("T_reshape1"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(T_reshape_intermediate[T.int64(0), (v_ax1 // T.int64(768) + v_ax0) % T.int64(128), v_ax1 % T.int64(768)])
                T.writes(T_reshape_intermediate_1[v_ax0, v_ax1])
                T_reshape_intermediate_1[v_ax0, v_ax1] = T_reshape_intermediate[T.int64(0), (v_ax1 // T.int64(768) + v_ax0) % T.int64(128), v_ax1 % T.int64(768)]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape2_add1(lv84: T.Buffer((T.int64(128), T.int64(768)), "float32"), lv12: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_add_intermediate: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(768)))
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv84[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2] = lv84[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_reshape_intermediate[v_ax0, v_ax1, v_ax2], lv12[v_ax0, v_ax1, v_ax2])
                T.writes(T_add_intermediate[v_ax0, v_ax1, v_ax2])
                T_add_intermediate[v_ax0, v_ax1, v_ax2] = T_reshape_intermediate[v_ax0, v_ax1, v_ax2] + lv12[v_ax0, v_ax1, v_ax2]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape2_add11(lv102: T.Buffer((T.int64(128), T.int64(768)), "float32"), lv86: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_add_intermediate: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(768)))
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv102[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2] = lv102[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv86[v_ax0, v_ax1, v_ax2], T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T.writes(T_add_intermediate[v_ax0, v_ax1, v_ax2])
                T_add_intermediate[v_ax0, v_ax1, v_ax2] = lv86[v_ax0, v_ax1, v_ax2] + T_reshape_intermediate[v_ax0, v_ax1, v_ax2]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape2_reshape2_add1(lv3: T.Buffer((T.int64(128), T.int64(768)), "float32"), lv10: T.Buffer((T.int64(128), T.int64(768)), "float32"), T_add_intermediate: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(768)))
        T_reshape_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(768)))
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv3[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2] = lv3[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_reshape1"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv10[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)])
                T.writes(T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2] = lv10[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_reshape_intermediate[v_ax0, v_ax1, v_ax2], T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2])
                T.writes(T_add_intermediate[v_ax0, v_ax1, v_ax2])
                T_add_intermediate[v_ax0, v_ax1, v_ax2] = T_reshape_intermediate[v_ax0, v_ax1, v_ax2] + T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape4_split(lv52: T.Buffer((T.int64(128), T.int64(2304)), "float32"), T_split_intermediate: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_split_intermediate_1: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_split_intermediate_1_2: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(2304)))
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(2304)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv52[(v_ax2 // T.int64(2304) + v_ax1) % T.int64(128), v_ax2 % T.int64(2304)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2] = lv52[(v_ax2 // T.int64(2304) + v_ax1) % T.int64(128), v_ax2 % T.int64(2304)]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_split"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_reshape_intermediate[v_ax0, v_ax1, v_ax2])
                T.writes(T_split_intermediate[v_ax0, v_ax1, v_ax2])
                T_split_intermediate[v_ax0, v_ax1, v_ax2] = T_reshape_intermediate[v_ax0, v_ax1, v_ax2]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_split_1"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_reshape_intermediate[v_ax0, v_ax1, v_ax2 + T.int64(768)])
                T.writes(T_split_intermediate_1[v_ax0, v_ax1, v_ax2])
                T_split_intermediate_1[v_ax0, v_ax1, v_ax2] = T_reshape_intermediate[v_ax0, v_ax1, v_ax2 + T.int64(768)]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_split_2"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_reshape_intermediate[v_ax0, v_ax1, v_ax2 + T.int64(1536)])
                T.writes(T_split_intermediate_1_2[v_ax0, v_ax1, v_ax2])
                T_split_intermediate_1_2[v_ax0, v_ax1, v_ax2] = T_reshape_intermediate[v_ax0, v_ax1, v_ax2 + T.int64(1536)]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape5_transpose_broadcast_to2_reshape6(lv54_0: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_reshape_intermediate_1: T.Buffer((T.int64(12), T.int64(128), T.int64(64)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(12), T.int64(64)))
        T_transpose_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)))
        T_broadcast_to_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)))
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(128), T.int64(12), T.int64(64)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv54_0[T.int64(0), ((v_ax2 * T.int64(64) + v_ax3) // T.int64(768) + v_ax1) % T.int64(128), (v_ax2 * T.int64(64) + v_ax3) % T.int64(768)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = lv54_0[T.int64(0), ((v_ax2 * T.int64(64) + v_ax3) // T.int64(768) + v_ax1) % T.int64(128), (v_ax2 * T.int64(64) + v_ax3) % T.int64(768)]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(64)):
            with T.sblock("T_transpose"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_reshape_intermediate[v_ax0, v_ax2, v_ax1, v_ax3])
                T.writes(T_transpose_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_transpose_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_reshape_intermediate[v_ax0, v_ax2, v_ax1, v_ax3]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(64)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_transpose_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_transpose_intermediate[v_ax0, v_ax1, v_ax2, v_ax3]
        for ax0, ax1, ax2 in T.grid(T.int64(12), T.int64(128), T.int64(64)):
            with T.sblock("T_reshape1"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_broadcast_to_intermediate[T.int64(0), ((v_ax2 // T.int64(64) + v_ax1) // T.int64(128) + v_ax0) % T.int64(12), (v_ax2 // T.int64(64) + v_ax1) % T.int64(128), v_ax2 % T.int64(64)])
                T.writes(T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2] = T_broadcast_to_intermediate[T.int64(0), ((v_ax2 // T.int64(64) + v_ax1) // T.int64(128) + v_ax0) % T.int64(12), (v_ax2 // T.int64(64) + v_ax1) % T.int64(128), v_ax2 % T.int64(64)]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape5_transpose_transpose1_broadcast_to3_reshape7(lv54_1: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_reshape_intermediate_1: T.Buffer((T.int64(12), T.int64(64), T.int64(128)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128), T.int64(12), T.int64(64)))
        T_transpose_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)))
        T_transpose_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(64), T.int64(128)))
        T_broadcast_to_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(64), T.int64(128)))
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(128), T.int64(12), T.int64(64)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv54_1[T.int64(0), ((v_ax2 * T.int64(64) + v_ax3) // T.int64(768) + v_ax1) % T.int64(128), (v_ax2 * T.int64(64) + v_ax3) % T.int64(768)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = lv54_1[T.int64(0), ((v_ax2 * T.int64(64) + v_ax3) // T.int64(768) + v_ax1) % T.int64(128), (v_ax2 * T.int64(64) + v_ax3) % T.int64(768)]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(64)):
            with T.sblock("T_transpose"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_reshape_intermediate[v_ax0, v_ax2, v_ax1, v_ax3])
                T.writes(T_transpose_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_transpose_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_reshape_intermediate[v_ax0, v_ax2, v_ax1, v_ax3]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(64), T.int64(128)):
            with T.sblock("T_transpose1"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_transpose_intermediate[v_ax0, v_ax1, v_ax3, v_ax2])
                T.writes(T_transpose_intermediate_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T_transpose_intermediate_1[v_ax0, v_ax1, v_ax2, v_ax3] = T_transpose_intermediate[v_ax0, v_ax1, v_ax3, v_ax2]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(64), T.int64(128)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_transpose_intermediate_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_transpose_intermediate_1[v_ax0, v_ax1, v_ax2, v_ax3]
        for ax0, ax1, ax2 in T.grid(T.int64(12), T.int64(64), T.int64(128)):
            with T.sblock("T_reshape1"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(T_broadcast_to_intermediate[T.int64(0), ((v_ax2 // T.int64(128) + v_ax1) // T.int64(64) + v_ax0) % T.int64(12), (v_ax2 // T.int64(128) + v_ax1) % T.int64(64), v_ax2 % T.int64(128)])
                T.writes(T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2])
                T_reshape_intermediate_1[v_ax0, v_ax1, v_ax2] = T_broadcast_to_intermediate[T.int64(0), ((v_ax2 // T.int64(128) + v_ax1) // T.int64(64) + v_ax0) % T.int64(12), (v_ax2 // T.int64(128) + v_ax1) % T.int64(64), v_ax2 % T.int64(128)]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape8_multiply_add3(lv69: T.Buffer((T.int64(12), T.int64(128), T.int64(128)), "float32"), lv48: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "float32"), T_add_intermediate: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)))
        T_multiply_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)))
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv69[((v_ax3 // T.int64(128) + v_ax2) // T.int64(128) + v_ax1) % T.int64(12), (v_ax3 // T.int64(128) + v_ax2) % T.int64(128), v_ax3 % T.int64(128)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = lv69[((v_ax3 // T.int64(128) + v_ax2) // T.int64(128) + v_ax1) % T.int64(12), (v_ax3 // T.int64(128) + v_ax2) % T.int64(128), v_ax3 % T.int64(128)]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_multiply"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_multiply_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_multiply_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_reshape_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] * T.float32(0.125)
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_multiply_intermediate[v_ax0, v_ax1, v_ax2, v_ax3], lv48[v_ax0, T.int64(0), v_ax2, v_ax3])
                T.writes(T_add_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_add_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_multiply_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] + lv48[v_ax0, T.int64(0), v_ax2, v_ax3]

    @T.prim_func(private=True, s_tir=True)
    def fused_reshape_cast_reshape1(input_ids: T.Buffer((T.int64(1), T.int64(128)), "int64"), T_reshape_intermediate_1: T.Buffer((T.int64(128),), "int32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_reshape_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128)), "int64")
        compute_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128)), "int32")
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(input_ids[T.int64(0), v_ax1 % T.int64(128)])
                T.writes(T_reshape_intermediate[v_ax0, v_ax1])
                T_reshape_intermediate[v_ax0, v_ax1] = input_ids[T.int64(0), v_ax1 % T.int64(128)]
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("compute"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(T_reshape_intermediate[v_i0, v_i1])
                T.writes(compute_intermediate[v_i0, v_i1])
                compute_intermediate[v_i0, v_i1] = T.Cast("int32", T_reshape_intermediate[v_i0, v_i1])
        for ax0 in range(T.int64(128)):
            with T.sblock("T_reshape1"):
                v_ax0 = T.axis.spatial(T.int64(128), ax0)
                T.reads(compute_intermediate[T.int64(0), v_ax0 % T.int64(128)])
                T.writes(T_reshape_intermediate_1[v_ax0])
                T_reshape_intermediate_1[v_ax0] = compute_intermediate[T.int64(0), v_ax0 % T.int64(128)]

    @T.prim_func(private=True, s_tir=True)
    def fused_softmax_broadcast_to4(lv72: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32"), T_broadcast_to_intermediate: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_softmax_maxelem = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128)))
        T_softmax_exp = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)))
        T_softmax_expsum = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128)))
        T_softmax_norm_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)))
        for i0, i1, i2, k in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_softmax_maxelem"):
                v_i0, v_i1, v_i2, v_k = T.axis.remap("SSSR", [i0, i1, i2, k])
                T.reads(lv72[v_i0, v_i1, v_i2, v_k])
                T.writes(T_softmax_maxelem[v_i0, v_i1, v_i2])
                with T.init():
                    T_softmax_maxelem[v_i0, v_i1, v_i2] = T.float32(-340282346638528859811704183484516925440.0)
                T_softmax_maxelem[v_i0, v_i1, v_i2] = T.max(T_softmax_maxelem[v_i0, v_i1, v_i2], lv72[v_i0, v_i1, v_i2, v_k])
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_softmax_exp"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(lv72[v_i0, v_i1, v_i2, v_i3], T_softmax_maxelem[v_i0, v_i1, v_i2])
                T.writes(T_softmax_exp[v_i0, v_i1, v_i2, v_i3])
                T_softmax_exp[v_i0, v_i1, v_i2, v_i3] = T.exp(lv72[v_i0, v_i1, v_i2, v_i3] - T_softmax_maxelem[v_i0, v_i1, v_i2])
        for i0, i1, i2, k in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_softmax_expsum"):
                v_i0, v_i1, v_i2, v_k = T.axis.remap("SSSR", [i0, i1, i2, k])
                T.reads(T_softmax_exp[v_i0, v_i1, v_i2, v_k])
                T.writes(T_softmax_expsum[v_i0, v_i1, v_i2])
                with T.init():
                    T_softmax_expsum[v_i0, v_i1, v_i2] = T.float32(0.0)
                T_softmax_expsum[v_i0, v_i1, v_i2] = T_softmax_expsum[v_i0, v_i1, v_i2] + T_softmax_exp[v_i0, v_i1, v_i2, v_k]
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_softmax_norm"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(T_softmax_exp[v_i0, v_i1, v_i2, v_i3], T_softmax_expsum[v_i0, v_i1, v_i2])
                T.writes(T_softmax_norm_intermediate[v_i0, v_i1, v_i2, v_i3])
                T.sblock_attr({"axis": 3})
                T_softmax_norm_intermediate[v_i0, v_i1, v_i2, v_i3] = T_softmax_exp[v_i0, v_i1, v_i2, v_i3] / T_softmax_expsum[v_i0, v_i1, v_i2]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(T_softmax_norm_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_softmax_norm_intermediate[v_ax0, v_ax1, v_ax2, v_ax3]

    @T.prim_func(private=True, s_tir=True)
    def fused_strided_slice_subtract_concatenate_strided_slice1_strided_slice2_subtract1_not_equal_cast1(lv7: T.Buffer((T.int64(1), T.int64(128)), "int64"), compute_intermediate: T.Buffer((T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"tirx.noalias": True})
        # with T.sblock("root"):
        T_strided_slice_with_axes_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(1)), "int64")
        T_subtract_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(1)), "int64")
        T_concat_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(129)), "int64")
        T_strided_slice_with_axes_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(128)), "int64")
        T_strided_slice_with_axes_intermediate_1_2 = T.sblock_alloc_buffer((T.int64(1), T.int64(128)), "int64")
        T_subtract_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(128)), "int64")
        T_not_equal_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(128)), "bool")
        for ax0, ax1 in T.grid(T.int64(1), T.int64(1)):
            with T.sblock("T_strided_slice_with_axes"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv7[v_ax0, v_ax1])
                T.writes(T_strided_slice_with_axes_intermediate[v_ax0, v_ax1])
                T_strided_slice_with_axes_intermediate[v_ax0, v_ax1] = lv7[v_ax0, v_ax1]
        for ax0, ax1 in T.grid(T.int64(1), T.int64(1)):
            with T.sblock("T_subtract"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(T_strided_slice_with_axes_intermediate[v_ax0, v_ax1])
                T.writes(T_subtract_intermediate[v_ax0, v_ax1])
                T_subtract_intermediate[v_ax0, v_ax1] = T_strided_slice_with_axes_intermediate[v_ax0, v_ax1] - T.int64(1)
        for ax0, ax1 in T.grid(T.int64(1), T.int64(129)):
            with T.sblock("T_concat"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv7[v_ax0, v_ax1 - T.int64(1)], T_subtract_intermediate[v_ax0, v_ax1])
                T.writes(T_concat_intermediate[v_ax0, v_ax1])
                T_concat_intermediate[v_ax0, v_ax1] = T.if_then_else(T.int64(1) <= v_ax1, lv7[v_ax0, v_ax1 - T.int64(1)], T_subtract_intermediate[v_ax0, v_ax1])
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_strided_slice_with_axes1"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(T_concat_intermediate[v_ax0, v_ax1])
                T.writes(T_strided_slice_with_axes_intermediate_1[v_ax0, v_ax1])
                T_strided_slice_with_axes_intermediate_1[v_ax0, v_ax1] = T_concat_intermediate[v_ax0, v_ax1]
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_strided_slice_with_axes2"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(T_concat_intermediate[v_ax0, v_ax1 + T.int64(1)])
                T.writes(T_strided_slice_with_axes_intermediate_1_2[v_ax0, v_ax1])
                T_strided_slice_with_axes_intermediate_1_2[v_ax0, v_ax1] = T_concat_intermediate[v_ax0, v_ax1 + T.int64(1)]
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_subtract1"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(T_strided_slice_with_axes_intermediate_1_2[v_ax0, v_ax1], T_strided_slice_with_axes_intermediate_1[v_ax0, v_ax1])
                T.writes(T_subtract_intermediate_1[v_ax0, v_ax1])
                T_subtract_intermediate_1[v_ax0, v_ax1] = T_strided_slice_with_axes_intermediate_1_2[v_ax0, v_ax1] - T_strided_slice_with_axes_intermediate_1[v_ax0, v_ax1]
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_not_equal"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(T_subtract_intermediate_1[v_ax0, v_ax1])
                T.writes(T_not_equal_intermediate[v_ax0, v_ax1])
                T_not_equal_intermediate[v_ax0, v_ax1] = T_subtract_intermediate_1[v_ax0, v_ax1] != T.int64(1)
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("compute"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(T_not_equal_intermediate[v_i0, v_i1])
                T.writes(compute_intermediate[v_i0, v_i1])
                compute_intermediate[v_i0, v_i1] = T.Cast("int64", T_not_equal_intermediate[v_i0, v_i1])

    @T.prim_func(private=True, s_tir=True)
    def index_tensor(lv21: T.Buffer((T.int64(1), T.int64(128)), "int64"), lv: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(1)), "int64"), lv1: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64"), advanced_index: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64")):
        T.func_attr({"op_pattern": 8, "tirx.noalias": True})
        # with T.sblock("root"):
        T_broadcast_to = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64")
        T_broadcast_to_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64")
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv[v_ax0, v_ax1, T.int64(0), v_ax3])
                T.writes(T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3] = lv[v_ax0, v_ax1, T.int64(0), v_ax3]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("T_broadcast_to_1"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv1[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3] = lv1[v_ax0, v_ax1, v_ax2, v_ax3]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("advanced_index"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv21[T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3]], T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(advanced_index[v_ax0, v_ax1, v_ax2, v_ax3])
                advanced_index[v_ax0, v_ax1, v_ax2, v_ax3] = lv21[T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3]]

    @T.prim_func(private=True, s_tir=True)
    def index_tensor1(lv21: T.Buffer((T.int64(1), T.int64(128)), "int64"), lv2: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(1)), "int64"), lv3: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64"), advanced_index: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 8, "tirx.noalias": True})
        # with T.sblock("root"):
        T_broadcast_to = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64")
        T_broadcast_to_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64")
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv2[v_ax0, v_ax1, v_ax2, T.int64(0)])
                T.writes(T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3] = lv2[v_ax0, v_ax1, v_ax2, T.int64(0)]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("T_broadcast_to_1"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv3[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3] = lv3[v_ax0, v_ax1, v_ax2, v_ax3]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("advanced_index"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv21[T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3]], T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(advanced_index[v_ax0, v_ax1, v_ax2, v_ax3])
                advanced_index[v_ax0, v_ax1, v_ax2, v_ax3] = lv21[T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3]]

    @T.prim_func(private=True, s_tir=True)
    def index_tensor2(lv20: T.Buffer((T.int64(1), T.int64(128)), "bool"), lv4: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(1)), "int64"), lv5: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64"), advanced_index: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "bool")):
        T.func_attr({"op_pattern": 8, "tirx.noalias": True})
        # with T.sblock("root"):
        T_broadcast_to = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64")
        T_broadcast_to_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64")
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv4[v_ax0, v_ax1, T.int64(0), v_ax3])
                T.writes(T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3] = lv4[v_ax0, v_ax1, T.int64(0), v_ax3]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("T_broadcast_to_1"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv5[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3] = lv5[v_ax0, v_ax1, v_ax2, v_ax3]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("advanced_index"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv20[T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3]], T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(advanced_index[v_ax0, v_ax1, v_ax2, v_ax3])
                advanced_index[v_ax0, v_ax1, v_ax2, v_ax3] = lv20[T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3]]

    @T.prim_func(private=True, s_tir=True)
    def index_tensor3(lv20: T.Buffer((T.int64(1), T.int64(128)), "bool"), lv6: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(1)), "int64"), lv7: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64"), advanced_index: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "bool")):
        T.func_attr({"op_pattern": 8, "tirx.noalias": True})
        # with T.sblock("root"):
        T_broadcast_to = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64")
        T_broadcast_to_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64")
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv6[v_ax0, v_ax1, v_ax2, T.int64(0)])
                T.writes(T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3] = lv6[v_ax0, v_ax1, v_ax2, T.int64(0)]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("T_broadcast_to_1"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv7[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3] = lv7[v_ax0, v_ax1, v_ax2, v_ax3]
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("advanced_index"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv20[T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3]], T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(advanced_index[v_ax0, v_ax1, v_ax2, v_ax3])
                advanced_index[v_ax0, v_ax1, v_ax2, v_ax3] = lv20[T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3], T_broadcast_to_1[v_ax0, v_ax1, v_ax2, v_ax3]]

    @T.prim_func(private=True, s_tir=True)
    def layer_norm(lv12: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_ln_1_weight: T.Buffer((T.int64(768),), "float32"), p_m_transformer_h_0_ln_1_bias: T.Buffer((T.int64(768),), "float32"), T_layer_norm: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        lv12_sum = T.sblock_alloc_buffer((T.int64(1), T.int64(128)))
        lv12_mean = T.sblock_alloc_buffer((T.int64(1), T.int64(128)))
        lv12_var_sum = T.sblock_alloc_buffer((T.int64(1), T.int64(128)))
        for ax0, ax1, k2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("lv12_sum"):
                v_ax0, v_ax1, v_k2 = T.axis.remap("SSR", [ax0, ax1, k2])
                T.reads(lv12[v_ax0, v_ax1, v_k2])
                T.writes(lv12_sum[v_ax0, v_ax1])
                with T.init():
                    lv12_sum[v_ax0, v_ax1] = T.float32(0.0)
                lv12_sum[v_ax0, v_ax1] = lv12_sum[v_ax0, v_ax1] + lv12[v_ax0, v_ax1, v_k2]
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("lv12_mean"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv12_sum[v_ax0, v_ax1])
                T.writes(lv12_mean[v_ax0, v_ax1])
                lv12_mean[v_ax0, v_ax1] = lv12_sum[v_ax0, v_ax1] / T.float32(768.0)
        for ax0, ax1, k2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("lv12_var_sum"):
                v_ax0, v_ax1, v_k2 = T.axis.remap("SSR", [ax0, ax1, k2])
                T.reads(lv12[v_ax0, v_ax1, v_k2], lv12_mean[v_ax0, v_ax1])
                T.writes(lv12_var_sum[v_ax0, v_ax1])
                with T.init():
                    lv12_var_sum[v_ax0, v_ax1] = T.float32(0.0)
                lv12_var_sum[v_ax0, v_ax1] = lv12_var_sum[v_ax0, v_ax1] + (lv12[v_ax0, v_ax1, v_k2] - lv12_mean[v_ax0, v_ax1]) * (lv12[v_ax0, v_ax1, v_k2] - lv12_mean[v_ax0, v_ax1])
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_layer_norm"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv12[v_ax0, v_ax1, v_ax2], lv12_mean[v_ax0, v_ax1], lv12_var_sum[v_ax0, v_ax1], p_m_transformer_h_0_ln_1_weight[v_ax2], p_m_transformer_h_0_ln_1_bias[v_ax2])
                T.writes(T_layer_norm[v_ax0, v_ax1, v_ax2])
                T_layer_norm[v_ax0, v_ax1, v_ax2] = (lv12[v_ax0, v_ax1, v_ax2] - lv12_mean[v_ax0, v_ax1]) * T.rsqrt(lv12_var_sum[v_ax0, v_ax1] / T.float32(768.0) + T.float32(1.0000000000000001e-05)) * p_m_transformer_h_0_ln_1_weight[v_ax2] + p_m_transformer_h_0_ln_1_bias[v_ax2]

    @T.prim_func(private=True, s_tir=True)
    def matmul1(lv66: T.Buffer((T.int64(12), T.int64(128), T.int64(64)), "float32"), lv68: T.Buffer((T.int64(12), T.int64(64), T.int64(128)), "float32"), matmul: T.Buffer((T.int64(12), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2, k in T.grid(T.int64(12), T.int64(128), T.int64(128), T.int64(64)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_i2, v_k = T.axis.remap("SSSR", [i0, i1, i2, k])
                T.reads(lv66[v_i0, v_i1, v_k], lv68[v_i0, v_k, v_i2])
                T.writes(matmul[v_i0, v_i1, v_i2])
                with T.init():
                    matmul[v_i0, v_i1, v_i2] = T.float32(0.0)
                matmul[v_i0, v_i1, v_i2] = matmul[v_i0, v_i1, v_i2] + lv66[v_i0, v_i1, v_k] * lv68[v_i0, v_k, v_i2]

    @T.prim_func(private=True, s_tir=True)
    def matmul2(lv75: T.Buffer((T.int64(12), T.int64(128), T.int64(128)), "float32"), lv77: T.Buffer((T.int64(12), T.int64(128), T.int64(64)), "float32"), matmul: T.Buffer((T.int64(12), T.int64(128), T.int64(64)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2, k in T.grid(T.int64(12), T.int64(128), T.int64(64), T.int64(128)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_i2, v_k = T.axis.remap("SSSR", [i0, i1, i2, k])
                T.reads(lv75[v_i0, v_i1, v_k], lv77[v_i0, v_k, v_i2])
                T.writes(matmul[v_i0, v_i1, v_i2])
                with T.init():
                    matmul[v_i0, v_i1, v_i2] = T.float32(0.0)
                matmul[v_i0, v_i1, v_i2] = matmul[v_i0, v_i1, v_i2] + lv75[v_i0, v_i1, v_k] * lv77[v_i0, v_k, v_i2]

    @T.prim_func(private=True, s_tir=True)
    def matmul6(lv724: T.Buffer((T.int64(128), T.int64(768)), "float32"), lv723: T.Buffer((T.int64(768), T.int64(50257)), "float32"), matmul: T.Buffer((T.int64(128), T.int64(50257)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, k in T.grid(T.int64(128), T.int64(50257), T.int64(768)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv724[v_i0, v_k], lv723[v_k, v_i1])
                T.writes(matmul[v_i0, v_i1])
                with T.init():
                    matmul[v_i0, v_i1] = T.float32(0.0)
                matmul[v_i0, v_i1] = matmul[v_i0, v_i1] + lv724[v_i0, v_k] * lv723[v_k, v_i1]

    @T.prim_func(private=True, s_tir=True)
    def reshape15(lv725: T.Buffer((T.int64(128), T.int64(50257)), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(128), T.int64(50257)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(50257)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv725[(v_ax2 // T.int64(50257) + v_ax1) % T.int64(128), v_ax2 % T.int64(50257)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2])
                T_reshape[v_ax0, v_ax1, v_ax2] = lv725[(v_ax2 // T.int64(50257) + v_ax1) % T.int64(128), v_ax2 % T.int64(50257)]

    @T.prim_func(private=True, s_tir=True)
    def reshape3(lv49: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_reshape: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(128), T.int64(768)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv49[T.int64(0), (v_ax1 // T.int64(768) + v_ax0) % T.int64(128), v_ax1 % T.int64(768)])
                T.writes(T_reshape[v_ax0, v_ax1])
                T_reshape[v_ax0, v_ax1] = lv49[T.int64(0), (v_ax1 // T.int64(768) + v_ax0) % T.int64(128), v_ax1 % T.int64(768)]

    @T.prim_func(private=True, s_tir=True)
    def reshape9(lv74: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32"), T_reshape: T.Buffer((T.int64(12), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv74[T.int64(0), ((v_ax2 // T.int64(128) + v_ax1) // T.int64(128) + v_ax0) % T.int64(12), (v_ax2 // T.int64(128) + v_ax1) % T.int64(128), v_ax2 % T.int64(128)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2])
                T_reshape[v_ax0, v_ax1, v_ax2] = lv74[T.int64(0), ((v_ax2 // T.int64(128) + v_ax1) // T.int64(128) + v_ax0) % T.int64(12), (v_ax2 // T.int64(128) + v_ax1) % T.int64(128), v_ax2 % T.int64(128)]

    @T.prim_func(private=True, s_tir=True)
    def take(p_m_lm_head_weight: T.Buffer((T.int64(50257), T.int64(768)), "float32"), lv2: T.Buffer((T.int64(128),), "int32"), T_take: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 8, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(128), T.int64(768)):
            with T.sblock("T_take"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_lm_head_weight[lv2[v_ax0], v_ax1], lv2[v_ax0])
                T.writes(T_take[v_ax0, v_ax1])
                T_take[v_ax0, v_ax1] = p_m_lm_head_weight[lv2[v_ax0], v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def take1(p_m_transformer_wpe_weight: T.Buffer((T.int64(1024), T.int64(768)), "float32"), lv9: T.Buffer((T.int64(128),), "int32"), T_take: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 8, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(128), T.int64(768)):
            with T.sblock("T_take"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_transformer_wpe_weight[lv9[v_ax0], v_ax1], lv9[v_ax0])
                T.writes(T_take[v_ax0, v_ax1])
                T_take[v_ax0, v_ax1] = p_m_transformer_wpe_weight[lv9[v_ax0], v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def transpose3(p_m_lm_head_weight: T.Buffer((T.int64(50257), T.int64(768)), "float32"), T_transpose: T.Buffer((T.int64(768), T.int64(50257)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(768), T.int64(50257)):
            with T.sblock("T_transpose"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_lm_head_weight[v_ax1, v_ax0])
                T.writes(T_transpose[v_ax0, v_ax1])
                T_transpose[v_ax0, v_ax1] = p_m_lm_head_weight[v_ax1, v_ax0]

    @R.function
    def main(input_ids: R.Tensor((1, 128), dtype="int64"), p_m_transformer_wte_weight: R.Tensor((50257, 768), dtype="float32"), p_m_transformer_wpe_weight: R.Tensor((1024, 768), dtype="float32"), p_m_transformer_h_0_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_0_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_0_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_0_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_0_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_0_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_0_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_1_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_1_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_1_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_1_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_1_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_1_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_2_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_2_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_2_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_2_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_2_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_2_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_3_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_3_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_3_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_3_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_3_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_3_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_4_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_4_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_4_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_4_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_4_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_4_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_5_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_5_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_5_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_5_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_5_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_5_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_6_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_6_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_6_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_6_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_6_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_6_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_7_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_7_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_7_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_7_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_7_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_7_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_8_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_8_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_8_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_8_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_8_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_8_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_9_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_9_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_9_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_9_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_9_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_9_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_10_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_10_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_10_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_10_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_10_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_10_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_11_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_11_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_11_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_11_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_11_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_11_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_ln_f_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_ln_f_bias: R.Tensor((768,), dtype="float32"), p_m_lm_head_weight: R.Tensor((50257, 768), dtype="float32")) -> R.Tuple(R.Tensor((1, 128, 50257), dtype="float32")):
        R.func_attr({"num_input": 1})
        cls = Module
        with R.dataflow():
            lv = R.call_tir(cls.fused_reshape_cast_reshape1, (input_ids,), out_sinfo=R.Tensor((128,), dtype="int32"))
            lv3 = R.call_tir(cls.take, (p_m_lm_head_weight, lv), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv1 = R.call_tir(cls.fused_add_expand_dims, (metadata["relax.expr.Constant"][0],), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv2 = R.call_tir(cls.fused_cast_reshape1, (lv1,), out_sinfo=R.Tensor((128,), dtype="int32"))
            lv10 = R.call_tir(cls.take1, (p_m_transformer_wpe_weight, lv2), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv3_1 = R.call_tir(cls.fused_reshape2_reshape2_add1, (lv3, lv10), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv4 = R.call_tir(cls.fused_strided_slice_subtract_concatenate_strided_slice1_strided_slice2_subtract1_not_equal_cast1, (lv1,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv1_1: R.Tensor((1, 128), dtype="int64") = R.cumsum(lv4, axis=-1, dtype="int64", exclusive=False)
            lv20 = R.call_tir(cls.cast2, (lv1_1,), out_sinfo=R.Tensor((1, 128), dtype="bool"))
            lv21 = R.call_tir(cls.broadcast_to, (lv1,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv5 = R.call_tir(cls.fused_add_expand_dims_expand_dims4_expand_dims5, (metadata["relax.expr.Constant"][1],), out_sinfo=R.Tensor((1, 1, 128, 1), dtype="int64"))
            lv6 = R.call_tir(cls.fused_add_expand_dims_expand_dims4_expand_dims6, (metadata["relax.expr.Constant"][2],), out_sinfo=R.Tensor((1, 1, 1, 128), dtype="int64"))
            lv7 = R.call_tir(cls.fused_expand_dims1_expand_dims2_expand_dims3, (metadata["relax.expr.Constant"][3],), out_sinfo=R.Tensor((1, 1, 1, 1), dtype="int64"))
            lv38 = R.call_tir(cls.index_tensor1, (lv21, lv7, lv6), out_sinfo=R.Tensor((1, 1, 1, 128), dtype="int64"))
            lv37 = R.call_tir(cls.index_tensor, (lv21, lv7, lv5), out_sinfo=R.Tensor((1, 1, 128, 1), dtype="int64"))
            lv41 = R.call_tir(cls.index_tensor2, (lv20, lv7, lv5), out_sinfo=R.Tensor((1, 1, 128, 1), dtype="bool"))
            lv42 = R.call_tir(cls.index_tensor3, (lv20, lv7, lv6), out_sinfo=R.Tensor((1, 1, 1, 128), dtype="bool"))
            lv8 = R.call_tir(cls.fused_full_less_equal_bitwise_and_cast3_cast4_equal_bitwise_and1_broadcast_to1_full1_where, (lv38, lv37, lv41, lv42, R.const(-340282346638528859811704183484516925440.0, "float32")), out_sinfo=R.Tensor((1, 1, 128, 128), dtype="float32"))
            lv49 = R.call_tir(cls.layer_norm, (lv3_1, p_m_transformer_h_0_ln_1_weight, p_m_transformer_h_0_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv50 = R.call_tir(cls.reshape3, (lv49,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv9 = R.call_tir(cls.fused_matmul_add2, (lv50, p_m_transformer_h_0_attn_c_attn_weight, p_m_transformer_h_0_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv10_1 = R.call_tir(cls.fused_reshape4_split, (lv9,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv11: R.Tensor((1, 128, 768), dtype="float32") = lv10_1[0]
            lv12 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv11,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv13: R.Tensor((1, 128, 768), dtype="float32") = lv10_1[1]
            lv14 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv13,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv15: R.Tensor((1, 128, 768), dtype="float32") = lv10_1[2]
            lv16 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv15,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv69 = R.call_tir(cls.matmul1, (lv12, lv14), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv17 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv69, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv18 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv17,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv75 = R.call_tir(cls.reshape9, (lv18,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv78 = R.call_tir(cls.matmul2, (lv75, lv16), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv19 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv78,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv20_1 = R.call_tir(cls.fused_matmul3_add4, (lv19, p_m_transformer_h_0_attn_c_proj_weight, p_m_transformer_h_0_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv21_1 = R.call_tir(cls.fused_reshape2_add1, (lv20_1, lv3_1), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv87 = R.call_tir(cls.layer_norm, (lv21_1, p_m_transformer_h_0_ln_2_weight, p_m_transformer_h_0_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv88 = R.call_tir(cls.reshape3, (lv87,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv22 = R.call_tir(cls.fused_matmul4_add5, (lv88, p_m_transformer_h_0_mlp_c_fc_weight, p_m_transformer_h_0_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv23 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv22,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv24 = R.call_tir(cls.fused_matmul5_add4, (lv23, p_m_transformer_h_0_mlp_c_proj_weight, p_m_transformer_h_0_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv25 = R.call_tir(cls.fused_reshape2_add11, (lv24, lv21_1), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv105 = R.call_tir(cls.layer_norm, (lv25, p_m_transformer_h_1_ln_1_weight, p_m_transformer_h_1_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv106 = R.call_tir(cls.reshape3, (lv105,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv26 = R.call_tir(cls.fused_matmul_add2, (lv106, p_m_transformer_h_1_attn_c_attn_weight, p_m_transformer_h_1_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv27 = R.call_tir(cls.fused_reshape4_split, (lv26,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv28: R.Tensor((1, 128, 768), dtype="float32") = lv27[0]
            lv29 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv28,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv30: R.Tensor((1, 128, 768), dtype="float32") = lv27[1]
            lv31 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv30,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv32: R.Tensor((1, 128, 768), dtype="float32") = lv27[2]
            lv33 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv32,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv125 = R.call_tir(cls.matmul1, (lv29, lv31), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv34 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv125, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv35 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv34,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv131 = R.call_tir(cls.reshape9, (lv35,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv134 = R.call_tir(cls.matmul2, (lv131, lv33), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv36 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv134,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv37_1 = R.call_tir(cls.fused_matmul3_add4, (lv36, p_m_transformer_h_1_attn_c_proj_weight, p_m_transformer_h_1_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv38_1 = R.call_tir(cls.fused_reshape2_add1, (lv37_1, lv25), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv143 = R.call_tir(cls.layer_norm, (lv38_1, p_m_transformer_h_1_ln_2_weight, p_m_transformer_h_1_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv144 = R.call_tir(cls.reshape3, (lv143,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv39 = R.call_tir(cls.fused_matmul4_add5, (lv144, p_m_transformer_h_1_mlp_c_fc_weight, p_m_transformer_h_1_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv40 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv39,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv41_1 = R.call_tir(cls.fused_matmul5_add4, (lv40, p_m_transformer_h_1_mlp_c_proj_weight, p_m_transformer_h_1_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv42_1 = R.call_tir(cls.fused_reshape2_add11, (lv41_1, lv38_1), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv161 = R.call_tir(cls.layer_norm, (lv42_1, p_m_transformer_h_2_ln_1_weight, p_m_transformer_h_2_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv162 = R.call_tir(cls.reshape3, (lv161,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv43 = R.call_tir(cls.fused_matmul_add2, (lv162, p_m_transformer_h_2_attn_c_attn_weight, p_m_transformer_h_2_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv44 = R.call_tir(cls.fused_reshape4_split, (lv43,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv45: R.Tensor((1, 128, 768), dtype="float32") = lv44[0]
            lv46 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv45,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv47: R.Tensor((1, 128, 768), dtype="float32") = lv44[1]
            lv48 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv47,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv49_1: R.Tensor((1, 128, 768), dtype="float32") = lv44[2]
            lv50_1 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv49_1,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv181 = R.call_tir(cls.matmul1, (lv46, lv48), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv51 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv181, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv52 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv51,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv187 = R.call_tir(cls.reshape9, (lv52,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv190 = R.call_tir(cls.matmul2, (lv187, lv50_1), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv53 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv190,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv54 = R.call_tir(cls.fused_matmul3_add4, (lv53, p_m_transformer_h_2_attn_c_proj_weight, p_m_transformer_h_2_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv55 = R.call_tir(cls.fused_reshape2_add1, (lv54, lv42_1), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv199 = R.call_tir(cls.layer_norm, (lv55, p_m_transformer_h_2_ln_2_weight, p_m_transformer_h_2_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv200 = R.call_tir(cls.reshape3, (lv199,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv56 = R.call_tir(cls.fused_matmul4_add5, (lv200, p_m_transformer_h_2_mlp_c_fc_weight, p_m_transformer_h_2_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv57 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv56,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv58 = R.call_tir(cls.fused_matmul5_add4, (lv57, p_m_transformer_h_2_mlp_c_proj_weight, p_m_transformer_h_2_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv59 = R.call_tir(cls.fused_reshape2_add11, (lv58, lv55), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv217 = R.call_tir(cls.layer_norm, (lv59, p_m_transformer_h_3_ln_1_weight, p_m_transformer_h_3_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv218 = R.call_tir(cls.reshape3, (lv217,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv60 = R.call_tir(cls.fused_matmul_add2, (lv218, p_m_transformer_h_3_attn_c_attn_weight, p_m_transformer_h_3_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv61 = R.call_tir(cls.fused_reshape4_split, (lv60,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv62: R.Tensor((1, 128, 768), dtype="float32") = lv61[0]
            lv63 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv62,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv64: R.Tensor((1, 128, 768), dtype="float32") = lv61[1]
            lv65 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv64,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv66: R.Tensor((1, 128, 768), dtype="float32") = lv61[2]
            lv67 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv66,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv237 = R.call_tir(cls.matmul1, (lv63, lv65), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv68 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv237, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv69_1 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv68,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv243 = R.call_tir(cls.reshape9, (lv69_1,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv246 = R.call_tir(cls.matmul2, (lv243, lv67), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv70 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv246,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv71 = R.call_tir(cls.fused_matmul3_add4, (lv70, p_m_transformer_h_3_attn_c_proj_weight, p_m_transformer_h_3_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv72 = R.call_tir(cls.fused_reshape2_add1, (lv71, lv59), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv255 = R.call_tir(cls.layer_norm, (lv72, p_m_transformer_h_3_ln_2_weight, p_m_transformer_h_3_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv256 = R.call_tir(cls.reshape3, (lv255,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv73 = R.call_tir(cls.fused_matmul4_add5, (lv256, p_m_transformer_h_3_mlp_c_fc_weight, p_m_transformer_h_3_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv74 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv73,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv75_1 = R.call_tir(cls.fused_matmul5_add4, (lv74, p_m_transformer_h_3_mlp_c_proj_weight, p_m_transformer_h_3_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv76 = R.call_tir(cls.fused_reshape2_add11, (lv75_1, lv72), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv273 = R.call_tir(cls.layer_norm, (lv76, p_m_transformer_h_4_ln_1_weight, p_m_transformer_h_4_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv274 = R.call_tir(cls.reshape3, (lv273,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv77 = R.call_tir(cls.fused_matmul_add2, (lv274, p_m_transformer_h_4_attn_c_attn_weight, p_m_transformer_h_4_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv78_1 = R.call_tir(cls.fused_reshape4_split, (lv77,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv79: R.Tensor((1, 128, 768), dtype="float32") = lv78_1[0]
            lv80 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv79,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv81: R.Tensor((1, 128, 768), dtype="float32") = lv78_1[1]
            lv82 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv81,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv83: R.Tensor((1, 128, 768), dtype="float32") = lv78_1[2]
            lv84 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv83,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv293 = R.call_tir(cls.matmul1, (lv80, lv82), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv85 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv293, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv86 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv85,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv299 = R.call_tir(cls.reshape9, (lv86,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv302 = R.call_tir(cls.matmul2, (lv299, lv84), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv87_1 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv302,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv88_1 = R.call_tir(cls.fused_matmul3_add4, (lv87_1, p_m_transformer_h_4_attn_c_proj_weight, p_m_transformer_h_4_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv89 = R.call_tir(cls.fused_reshape2_add1, (lv88_1, lv76), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv311 = R.call_tir(cls.layer_norm, (lv89, p_m_transformer_h_4_ln_2_weight, p_m_transformer_h_4_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv312 = R.call_tir(cls.reshape3, (lv311,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv90 = R.call_tir(cls.fused_matmul4_add5, (lv312, p_m_transformer_h_4_mlp_c_fc_weight, p_m_transformer_h_4_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv91 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv90,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv92 = R.call_tir(cls.fused_matmul5_add4, (lv91, p_m_transformer_h_4_mlp_c_proj_weight, p_m_transformer_h_4_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv93 = R.call_tir(cls.fused_reshape2_add11, (lv92, lv89), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv329 = R.call_tir(cls.layer_norm, (lv93, p_m_transformer_h_5_ln_1_weight, p_m_transformer_h_5_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv330 = R.call_tir(cls.reshape3, (lv329,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv94 = R.call_tir(cls.fused_matmul_add2, (lv330, p_m_transformer_h_5_attn_c_attn_weight, p_m_transformer_h_5_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv95 = R.call_tir(cls.fused_reshape4_split, (lv94,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv96: R.Tensor((1, 128, 768), dtype="float32") = lv95[0]
            lv97 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv96,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv98: R.Tensor((1, 128, 768), dtype="float32") = lv95[1]
            lv99 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv98,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv100: R.Tensor((1, 128, 768), dtype="float32") = lv95[2]
            lv101 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv100,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv349 = R.call_tir(cls.matmul1, (lv97, lv99), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv102 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv349, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv103 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv102,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv355 = R.call_tir(cls.reshape9, (lv103,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv358 = R.call_tir(cls.matmul2, (lv355, lv101), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv104 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv358,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv105_1 = R.call_tir(cls.fused_matmul3_add4, (lv104, p_m_transformer_h_5_attn_c_proj_weight, p_m_transformer_h_5_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv106_1 = R.call_tir(cls.fused_reshape2_add1, (lv105_1, lv93), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv367 = R.call_tir(cls.layer_norm, (lv106_1, p_m_transformer_h_5_ln_2_weight, p_m_transformer_h_5_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv368 = R.call_tir(cls.reshape3, (lv367,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv107 = R.call_tir(cls.fused_matmul4_add5, (lv368, p_m_transformer_h_5_mlp_c_fc_weight, p_m_transformer_h_5_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv108 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv107,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv109 = R.call_tir(cls.fused_matmul5_add4, (lv108, p_m_transformer_h_5_mlp_c_proj_weight, p_m_transformer_h_5_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv110 = R.call_tir(cls.fused_reshape2_add11, (lv109, lv106_1), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv385 = R.call_tir(cls.layer_norm, (lv110, p_m_transformer_h_6_ln_1_weight, p_m_transformer_h_6_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv386 = R.call_tir(cls.reshape3, (lv385,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv111 = R.call_tir(cls.fused_matmul_add2, (lv386, p_m_transformer_h_6_attn_c_attn_weight, p_m_transformer_h_6_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv112 = R.call_tir(cls.fused_reshape4_split, (lv111,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv113: R.Tensor((1, 128, 768), dtype="float32") = lv112[0]
            lv114 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv113,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv115: R.Tensor((1, 128, 768), dtype="float32") = lv112[1]
            lv116 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv115,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv117: R.Tensor((1, 128, 768), dtype="float32") = lv112[2]
            lv118 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv117,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv405 = R.call_tir(cls.matmul1, (lv114, lv116), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv119 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv405, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv120 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv119,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv411 = R.call_tir(cls.reshape9, (lv120,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv414 = R.call_tir(cls.matmul2, (lv411, lv118), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv121 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv414,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv122 = R.call_tir(cls.fused_matmul3_add4, (lv121, p_m_transformer_h_6_attn_c_proj_weight, p_m_transformer_h_6_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv123 = R.call_tir(cls.fused_reshape2_add1, (lv122, lv110), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv423 = R.call_tir(cls.layer_norm, (lv123, p_m_transformer_h_6_ln_2_weight, p_m_transformer_h_6_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv424 = R.call_tir(cls.reshape3, (lv423,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv124 = R.call_tir(cls.fused_matmul4_add5, (lv424, p_m_transformer_h_6_mlp_c_fc_weight, p_m_transformer_h_6_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv125_1 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv124,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv126 = R.call_tir(cls.fused_matmul5_add4, (lv125_1, p_m_transformer_h_6_mlp_c_proj_weight, p_m_transformer_h_6_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv127 = R.call_tir(cls.fused_reshape2_add11, (lv126, lv123), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv441 = R.call_tir(cls.layer_norm, (lv127, p_m_transformer_h_7_ln_1_weight, p_m_transformer_h_7_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv442 = R.call_tir(cls.reshape3, (lv441,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv128 = R.call_tir(cls.fused_matmul_add2, (lv442, p_m_transformer_h_7_attn_c_attn_weight, p_m_transformer_h_7_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv129 = R.call_tir(cls.fused_reshape4_split, (lv128,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv130: R.Tensor((1, 128, 768), dtype="float32") = lv129[0]
            lv131_1 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv130,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv132: R.Tensor((1, 128, 768), dtype="float32") = lv129[1]
            lv133 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv132,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv134_1: R.Tensor((1, 128, 768), dtype="float32") = lv129[2]
            lv135 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv134_1,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv461 = R.call_tir(cls.matmul1, (lv131_1, lv133), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv136 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv461, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv137 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv136,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv467 = R.call_tir(cls.reshape9, (lv137,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv470 = R.call_tir(cls.matmul2, (lv467, lv135), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv138 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv470,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv139 = R.call_tir(cls.fused_matmul3_add4, (lv138, p_m_transformer_h_7_attn_c_proj_weight, p_m_transformer_h_7_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv140 = R.call_tir(cls.fused_reshape2_add1, (lv139, lv127), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv479 = R.call_tir(cls.layer_norm, (lv140, p_m_transformer_h_7_ln_2_weight, p_m_transformer_h_7_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv480 = R.call_tir(cls.reshape3, (lv479,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv141 = R.call_tir(cls.fused_matmul4_add5, (lv480, p_m_transformer_h_7_mlp_c_fc_weight, p_m_transformer_h_7_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv142 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv141,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv143_1 = R.call_tir(cls.fused_matmul5_add4, (lv142, p_m_transformer_h_7_mlp_c_proj_weight, p_m_transformer_h_7_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv144_1 = R.call_tir(cls.fused_reshape2_add11, (lv143_1, lv140), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv497 = R.call_tir(cls.layer_norm, (lv144_1, p_m_transformer_h_8_ln_1_weight, p_m_transformer_h_8_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv498 = R.call_tir(cls.reshape3, (lv497,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv145 = R.call_tir(cls.fused_matmul_add2, (lv498, p_m_transformer_h_8_attn_c_attn_weight, p_m_transformer_h_8_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv146 = R.call_tir(cls.fused_reshape4_split, (lv145,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv147: R.Tensor((1, 128, 768), dtype="float32") = lv146[0]
            lv148 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv147,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv149: R.Tensor((1, 128, 768), dtype="float32") = lv146[1]
            lv150 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv149,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv151: R.Tensor((1, 128, 768), dtype="float32") = lv146[2]
            lv152 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv151,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv517 = R.call_tir(cls.matmul1, (lv148, lv150), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv153 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv517, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv154 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv153,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv523 = R.call_tir(cls.reshape9, (lv154,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv526 = R.call_tir(cls.matmul2, (lv523, lv152), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv155 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv526,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv156 = R.call_tir(cls.fused_matmul3_add4, (lv155, p_m_transformer_h_8_attn_c_proj_weight, p_m_transformer_h_8_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv157 = R.call_tir(cls.fused_reshape2_add1, (lv156, lv144_1), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv535 = R.call_tir(cls.layer_norm, (lv157, p_m_transformer_h_8_ln_2_weight, p_m_transformer_h_8_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv536 = R.call_tir(cls.reshape3, (lv535,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv158 = R.call_tir(cls.fused_matmul4_add5, (lv536, p_m_transformer_h_8_mlp_c_fc_weight, p_m_transformer_h_8_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv159 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv158,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv160 = R.call_tir(cls.fused_matmul5_add4, (lv159, p_m_transformer_h_8_mlp_c_proj_weight, p_m_transformer_h_8_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv161_1 = R.call_tir(cls.fused_reshape2_add11, (lv160, lv157), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv553 = R.call_tir(cls.layer_norm, (lv161_1, p_m_transformer_h_9_ln_1_weight, p_m_transformer_h_9_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv554 = R.call_tir(cls.reshape3, (lv553,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv162_1 = R.call_tir(cls.fused_matmul_add2, (lv554, p_m_transformer_h_9_attn_c_attn_weight, p_m_transformer_h_9_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv163 = R.call_tir(cls.fused_reshape4_split, (lv162_1,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv164: R.Tensor((1, 128, 768), dtype="float32") = lv163[0]
            lv165 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv164,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv166: R.Tensor((1, 128, 768), dtype="float32") = lv163[1]
            lv167 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv166,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv168: R.Tensor((1, 128, 768), dtype="float32") = lv163[2]
            lv169 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv168,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv573 = R.call_tir(cls.matmul1, (lv165, lv167), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv170 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv573, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv171 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv170,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv579 = R.call_tir(cls.reshape9, (lv171,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv582 = R.call_tir(cls.matmul2, (lv579, lv169), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv172 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv582,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv173 = R.call_tir(cls.fused_matmul3_add4, (lv172, p_m_transformer_h_9_attn_c_proj_weight, p_m_transformer_h_9_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv174 = R.call_tir(cls.fused_reshape2_add1, (lv173, lv161_1), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv591 = R.call_tir(cls.layer_norm, (lv174, p_m_transformer_h_9_ln_2_weight, p_m_transformer_h_9_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv592 = R.call_tir(cls.reshape3, (lv591,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv175 = R.call_tir(cls.fused_matmul4_add5, (lv592, p_m_transformer_h_9_mlp_c_fc_weight, p_m_transformer_h_9_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv176 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv175,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv177 = R.call_tir(cls.fused_matmul5_add4, (lv176, p_m_transformer_h_9_mlp_c_proj_weight, p_m_transformer_h_9_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv178 = R.call_tir(cls.fused_reshape2_add11, (lv177, lv174), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv609 = R.call_tir(cls.layer_norm, (lv178, p_m_transformer_h_10_ln_1_weight, p_m_transformer_h_10_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv610 = R.call_tir(cls.reshape3, (lv609,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv179 = R.call_tir(cls.fused_matmul_add2, (lv610, p_m_transformer_h_10_attn_c_attn_weight, p_m_transformer_h_10_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv180 = R.call_tir(cls.fused_reshape4_split, (lv179,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv181_1: R.Tensor((1, 128, 768), dtype="float32") = lv180[0]
            lv182 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv181_1,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv183: R.Tensor((1, 128, 768), dtype="float32") = lv180[1]
            lv184 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv183,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv185: R.Tensor((1, 128, 768), dtype="float32") = lv180[2]
            lv186 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv185,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv629 = R.call_tir(cls.matmul1, (lv182, lv184), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv187_1 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv629, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv188 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv187_1,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv635 = R.call_tir(cls.reshape9, (lv188,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv638 = R.call_tir(cls.matmul2, (lv635, lv186), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv189 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv638,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv190_1 = R.call_tir(cls.fused_matmul3_add4, (lv189, p_m_transformer_h_10_attn_c_proj_weight, p_m_transformer_h_10_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv191 = R.call_tir(cls.fused_reshape2_add1, (lv190_1, lv178), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv647 = R.call_tir(cls.layer_norm, (lv191, p_m_transformer_h_10_ln_2_weight, p_m_transformer_h_10_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv648 = R.call_tir(cls.reshape3, (lv647,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv192 = R.call_tir(cls.fused_matmul4_add5, (lv648, p_m_transformer_h_10_mlp_c_fc_weight, p_m_transformer_h_10_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv193 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv192,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv194 = R.call_tir(cls.fused_matmul5_add4, (lv193, p_m_transformer_h_10_mlp_c_proj_weight, p_m_transformer_h_10_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv195 = R.call_tir(cls.fused_reshape2_add11, (lv194, lv191), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv665 = R.call_tir(cls.layer_norm, (lv195, p_m_transformer_h_11_ln_1_weight, p_m_transformer_h_11_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv666 = R.call_tir(cls.reshape3, (lv665,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv196 = R.call_tir(cls.fused_matmul_add2, (lv666, p_m_transformer_h_11_attn_c_attn_weight, p_m_transformer_h_11_attn_c_attn_bias), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv197 = R.call_tir(cls.fused_reshape4_split, (lv196,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv198: R.Tensor((1, 128, 768), dtype="float32") = lv197[0]
            lv199_1 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv198,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv200_1: R.Tensor((1, 128, 768), dtype="float32") = lv197[1]
            lv201 = R.call_tir(cls.fused_reshape5_transpose_transpose1_broadcast_to3_reshape7, (lv200_1,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv202: R.Tensor((1, 128, 768), dtype="float32") = lv197[2]
            lv203 = R.call_tir(cls.fused_reshape5_transpose_broadcast_to2_reshape6, (lv202,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv685 = R.call_tir(cls.matmul1, (lv199_1, lv201), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv204 = R.call_tir(cls.fused_reshape8_multiply_add3, (lv685, lv8), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv205 = R.call_tir(cls.fused_softmax_broadcast_to4, (lv204,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv691 = R.call_tir(cls.reshape9, (lv205,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv694 = R.call_tir(cls.matmul2, (lv691, lv203), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv206 = R.call_tir(cls.fused_reshape10_transpose2_reshape11_reshape3, (lv694,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv207 = R.call_tir(cls.fused_matmul3_add4, (lv206, p_m_transformer_h_11_attn_c_proj_weight, p_m_transformer_h_11_attn_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv208 = R.call_tir(cls.fused_reshape2_add1, (lv207, lv195), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv703 = R.call_tir(cls.layer_norm, (lv208, p_m_transformer_h_11_ln_2_weight, p_m_transformer_h_11_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv704 = R.call_tir(cls.reshape3, (lv703,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv209 = R.call_tir(cls.fused_matmul4_add5, (lv704, p_m_transformer_h_11_mlp_c_fc_weight, p_m_transformer_h_11_mlp_c_fc_bias), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv210 = R.call_tir(cls.fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13, (lv209,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv211 = R.call_tir(cls.fused_matmul5_add4, (lv210, p_m_transformer_h_11_mlp_c_proj_weight, p_m_transformer_h_11_mlp_c_proj_bias), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv212 = R.call_tir(cls.fused_reshape2_add11, (lv211, lv208), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv721 = R.call_tir(cls.layer_norm, (lv212, p_m_transformer_ln_f_weight, p_m_transformer_ln_f_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv213 = R.call_tir(cls.fused_reshape14_reshape3, (lv721,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv723 = R.call_tir(cls.transpose3, (p_m_lm_head_weight,), out_sinfo=R.Tensor((768, 50257), dtype="float32"))
            lv725 = R.call_tir(cls.matmul6, (lv213, lv723), out_sinfo=R.Tensor((128, 50257), dtype="float32"))
            lv726 = R.call_tir(cls.reshape15, (lv725,), out_sinfo=R.Tensor((1, 128, 50257), dtype="float32"))
            gv: R.Tuple(R.Tensor((1, 128, 50257), dtype="float32")) = (lv726,)
            R.output(gv)
        return gv

# Metadata omitted. Use show_meta=True in script() method to show it.