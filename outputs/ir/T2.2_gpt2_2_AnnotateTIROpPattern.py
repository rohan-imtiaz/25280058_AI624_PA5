# from tvm.script import ir as I
# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis
# from tvm.script import relax as R

@I.ir_module
class Module:
    @T.prim_func(private=True, s_tir=True)
    def add(lv5: T.Buffer((T.int64(128),), "int64"), T_add: T.Buffer((T.int64(128),), "int64")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0 in range(T.int64(128)):
            with T.sblock("T_add"):
                v_ax0 = T.axis.spatial(T.int64(128), ax0)
                T.reads(lv5[v_ax0])
                T.writes(T_add[v_ax0])
                T_add[v_ax0] = lv5[v_ax0]

    @T.prim_func(private=True, s_tir=True)
    def add1(lv4: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), lv11: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_add: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv4[v_ax0, v_ax1, v_ax2], lv11[v_ax0, v_ax1, v_ax2])
                T.writes(T_add[v_ax0, v_ax1, v_ax2])
                T_add[v_ax0, v_ax1, v_ax2] = lv4[v_ax0, v_ax1, v_ax2] + lv11[v_ax0, v_ax1, v_ax2]

    @T.prim_func(private=True, s_tir=True)
    def add2(p_m_transformer_h_0_attn_c_attn_bias: T.Buffer((T.int64(2304),), "float32"), lv51: T.Buffer((T.int64(128), T.int64(2304)), "float32"), T_add: T.Buffer((T.int64(128), T.int64(2304)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(128), T.int64(2304)):
            with T.sblock("T_add"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_transformer_h_0_attn_c_attn_bias[v_ax1], lv51[v_ax0, v_ax1])
                T.writes(T_add[v_ax0, v_ax1])
                T_add[v_ax0, v_ax1] = p_m_transformer_h_0_attn_c_attn_bias[v_ax1] + lv51[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def add3(lv71: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32"), lv48: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "float32"), T_add: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv71[v_ax0, v_ax1, v_ax2, v_ax3], lv48[v_ax0, T.int64(0), v_ax2, v_ax3])
                T.writes(T_add[v_ax0, v_ax1, v_ax2, v_ax3])
                T_add[v_ax0, v_ax1, v_ax2, v_ax3] = lv71[v_ax0, v_ax1, v_ax2, v_ax3] + lv48[v_ax0, T.int64(0), v_ax2, v_ax3]

    @T.prim_func(private=True, s_tir=True)
    def add4(p_m_transformer_h_0_attn_c_proj_bias: T.Buffer((T.int64(768),), "float32"), lv83: T.Buffer((T.int64(128), T.int64(768)), "float32"), T_add: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(128), T.int64(768)):
            with T.sblock("T_add"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_transformer_h_0_attn_c_proj_bias[v_ax1], lv83[v_ax0, v_ax1])
                T.writes(T_add[v_ax0, v_ax1])
                T_add[v_ax0, v_ax1] = p_m_transformer_h_0_attn_c_proj_bias[v_ax1] + lv83[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def add5(p_m_transformer_h_0_mlp_c_fc_bias: T.Buffer((T.int64(3072),), "float32"), lv89: T.Buffer((T.int64(128), T.int64(3072)), "float32"), T_add: T.Buffer((T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(128), T.int64(3072)):
            with T.sblock("T_add"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_m_transformer_h_0_mlp_c_fc_bias[v_ax1], lv89[v_ax0, v_ax1])
                T.writes(T_add[v_ax0, v_ax1])
                T_add[v_ax0, v_ax1] = p_m_transformer_h_0_mlp_c_fc_bias[v_ax1] + lv89[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def add6(lv91: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), lv94: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), T_add: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv91[v_ax0, v_ax1, v_ax2], lv94[v_ax0, v_ax1, v_ax2])
                T.writes(T_add[v_ax0, v_ax1, v_ax2])
                T_add[v_ax0, v_ax1, v_ax2] = lv91[v_ax0, v_ax1, v_ax2] + lv94[v_ax0, v_ax1, v_ax2]

    @T.prim_func(private=True, s_tir=True)
    def add7(lv97: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), T_add: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv97[v_ax0, v_ax1, v_ax2])
                T.writes(T_add[v_ax0, v_ax1, v_ax2])
                T_add[v_ax0, v_ax1, v_ax2] = lv97[v_ax0, v_ax1, v_ax2] + T.float32(1.0)

    @T.prim_func(private=True, s_tir=True)
    def bitwise_and(lv36: T.Buffer((), "bool"), lv39: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool"), T_bitwise_and: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_bitwise_and"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv36[()], lv39[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_bitwise_and[v_ax0, v_ax1, v_ax2, v_ax3])
                T_bitwise_and[v_ax0, v_ax1, v_ax2, v_ax3] = T.bitwise_and(lv36[()], lv39[v_ax0, v_ax1, v_ax2, v_ax3])

    @T.prim_func(private=True, s_tir=True)
    def bitwise_and1(lv40: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool"), lv43: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool"), T_bitwise_and: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_bitwise_and"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv40[v_ax0, v_ax1, v_ax2, v_ax3], lv43[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_bitwise_and[v_ax0, v_ax1, v_ax2, v_ax3])
                T_bitwise_and[v_ax0, v_ax1, v_ax2, v_ax3] = T.bitwise_and(lv40[v_ax0, v_ax1, v_ax2, v_ax3], lv43[v_ax0, v_ax1, v_ax2, v_ax3])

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
    def broadcast_to1(lv44: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool"), T_broadcast_to: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv44[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3] = lv44[v_ax0, v_ax1, v_ax2, v_ax3]

    @T.prim_func(private=True, s_tir=True)
    def broadcast_to2(lv63: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)), "float32"), T_broadcast_to: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(64)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv63[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3] = lv63[v_ax0, v_ax1, v_ax2, v_ax3]

    @T.prim_func(private=True, s_tir=True)
    def broadcast_to3(lv64: T.Buffer((T.int64(1), T.int64(12), T.int64(64), T.int64(128)), "float32"), T_broadcast_to: T.Buffer((T.int64(1), T.int64(12), T.int64(64), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(64), T.int64(128)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv64[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3] = lv64[v_ax0, v_ax1, v_ax2, v_ax3]

    @T.prim_func(private=True, s_tir=True)
    def broadcast_to4(lv73: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32"), T_broadcast_to: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_broadcast_to"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv73[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3])
                T_broadcast_to[v_ax0, v_ax1, v_ax2, v_ax3] = lv73[v_ax0, v_ax1, v_ax2, v_ax3]

    @T.prim_func(private=True, s_tir=True)
    def cast(lv: T.Buffer((T.int64(1), T.int64(128)), "int64"), compute: T.Buffer((T.int64(1), T.int64(128)), "int32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("compute"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(lv[v_i0, v_i1])
                T.writes(compute[v_i0, v_i1])
                compute[v_i0, v_i1] = T.Cast("int32", lv[v_i0, v_i1])

    @T.prim_func(private=True, s_tir=True)
    def cast1(lv19: T.Buffer((T.int64(1), T.int64(128)), "bool"), compute: T.Buffer((T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("compute"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(lv19[v_i0, v_i1])
                T.writes(compute[v_i0, v_i1])
                compute[v_i0, v_i1] = T.Cast("int64", lv19[v_i0, v_i1])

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
    def cast3(lv41: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "bool"), compute: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int8")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("compute"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(lv41[v_i0, v_i1, v_i2, v_i3])
                T.writes(compute[v_i0, v_i1, v_i2, v_i3])
                compute[v_i0, v_i1, v_i2, v_i3] = T.Cast("int8", lv41[v_i0, v_i1, v_i2, v_i3])

    @T.prim_func(private=True, s_tir=True)
    def cast4(lv42: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "bool"), compute: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int8")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("compute"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(lv42[v_i0, v_i1, v_i2, v_i3])
                T.writes(compute[v_i0, v_i1, v_i2, v_i3])
                compute[v_i0, v_i1, v_i2, v_i3] = T.Cast("int8", lv42[v_i0, v_i1, v_i2, v_i3])

    @T.prim_func(private=True, s_tir=True)
    def concatenate(lv14: T.Buffer((T.int64(1), T.int64(1)), "int64"), lv7: T.Buffer((T.int64(1), T.int64(128)), "int64"), T_concat: T.Buffer((T.int64(1), T.int64(129)), "int64")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(129)):
            with T.sblock("T_concat"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv7[v_ax0, v_ax1 - T.int64(1)], lv14[v_ax0, v_ax1])
                T.writes(T_concat[v_ax0, v_ax1])
                T_concat[v_ax0, v_ax1] = T.if_then_else(T.int64(1) <= v_ax1, lv7[v_ax0, v_ax1 - T.int64(1)], lv14[v_ax0, v_ax1])

    @T.prim_func(private=True, s_tir=True)
    def equal(lv2: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int8"), lv3: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int8"), T_equal: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")):
        T.func_attr({"op_pattern": 1, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_equal"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv2[v_ax0, v_ax1, v_ax2, T.int64(0)], lv3[v_ax0, v_ax1, T.int64(0), v_ax3])
                T.writes(T_equal[v_ax0, v_ax1, v_ax2, v_ax3])
                T_equal[v_ax0, v_ax1, v_ax2, v_ax3] = lv2[v_ax0, v_ax1, v_ax2, T.int64(0)] == lv3[v_ax0, v_ax1, T.int64(0), v_ax3]

    @T.prim_func(private=True, s_tir=True)
    def expand_dims(lv6: T.Buffer((T.int64(128),), "int64"), expand_dims: T.Buffer((T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 1, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("expand_dims"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(lv6[v_i1])
                T.writes(expand_dims[v_i0, v_i1])
                expand_dims[v_i0, v_i1] = lv6[v_i1]

    @T.prim_func(private=True, s_tir=True)
    def expand_dims1(lv22: T.Buffer((T.int64(1),), "int64"), expand_dims: T.Buffer((T.int64(1), T.int64(1)), "int64")):
        T.func_attr({"op_pattern": 1, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1 in T.grid(T.int64(1), T.int64(1)):
            with T.sblock("expand_dims"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(lv22[v_i0])
                T.writes(expand_dims[v_i0, v_i1])
                expand_dims[v_i0, v_i1] = lv22[v_i0]

    @T.prim_func(private=True, s_tir=True)
    def expand_dims2(lv27: T.Buffer((T.int64(1), T.int64(1)), "int64"), expand_dims: T.Buffer((T.int64(1), T.int64(1), T.int64(1)), "int64")):
        T.func_attr({"op_pattern": 1, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2 in T.grid(T.int64(1), T.int64(1), T.int64(1)):
            with T.sblock("expand_dims"):
                v_i0, v_i1, v_i2 = T.axis.remap("SSS", [i0, i1, i2])
                T.reads(lv27[v_i0, v_i1])
                T.writes(expand_dims[v_i0, v_i1, v_i2])
                expand_dims[v_i0, v_i1, v_i2] = lv27[v_i0, v_i1]

    @T.prim_func(private=True, s_tir=True)
    def expand_dims3(lv28: T.Buffer((T.int64(1), T.int64(1), T.int64(1)), "int64"), expand_dims: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(1)), "int64")):
        T.func_attr({"op_pattern": 1, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(1)):
            with T.sblock("expand_dims"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(lv28[v_i0, v_i1, v_i2])
                T.writes(expand_dims[v_i0, v_i1, v_i2, v_i3])
                expand_dims[v_i0, v_i1, v_i2, v_i3] = lv28[v_i0, v_i1, v_i2]

    @T.prim_func(private=True, s_tir=True)
    def expand_dims4(lv30: T.Buffer((T.int64(1), T.int64(128)), "int64"), expand_dims: T.Buffer((T.int64(1), T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 1, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2 in T.grid(T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("expand_dims"):
                v_i0, v_i1, v_i2 = T.axis.remap("SSS", [i0, i1, i2])
                T.reads(lv30[v_i0, v_i2])
                T.writes(expand_dims[v_i0, v_i1, v_i2])
                expand_dims[v_i0, v_i1, v_i2] = lv30[v_i0, v_i2]

    @T.prim_func(private=True, s_tir=True)
    def expand_dims5(lv31: T.Buffer((T.int64(1), T.int64(1), T.int64(128)), "int64"), expand_dims: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64")):
        T.func_attr({"op_pattern": 1, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(1)):
            with T.sblock("expand_dims"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(lv31[v_i0, v_i1, v_i2])
                T.writes(expand_dims[v_i0, v_i1, v_i2, v_i3])
                expand_dims[v_i0, v_i1, v_i2, v_i3] = lv31[v_i0, v_i1, v_i2]

    @T.prim_func(private=True, s_tir=True)
    def expand_dims6(lv34: T.Buffer((T.int64(1), T.int64(1), T.int64(128)), "int64"), expand_dims: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 1, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(1), T.int64(1), T.int64(128)):
            with T.sblock("expand_dims"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(lv34[v_i0, v_i1, v_i3])
                T.writes(expand_dims[v_i0, v_i1, v_i2, v_i3])
                expand_dims[v_i0, v_i1, v_i2, v_i3] = lv34[v_i0, v_i1, v_i3]

    @T.prim_func(private=True, s_tir=True)
    def full(T_full: T.Buffer((), "bool")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        with T.sblock("T_full"):
            vi = T.axis.spatial(1, T.int64(0))
            T.reads()
            T.writes(T_full[()])
            T_full[()] = T.bool(True)

    @T.prim_func(private=True, s_tir=True)
    def full1(T_full: T.Buffer((), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        with T.sblock("T_full"):
            vi = T.axis.spatial(1, T.int64(0))
            T.reads()
            T.writes(T_full[()])
            T_full[()] = T.float32(0.0)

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
    def less_equal(lv38: T.Buffer((T.int64(1), T.int64(1), T.int64(1), T.int64(128)), "int64"), lv37: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(1)), "int64"), T_less_equal: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool")):
        T.func_attr({"op_pattern": 1, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_less_equal"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv38[v_ax0, v_ax1, T.int64(0), v_ax3], lv37[v_ax0, v_ax1, v_ax2, T.int64(0)])
                T.writes(T_less_equal[v_ax0, v_ax1, v_ax2, v_ax3])
                T_less_equal[v_ax0, v_ax1, v_ax2, v_ax3] = lv38[v_ax0, v_ax1, T.int64(0), v_ax3] <= lv37[v_ax0, v_ax1, v_ax2, T.int64(0)]

    @T.prim_func(private=True, s_tir=True)
    def matmul(lv50: T.Buffer((T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_attn_c_attn_weight: T.Buffer((T.int64(768), T.int64(2304)), "float32"), matmul: T.Buffer((T.int64(128), T.int64(2304)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, k in T.grid(T.int64(128), T.int64(2304), T.int64(768)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv50[v_i0, v_k], p_m_transformer_h_0_attn_c_attn_weight[v_k, v_i1])
                T.writes(matmul[v_i0, v_i1])
                with T.init():
                    matmul[v_i0, v_i1] = T.float32(0.0)
                matmul[v_i0, v_i1] = matmul[v_i0, v_i1] + lv50[v_i0, v_k] * p_m_transformer_h_0_attn_c_attn_weight[v_k, v_i1]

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
    def matmul3(lv82: T.Buffer((T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_attn_c_proj_weight: T.Buffer((T.int64(768), T.int64(768)), "float32"), matmul: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, k in T.grid(T.int64(128), T.int64(768), T.int64(768)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv82[v_i0, v_k], p_m_transformer_h_0_attn_c_proj_weight[v_k, v_i1])
                T.writes(matmul[v_i0, v_i1])
                with T.init():
                    matmul[v_i0, v_i1] = T.float32(0.0)
                matmul[v_i0, v_i1] = matmul[v_i0, v_i1] + lv82[v_i0, v_k] * p_m_transformer_h_0_attn_c_proj_weight[v_k, v_i1]

    @T.prim_func(private=True, s_tir=True)
    def matmul4(lv88: T.Buffer((T.int64(128), T.int64(768)), "float32"), p_m_transformer_h_0_mlp_c_fc_weight: T.Buffer((T.int64(768), T.int64(3072)), "float32"), matmul: T.Buffer((T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, k in T.grid(T.int64(128), T.int64(3072), T.int64(768)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv88[v_i0, v_k], p_m_transformer_h_0_mlp_c_fc_weight[v_k, v_i1])
                T.writes(matmul[v_i0, v_i1])
                with T.init():
                    matmul[v_i0, v_i1] = T.float32(0.0)
                matmul[v_i0, v_i1] = matmul[v_i0, v_i1] + lv88[v_i0, v_k] * p_m_transformer_h_0_mlp_c_fc_weight[v_k, v_i1]

    @T.prim_func(private=True, s_tir=True)
    def matmul5(lv100: T.Buffer((T.int64(128), T.int64(3072)), "float32"), p_m_transformer_h_0_mlp_c_proj_weight: T.Buffer((T.int64(3072), T.int64(768)), "float32"), matmul: T.Buffer((T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, k in T.grid(T.int64(128), T.int64(768), T.int64(3072)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv100[v_i0, v_k], p_m_transformer_h_0_mlp_c_proj_weight[v_k, v_i1])
                T.writes(matmul[v_i0, v_i1])
                with T.init():
                    matmul[v_i0, v_i1] = T.float32(0.0)
                matmul[v_i0, v_i1] = matmul[v_i0, v_i1] + lv100[v_i0, v_k] * p_m_transformer_h_0_mlp_c_proj_weight[v_k, v_i1]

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
    def multiply(lv70: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32"), T_multiply: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_multiply"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv70[v_ax0, v_ax1, v_ax2, v_ax3])
                T.writes(T_multiply[v_ax0, v_ax1, v_ax2, v_ax3])
                T_multiply[v_ax0, v_ax1, v_ax2, v_ax3] = lv70[v_ax0, v_ax1, v_ax2, v_ax3] * T.float32(0.125)

    @T.prim_func(private=True, s_tir=True)
    def multiply1(lv91: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), T_multiply: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_multiply"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv91[v_ax0, v_ax1, v_ax2])
                T.writes(T_multiply[v_ax0, v_ax1, v_ax2])
                T_multiply[v_ax0, v_ax1, v_ax2] = lv91[v_ax0, v_ax1, v_ax2] * T.float32(0.5)

    @T.prim_func(private=True, s_tir=True)
    def multiply2(lv93: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), T_multiply: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_multiply"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv93[v_ax0, v_ax1, v_ax2])
                T.writes(T_multiply[v_ax0, v_ax1, v_ax2])
                T_multiply[v_ax0, v_ax1, v_ax2] = lv93[v_ax0, v_ax1, v_ax2] * T.float32(0.044714998453855515)

    @T.prim_func(private=True, s_tir=True)
    def multiply3(lv95: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), T_multiply: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_multiply"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv95[v_ax0, v_ax1, v_ax2])
                T.writes(T_multiply[v_ax0, v_ax1, v_ax2])
                T_multiply[v_ax0, v_ax1, v_ax2] = lv95[v_ax0, v_ax1, v_ax2] * T.float32(0.79788458347320557)

    @T.prim_func(private=True, s_tir=True)
    def multiply4(lv92: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), lv98: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), T_multiply: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_multiply"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv92[v_ax0, v_ax1, v_ax2], lv98[v_ax0, v_ax1, v_ax2])
                T.writes(T_multiply[v_ax0, v_ax1, v_ax2])
                T_multiply[v_ax0, v_ax1, v_ax2] = lv92[v_ax0, v_ax1, v_ax2] * lv98[v_ax0, v_ax1, v_ax2]

    @T.prim_func(private=True, s_tir=True)
    def not_equal(lv18: T.Buffer((T.int64(1), T.int64(128)), "int64"), T_not_equal: T.Buffer((T.int64(1), T.int64(128)), "bool")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_not_equal"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv18[v_ax0, v_ax1])
                T.writes(T_not_equal[v_ax0, v_ax1])
                T_not_equal[v_ax0, v_ax1] = lv18[v_ax0, v_ax1] != T.int64(1)

    @T.prim_func(private=True, s_tir=True)
    def power(lv91: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), T_power: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_power"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv91[v_ax0, v_ax1, v_ax2])
                T.writes(T_power[v_ax0, v_ax1, v_ax2])
                T_power[v_ax0, v_ax1, v_ax2] = T.pow(lv91[v_ax0, v_ax1, v_ax2], T.float32(3.0))

    @T.prim_func(private=True, s_tir=True)
    def reshape(input_ids: T.Buffer((T.int64(1), T.int64(128)), "int64"), T_reshape: T.Buffer((T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(input_ids[T.int64(0), v_ax1 % T.int64(128)])
                T.writes(T_reshape[v_ax0, v_ax1])
                T_reshape[v_ax0, v_ax1] = input_ids[T.int64(0), v_ax1 % T.int64(128)]

    @T.prim_func(private=True, s_tir=True)
    def reshape1(lv1: T.Buffer((T.int64(1), T.int64(128)), "int32"), T_reshape: T.Buffer((T.int64(128),), "int32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0 in range(T.int64(128)):
            with T.sblock("T_reshape"):
                v_ax0 = T.axis.spatial(T.int64(128), ax0)
                T.reads(lv1[T.int64(0), v_ax0 % T.int64(128)])
                T.writes(T_reshape[v_ax0])
                T_reshape[v_ax0] = lv1[T.int64(0), v_ax0 % T.int64(128)]

    @T.prim_func(private=True, s_tir=True)
    def reshape10(lv78: T.Buffer((T.int64(12), T.int64(128), T.int64(64)), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(64)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv78[((v_ax3 // T.int64(64) + v_ax2) // T.int64(128) + v_ax1) % T.int64(12), (v_ax3 // T.int64(64) + v_ax2) % T.int64(128), v_ax3 % T.int64(64)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2, v_ax3])
                T_reshape[v_ax0, v_ax1, v_ax2, v_ax3] = lv78[((v_ax3 // T.int64(64) + v_ax2) // T.int64(128) + v_ax1) % T.int64(12), (v_ax3 // T.int64(64) + v_ax2) % T.int64(128), v_ax3 % T.int64(64)]

    @T.prim_func(private=True, s_tir=True)
    def reshape11(lv80: T.Buffer((T.int64(1), T.int64(128), T.int64(12), T.int64(64)), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv80[T.int64(0), (v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768) // T.int64(64), v_ax2 % T.int64(64)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2])
                T_reshape[v_ax0, v_ax1, v_ax2] = lv80[T.int64(0), (v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768) // T.int64(64), v_ax2 % T.int64(64)]

    @T.prim_func(private=True, s_tir=True)
    def reshape12(lv90: T.Buffer((T.int64(128), T.int64(3072)), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv90[(v_ax2 // T.int64(3072) + v_ax1) % T.int64(128), v_ax2 % T.int64(3072)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2])
                T_reshape[v_ax0, v_ax1, v_ax2] = lv90[(v_ax2 // T.int64(3072) + v_ax1) % T.int64(128), v_ax2 % T.int64(3072)]

    @T.prim_func(private=True, s_tir=True)
    def reshape13(lv99: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), T_reshape: T.Buffer((T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(128), T.int64(3072)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv99[T.int64(0), (v_ax1 // T.int64(3072) + v_ax0) % T.int64(128), v_ax1 % T.int64(3072)])
                T.writes(T_reshape[v_ax0, v_ax1])
                T_reshape[v_ax0, v_ax1] = lv99[T.int64(0), (v_ax1 // T.int64(3072) + v_ax0) % T.int64(128), v_ax1 % T.int64(3072)]

    @T.prim_func(private=True, s_tir=True)
    def reshape14(lv721: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv721[T.int64(0), (v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2])
                T_reshape[v_ax0, v_ax1, v_ax2] = lv721[T.int64(0), (v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)]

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
    def reshape2(lv3: T.Buffer((T.int64(128), T.int64(768)), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv3[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2])
                T_reshape[v_ax0, v_ax1, v_ax2] = lv3[(v_ax2 // T.int64(768) + v_ax1) % T.int64(128), v_ax2 % T.int64(768)]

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
    def reshape4(lv52: T.Buffer((T.int64(128), T.int64(2304)), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(128), T.int64(2304)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(2304)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv52[(v_ax2 // T.int64(2304) + v_ax1) % T.int64(128), v_ax2 % T.int64(2304)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2])
                T_reshape[v_ax0, v_ax1, v_ax2] = lv52[(v_ax2 // T.int64(2304) + v_ax1) % T.int64(128), v_ax2 % T.int64(2304)]

    @T.prim_func(private=True, s_tir=True)
    def reshape5(lv56: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(128), T.int64(12), T.int64(64)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(128), T.int64(12), T.int64(64)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv56[T.int64(0), ((v_ax2 * T.int64(64) + v_ax3) // T.int64(768) + v_ax1) % T.int64(128), (v_ax2 * T.int64(64) + v_ax3) % T.int64(768)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2, v_ax3])
                T_reshape[v_ax0, v_ax1, v_ax2, v_ax3] = lv56[T.int64(0), ((v_ax2 * T.int64(64) + v_ax3) // T.int64(768) + v_ax1) % T.int64(128), (v_ax2 * T.int64(64) + v_ax3) % T.int64(768)]

    @T.prim_func(private=True, s_tir=True)
    def reshape6(lv65: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)), "float32"), T_reshape: T.Buffer((T.int64(12), T.int64(128), T.int64(64)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(12), T.int64(128), T.int64(64)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv65[T.int64(0), ((v_ax2 // T.int64(64) + v_ax1) // T.int64(128) + v_ax0) % T.int64(12), (v_ax2 // T.int64(64) + v_ax1) % T.int64(128), v_ax2 % T.int64(64)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2])
                T_reshape[v_ax0, v_ax1, v_ax2] = lv65[T.int64(0), ((v_ax2 // T.int64(64) + v_ax1) // T.int64(128) + v_ax0) % T.int64(12), (v_ax2 // T.int64(64) + v_ax1) % T.int64(128), v_ax2 % T.int64(64)]

    @T.prim_func(private=True, s_tir=True)
    def reshape7(lv67: T.Buffer((T.int64(1), T.int64(12), T.int64(64), T.int64(128)), "float32"), T_reshape: T.Buffer((T.int64(12), T.int64(64), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(12), T.int64(64), T.int64(128)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv67[T.int64(0), ((v_ax2 // T.int64(128) + v_ax1) // T.int64(64) + v_ax0) % T.int64(12), (v_ax2 // T.int64(128) + v_ax1) % T.int64(64), v_ax2 % T.int64(128)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2])
                T_reshape[v_ax0, v_ax1, v_ax2] = lv67[T.int64(0), ((v_ax2 // T.int64(128) + v_ax1) // T.int64(64) + v_ax0) % T.int64(12), (v_ax2 // T.int64(128) + v_ax1) % T.int64(64), v_ax2 % T.int64(128)]

    @T.prim_func(private=True, s_tir=True)
    def reshape8(lv69: T.Buffer((T.int64(12), T.int64(128), T.int64(128)), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(128)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv69[((v_ax3 // T.int64(128) + v_ax2) // T.int64(128) + v_ax1) % T.int64(12), (v_ax3 // T.int64(128) + v_ax2) % T.int64(128), v_ax3 % T.int64(128)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2, v_ax3])
                T_reshape[v_ax0, v_ax1, v_ax2, v_ax3] = lv69[((v_ax3 // T.int64(128) + v_ax2) // T.int64(128) + v_ax1) % T.int64(12), (v_ax3 // T.int64(128) + v_ax2) % T.int64(128), v_ax3 % T.int64(128)]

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
    def softmax(lv72: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32"), T_softmax_norm: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        T_softmax_maxelem = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128)))
        T_softmax_exp = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(128)))
        T_softmax_expsum = T.sblock_alloc_buffer((T.int64(1), T.int64(12), T.int64(128)))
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
                T.writes(T_softmax_norm[v_i0, v_i1, v_i2, v_i3])
                T.sblock_attr({"axis": 3})
                T_softmax_norm[v_i0, v_i1, v_i2, v_i3] = T_softmax_exp[v_i0, v_i1, v_i2, v_i3] / T_softmax_expsum[v_i0, v_i1, v_i2]

    @T.prim_func(private=True, s_tir=True)
    def split(lv53: T.Buffer((T.int64(1), T.int64(128), T.int64(2304)), "float32"), T_split: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_split_1: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32"), T_split_2: T.Buffer((T.int64(1), T.int64(128), T.int64(768)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_split"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv53[v_ax0, v_ax1, v_ax2])
                T.writes(T_split[v_ax0, v_ax1, v_ax2])
                T_split[v_ax0, v_ax1, v_ax2] = lv53[v_ax0, v_ax1, v_ax2]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_split_1"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv53[v_ax0, v_ax1, v_ax2 + T.int64(768)])
                T.writes(T_split_1[v_ax0, v_ax1, v_ax2])
                T_split_1[v_ax0, v_ax1, v_ax2] = lv53[v_ax0, v_ax1, v_ax2 + T.int64(768)]
        for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(128), T.int64(768)):
            with T.sblock("T_split_2"):
                v_ax0, v_ax1, v_ax2 = T.axis.remap("SSS", [ax0, ax1, ax2])
                T.reads(lv53[v_ax0, v_ax1, v_ax2 + T.int64(1536)])
                T.writes(T_split_2[v_ax0, v_ax1, v_ax2])
                T_split_2[v_ax0, v_ax1, v_ax2] = lv53[v_ax0, v_ax1, v_ax2 + T.int64(1536)]

    @T.prim_func(private=True, s_tir=True)
    def strided_slice(lv7: T.Buffer((T.int64(1), T.int64(128)), "int64"), T_strided_slice_with_axes: T.Buffer((T.int64(1), T.int64(1)), "int64")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(1)):
            with T.sblock("T_strided_slice_with_axes"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv7[v_ax0, v_ax1])
                T.writes(T_strided_slice_with_axes[v_ax0, v_ax1])
                T_strided_slice_with_axes[v_ax0, v_ax1] = lv7[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def strided_slice1(lv15: T.Buffer((T.int64(1), T.int64(129)), "int64"), T_strided_slice_with_axes: T.Buffer((T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_strided_slice_with_axes"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv15[v_ax0, v_ax1])
                T.writes(T_strided_slice_with_axes[v_ax0, v_ax1])
                T_strided_slice_with_axes[v_ax0, v_ax1] = lv15[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def strided_slice2(lv15: T.Buffer((T.int64(1), T.int64(129)), "int64"), T_strided_slice_with_axes: T.Buffer((T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_strided_slice_with_axes"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv15[v_ax0, v_ax1 + T.int64(1)])
                T.writes(T_strided_slice_with_axes[v_ax0, v_ax1])
                T_strided_slice_with_axes[v_ax0, v_ax1] = lv15[v_ax0, v_ax1 + T.int64(1)]

    @T.prim_func(private=True, s_tir=True)
    def subtract(lv13: T.Buffer((T.int64(1), T.int64(1)), "int64"), T_subtract: T.Buffer((T.int64(1), T.int64(1)), "int64")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(1)):
            with T.sblock("T_subtract"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv13[v_ax0, v_ax1])
                T.writes(T_subtract[v_ax0, v_ax1])
                T_subtract[v_ax0, v_ax1] = lv13[v_ax0, v_ax1] - T.int64(1)

    @T.prim_func(private=True, s_tir=True)
    def subtract1(lv17: T.Buffer((T.int64(1), T.int64(128)), "int64"), lv16: T.Buffer((T.int64(1), T.int64(128)), "int64"), T_subtract: T.Buffer((T.int64(1), T.int64(128)), "int64")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(128)):
            with T.sblock("T_subtract"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv17[v_ax0, v_ax1], lv16[v_ax0, v_ax1])
                T.writes(T_subtract[v_ax0, v_ax1])
                T_subtract[v_ax0, v_ax1] = lv17[v_ax0, v_ax1] - lv16[v_ax0, v_ax1]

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
    def tir_tanh(lv96: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32"), compute: T.Buffer((T.int64(1), T.int64(128), T.int64(3072)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2 in T.grid(T.int64(1), T.int64(128), T.int64(3072)):
            with T.sblock("compute"):
                v_i0, v_i1, v_i2 = T.axis.remap("SSS", [i0, i1, i2])
                T.reads(lv96[v_i0, v_i1, v_i2])
                T.writes(compute[v_i0, v_i1, v_i2])
                compute[v_i0, v_i1, v_i2] = T.tanh(lv96[v_i0, v_i1, v_i2])

    @T.prim_func(private=True, s_tir=True)
    def transpose(lv58: T.Buffer((T.int64(1), T.int64(128), T.int64(12), T.int64(64)), "float32"), T_transpose: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(128), T.int64(64)):
            with T.sblock("T_transpose"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv58[v_ax0, v_ax2, v_ax1, v_ax3])
                T.writes(T_transpose[v_ax0, v_ax1, v_ax2, v_ax3])
                T_transpose[v_ax0, v_ax1, v_ax2, v_ax3] = lv58[v_ax0, v_ax2, v_ax1, v_ax3]

    @T.prim_func(private=True, s_tir=True)
    def transpose1(lv59: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)), "float32"), T_transpose: T.Buffer((T.int64(1), T.int64(12), T.int64(64), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(12), T.int64(64), T.int64(128)):
            with T.sblock("T_transpose"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv59[v_ax0, v_ax1, v_ax3, v_ax2])
                T.writes(T_transpose[v_ax0, v_ax1, v_ax2, v_ax3])
                T_transpose[v_ax0, v_ax1, v_ax2, v_ax3] = lv59[v_ax0, v_ax1, v_ax3, v_ax2]

    @T.prim_func(private=True, s_tir=True)
    def transpose2(lv79: T.Buffer((T.int64(1), T.int64(12), T.int64(128), T.int64(64)), "float32"), T_transpose: T.Buffer((T.int64(1), T.int64(128), T.int64(12), T.int64(64)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(128), T.int64(12), T.int64(64)):
            with T.sblock("T_transpose"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv79[v_ax0, v_ax2, v_ax1, v_ax3])
                T.writes(T_transpose[v_ax0, v_ax1, v_ax2, v_ax3])
                T_transpose[v_ax0, v_ax1, v_ax2, v_ax3] = lv79[v_ax0, v_ax2, v_ax1, v_ax3]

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

    @T.prim_func(private=True, s_tir=True)
    def where(lv45: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "bool"), lv46: T.Buffer((), "float32"), lv47: T.Buffer((), "float32"), T_where: T.Buffer((T.int64(1), T.int64(1), T.int64(128), T.int64(128)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(1), T.int64(128), T.int64(128)):
            with T.sblock("T_where"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv45[v_ax0, v_ax1, v_ax2, v_ax3], lv46[()], lv47[()])
                T.writes(T_where[v_ax0, v_ax1, v_ax2, v_ax3])
                T_where[v_ax0, v_ax1, v_ax2, v_ax3] = T.Select(T.int64(0) < T.Cast("int64", lv45[v_ax0, v_ax1, v_ax2, v_ax3]), lv46[()], lv47[()])

    @R.function
    def main(input_ids: R.Tensor((1, 128), dtype="int64"), p_m_transformer_wte_weight: R.Tensor((50257, 768), dtype="float32"), p_m_transformer_wpe_weight: R.Tensor((1024, 768), dtype="float32"), p_m_transformer_h_0_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_0_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_0_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_0_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_0_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_0_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_0_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_0_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_1_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_1_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_1_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_1_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_1_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_1_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_1_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_2_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_2_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_2_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_2_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_2_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_2_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_2_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_3_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_3_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_3_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_3_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_3_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_3_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_3_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_4_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_4_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_4_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_4_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_4_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_4_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_4_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_5_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_5_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_5_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_5_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_5_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_5_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_5_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_6_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_6_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_6_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_6_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_6_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_6_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_6_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_7_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_7_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_7_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_7_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_7_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_7_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_7_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_8_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_8_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_8_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_8_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_8_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_8_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_8_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_9_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_9_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_9_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_9_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_9_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_9_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_9_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_10_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_10_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_10_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_10_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_10_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_10_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_10_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_ln_1_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_ln_1_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_attn_c_attn_weight: R.Tensor((768, 2304), dtype="float32"), p_m_transformer_h_11_attn_c_attn_bias: R.Tensor((2304,), dtype="float32"), p_m_transformer_h_11_attn_c_proj_weight: R.Tensor((768, 768), dtype="float32"), p_m_transformer_h_11_attn_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_ln_2_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_ln_2_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_h_11_mlp_c_fc_weight: R.Tensor((768, 3072), dtype="float32"), p_m_transformer_h_11_mlp_c_fc_bias: R.Tensor((3072,), dtype="float32"), p_m_transformer_h_11_mlp_c_proj_weight: R.Tensor((3072, 768), dtype="float32"), p_m_transformer_h_11_mlp_c_proj_bias: R.Tensor((768,), dtype="float32"), p_m_transformer_ln_f_weight: R.Tensor((768,), dtype="float32"), p_m_transformer_ln_f_bias: R.Tensor((768,), dtype="float32"), p_m_lm_head_weight: R.Tensor((50257, 768), dtype="float32")) -> R.Tuple(R.Tensor((1, 128, 50257), dtype="float32")):
        R.func_attr({"num_input": 1})
        cls = Module
        with R.dataflow():
            lv = R.call_tir(cls.reshape, (input_ids,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv1 = R.call_tir(cls.cast, (lv,), out_sinfo=R.Tensor((1, 128), dtype="int32"))
            lv2 = R.call_tir(cls.reshape1, (lv1,), out_sinfo=R.Tensor((128,), dtype="int32"))
            lv3 = R.call_tir(cls.take, (p_m_lm_head_weight, lv2), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv4 = R.call_tir(cls.reshape2, (lv3,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv5: R.Tensor((128,), dtype="int64") = metadata["relax.expr.Constant"][0]
            lv6 = R.call_tir(cls.add, (lv5,), out_sinfo=R.Tensor((128,), dtype="int64"))
            lv7 = R.call_tir(cls.expand_dims, (lv6,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv8 = R.call_tir(cls.cast, (lv7,), out_sinfo=R.Tensor((1, 128), dtype="int32"))
            lv9 = R.call_tir(cls.reshape1, (lv8,), out_sinfo=R.Tensor((128,), dtype="int32"))
            lv10 = R.call_tir(cls.take1, (p_m_transformer_wpe_weight, lv9), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv11 = R.call_tir(cls.reshape2, (lv10,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv12 = R.call_tir(cls.add1, (lv4, lv11), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv13 = R.call_tir(cls.strided_slice, (lv7,), out_sinfo=R.Tensor((1, 1), dtype="int64"))
            lv14 = R.call_tir(cls.subtract, (lv13,), out_sinfo=R.Tensor((1, 1), dtype="int64"))
            lv15 = R.call_tir(cls.concatenate, (lv14, lv7), out_sinfo=R.Tensor((1, 129), dtype="int64"))
            lv16 = R.call_tir(cls.strided_slice1, (lv15,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv17 = R.call_tir(cls.strided_slice2, (lv15,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv18 = R.call_tir(cls.subtract1, (lv17, lv16), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv19 = R.call_tir(cls.not_equal, (lv18,), out_sinfo=R.Tensor((1, 128), dtype="bool"))
            lv_1 = R.call_tir(cls.cast1, (lv19,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv1_1: R.Tensor((1, 128), dtype="int64") = R.cumsum(lv_1, axis=-1, dtype="int64", exclusive=False)
            lv20 = R.call_tir(cls.cast2, (lv1_1,), out_sinfo=R.Tensor((1, 128), dtype="bool"))
            lv21 = R.call_tir(cls.broadcast_to, (lv7,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv22: R.Tensor((1,), dtype="int64") = metadata["relax.expr.Constant"][1]
            lv23: R.Tensor((128,), dtype="int64") = metadata["relax.expr.Constant"][2]
            lv24 = R.call_tir(cls.add, (lv23,), out_sinfo=R.Tensor((128,), dtype="int64"))
            lv25: R.Tensor((128,), dtype="int64") = metadata["relax.expr.Constant"][3]
            lv26 = R.call_tir(cls.add, (lv25,), out_sinfo=R.Tensor((128,), dtype="int64"))
            lv27 = R.call_tir(cls.expand_dims1, (lv22,), out_sinfo=R.Tensor((1, 1), dtype="int64"))
            lv28 = R.call_tir(cls.expand_dims2, (lv27,), out_sinfo=R.Tensor((1, 1, 1), dtype="int64"))
            lv29 = R.call_tir(cls.expand_dims3, (lv28,), out_sinfo=R.Tensor((1, 1, 1, 1), dtype="int64"))
            lv30 = R.call_tir(cls.expand_dims, (lv24,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv31 = R.call_tir(cls.expand_dims4, (lv30,), out_sinfo=R.Tensor((1, 1, 128), dtype="int64"))
            lv32 = R.call_tir(cls.expand_dims5, (lv31,), out_sinfo=R.Tensor((1, 1, 128, 1), dtype="int64"))
            lv33 = R.call_tir(cls.expand_dims, (lv26,), out_sinfo=R.Tensor((1, 128), dtype="int64"))
            lv34 = R.call_tir(cls.expand_dims4, (lv33,), out_sinfo=R.Tensor((1, 1, 128), dtype="int64"))
            lv35 = R.call_tir(cls.expand_dims6, (lv34,), out_sinfo=R.Tensor((1, 1, 1, 128), dtype="int64"))
            lv36 = R.call_tir(cls.full, R.tuple(), out_sinfo=R.Tensor((), dtype="bool"))
            lv_2: R.Tensor((1, 1, 1, 1), dtype="int64") = (lv29, lv32)[0]
            lv1_2: R.Tensor((1, 1, 128, 1), dtype="int64") = (lv29, lv32)[1]
            lv37 = R.call_tir(cls.index_tensor, (lv21, lv_2, lv1_2), out_sinfo=R.Tensor((1, 1, 128, 1), dtype="int64"))
            lv2_1: R.Tensor((1, 1, 1, 1), dtype="int64") = (lv29, lv35)[0]
            lv3_1: R.Tensor((1, 1, 1, 128), dtype="int64") = (lv29, lv35)[1]
            lv38 = R.call_tir(cls.index_tensor1, (lv21, lv2_1, lv3_1), out_sinfo=R.Tensor((1, 1, 1, 128), dtype="int64"))
            lv39 = R.call_tir(cls.less_equal, (lv38, lv37), out_sinfo=R.Tensor((1, 1, 128, 128), dtype="bool"))
            lv40 = R.call_tir(cls.bitwise_and, (lv36, lv39), out_sinfo=R.Tensor((1, 1, 128, 128), dtype="bool"))
            lv4_1: R.Tensor((1, 1, 1, 1), dtype="int64") = (lv29, lv32)[0]
            lv5_1: R.Tensor((1, 1, 128, 1), dtype="int64") = (lv29, lv32)[1]
            lv41 = R.call_tir(cls.index_tensor2, (lv20, lv4_1, lv5_1), out_sinfo=R.Tensor((1, 1, 128, 1), dtype="bool"))
            lv6_1: R.Tensor((1, 1, 1, 1), dtype="int64") = (lv29, lv35)[0]
            lv7_1: R.Tensor((1, 1, 1, 128), dtype="int64") = (lv29, lv35)[1]
            lv42 = R.call_tir(cls.index_tensor3, (lv20, lv6_1, lv7_1), out_sinfo=R.Tensor((1, 1, 1, 128), dtype="bool"))
            lv2_2 = R.call_tir(cls.cast3, (lv41,), out_sinfo=R.Tensor((1, 1, 128, 1), dtype="int8"))
            lv3_2 = R.call_tir(cls.cast4, (lv42,), out_sinfo=R.Tensor((1, 1, 1, 128), dtype="int8"))
            lv43 = R.call_tir(cls.equal, (lv2_2, lv3_2), out_sinfo=R.Tensor((1, 1, 128, 128), dtype="bool"))
            lv44 = R.call_tir(cls.bitwise_and1, (lv40, lv43), out_sinfo=R.Tensor((1, 1, 128, 128), dtype="bool"))
            lv45 = R.call_tir(cls.broadcast_to1, (lv44,), out_sinfo=R.Tensor((1, 1, 128, 128), dtype="bool"))
            lv46 = R.call_tir(cls.full1, R.tuple(), out_sinfo=R.Tensor((), dtype="float32"))
            lv47: R.Tensor((), dtype="float32") = R.const(-340282346638528859811704183484516925440.0, "float32")
            lv48 = R.call_tir(cls.where, (lv45, lv46, lv47), out_sinfo=R.Tensor((1, 1, 128, 128), dtype="float32"))
            lv49 = R.call_tir(cls.layer_norm, (lv12, p_m_transformer_h_0_ln_1_weight, p_m_transformer_h_0_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv50 = R.call_tir(cls.reshape3, (lv49,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv51 = R.call_tir(cls.matmul, (lv50, p_m_transformer_h_0_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv52 = R.call_tir(cls.add2, (p_m_transformer_h_0_attn_c_attn_bias, lv51), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv53 = R.call_tir(cls.reshape4, (lv52,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv54 = R.call_tir(cls.split, (lv53,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv55: R.Tensor((1, 128, 768), dtype="float32") = lv54[0]
            lv56: R.Tensor((1, 128, 768), dtype="float32") = lv54[1]
            lv57: R.Tensor((1, 128, 768), dtype="float32") = lv54[2]
            lv58 = R.call_tir(cls.reshape5, (lv56,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv59 = R.call_tir(cls.transpose, (lv58,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv60 = R.call_tir(cls.reshape5, (lv57,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv61 = R.call_tir(cls.transpose, (lv60,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv62 = R.call_tir(cls.reshape5, (lv55,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv63 = R.call_tir(cls.transpose, (lv62,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv64 = R.call_tir(cls.transpose1, (lv59,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv65 = R.call_tir(cls.broadcast_to2, (lv63,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv66 = R.call_tir(cls.reshape6, (lv65,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv67 = R.call_tir(cls.broadcast_to3, (lv64,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv68 = R.call_tir(cls.reshape7, (lv67,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv69 = R.call_tir(cls.matmul1, (lv66, lv68), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv70 = R.call_tir(cls.reshape8, (lv69,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv71 = R.call_tir(cls.multiply, (lv70,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv72 = R.call_tir(cls.add3, (lv71, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv73 = R.call_tir(cls.softmax, (lv72,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv74 = R.call_tir(cls.broadcast_to4, (lv73,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv75 = R.call_tir(cls.reshape9, (lv74,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv76 = R.call_tir(cls.broadcast_to2, (lv61,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv77 = R.call_tir(cls.reshape6, (lv76,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv78 = R.call_tir(cls.matmul2, (lv75, lv77), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv79 = R.call_tir(cls.reshape10, (lv78,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv80 = R.call_tir(cls.transpose2, (lv79,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv81 = R.call_tir(cls.reshape11, (lv80,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv82 = R.call_tir(cls.reshape3, (lv81,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv83 = R.call_tir(cls.matmul3, (lv82, p_m_transformer_h_0_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv84 = R.call_tir(cls.add4, (p_m_transformer_h_0_attn_c_proj_bias, lv83), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv85 = R.call_tir(cls.reshape2, (lv84,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv86 = R.call_tir(cls.add1, (lv85, lv12), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv87 = R.call_tir(cls.layer_norm, (lv86, p_m_transformer_h_0_ln_2_weight, p_m_transformer_h_0_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv88 = R.call_tir(cls.reshape3, (lv87,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv89 = R.call_tir(cls.matmul4, (lv88, p_m_transformer_h_0_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv90 = R.call_tir(cls.add5, (p_m_transformer_h_0_mlp_c_fc_bias, lv89), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv91 = R.call_tir(cls.reshape12, (lv90,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv92 = R.call_tir(cls.multiply1, (lv91,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv93 = R.call_tir(cls.power, (lv91,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv94 = R.call_tir(cls.multiply2, (lv93,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv95 = R.call_tir(cls.add6, (lv91, lv94), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv96 = R.call_tir(cls.multiply3, (lv95,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv97 = R.call_tir(cls.tir_tanh, (lv96,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv98 = R.call_tir(cls.add7, (lv97,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv99 = R.call_tir(cls.multiply4, (lv92, lv98), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv100 = R.call_tir(cls.reshape13, (lv99,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv101 = R.call_tir(cls.matmul5, (lv100, p_m_transformer_h_0_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv102 = R.call_tir(cls.add4, (p_m_transformer_h_0_mlp_c_proj_bias, lv101), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv103 = R.call_tir(cls.reshape2, (lv102,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv104 = R.call_tir(cls.add1, (lv86, lv103), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv105 = R.call_tir(cls.layer_norm, (lv104, p_m_transformer_h_1_ln_1_weight, p_m_transformer_h_1_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv106 = R.call_tir(cls.reshape3, (lv105,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv107 = R.call_tir(cls.matmul, (lv106, p_m_transformer_h_1_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv108 = R.call_tir(cls.add2, (p_m_transformer_h_1_attn_c_attn_bias, lv107), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv109 = R.call_tir(cls.reshape4, (lv108,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv110 = R.call_tir(cls.split, (lv109,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv111: R.Tensor((1, 128, 768), dtype="float32") = lv110[0]
            lv112: R.Tensor((1, 128, 768), dtype="float32") = lv110[1]
            lv113: R.Tensor((1, 128, 768), dtype="float32") = lv110[2]
            lv114 = R.call_tir(cls.reshape5, (lv112,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv115 = R.call_tir(cls.transpose, (lv114,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv116 = R.call_tir(cls.reshape5, (lv113,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv117 = R.call_tir(cls.transpose, (lv116,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv118 = R.call_tir(cls.reshape5, (lv111,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv119 = R.call_tir(cls.transpose, (lv118,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv120 = R.call_tir(cls.transpose1, (lv115,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv121 = R.call_tir(cls.broadcast_to2, (lv119,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv122 = R.call_tir(cls.reshape6, (lv121,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv123 = R.call_tir(cls.broadcast_to3, (lv120,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv124 = R.call_tir(cls.reshape7, (lv123,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv125 = R.call_tir(cls.matmul1, (lv122, lv124), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv126 = R.call_tir(cls.reshape8, (lv125,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv127 = R.call_tir(cls.multiply, (lv126,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv128 = R.call_tir(cls.add3, (lv127, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv129 = R.call_tir(cls.softmax, (lv128,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv130 = R.call_tir(cls.broadcast_to4, (lv129,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv131 = R.call_tir(cls.reshape9, (lv130,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv132 = R.call_tir(cls.broadcast_to2, (lv117,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv133 = R.call_tir(cls.reshape6, (lv132,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv134 = R.call_tir(cls.matmul2, (lv131, lv133), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv135 = R.call_tir(cls.reshape10, (lv134,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv136 = R.call_tir(cls.transpose2, (lv135,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv137 = R.call_tir(cls.reshape11, (lv136,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv138 = R.call_tir(cls.reshape3, (lv137,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv139 = R.call_tir(cls.matmul3, (lv138, p_m_transformer_h_1_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv140 = R.call_tir(cls.add4, (p_m_transformer_h_1_attn_c_proj_bias, lv139), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv141 = R.call_tir(cls.reshape2, (lv140,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv142 = R.call_tir(cls.add1, (lv141, lv104), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv143 = R.call_tir(cls.layer_norm, (lv142, p_m_transformer_h_1_ln_2_weight, p_m_transformer_h_1_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv144 = R.call_tir(cls.reshape3, (lv143,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv145 = R.call_tir(cls.matmul4, (lv144, p_m_transformer_h_1_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv146 = R.call_tir(cls.add5, (p_m_transformer_h_1_mlp_c_fc_bias, lv145), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv147 = R.call_tir(cls.reshape12, (lv146,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv148 = R.call_tir(cls.multiply1, (lv147,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv149 = R.call_tir(cls.power, (lv147,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv150 = R.call_tir(cls.multiply2, (lv149,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv151 = R.call_tir(cls.add6, (lv147, lv150), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv152 = R.call_tir(cls.multiply3, (lv151,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv153 = R.call_tir(cls.tir_tanh, (lv152,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv154 = R.call_tir(cls.add7, (lv153,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv155 = R.call_tir(cls.multiply4, (lv148, lv154), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv156 = R.call_tir(cls.reshape13, (lv155,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv157 = R.call_tir(cls.matmul5, (lv156, p_m_transformer_h_1_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv158 = R.call_tir(cls.add4, (p_m_transformer_h_1_mlp_c_proj_bias, lv157), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv159 = R.call_tir(cls.reshape2, (lv158,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv160 = R.call_tir(cls.add1, (lv142, lv159), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv161 = R.call_tir(cls.layer_norm, (lv160, p_m_transformer_h_2_ln_1_weight, p_m_transformer_h_2_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv162 = R.call_tir(cls.reshape3, (lv161,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv163 = R.call_tir(cls.matmul, (lv162, p_m_transformer_h_2_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv164 = R.call_tir(cls.add2, (p_m_transformer_h_2_attn_c_attn_bias, lv163), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv165 = R.call_tir(cls.reshape4, (lv164,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv166 = R.call_tir(cls.split, (lv165,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv167: R.Tensor((1, 128, 768), dtype="float32") = lv166[0]
            lv168: R.Tensor((1, 128, 768), dtype="float32") = lv166[1]
            lv169: R.Tensor((1, 128, 768), dtype="float32") = lv166[2]
            lv170 = R.call_tir(cls.reshape5, (lv168,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv171 = R.call_tir(cls.transpose, (lv170,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv172 = R.call_tir(cls.reshape5, (lv169,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv173 = R.call_tir(cls.transpose, (lv172,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv174 = R.call_tir(cls.reshape5, (lv167,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv175 = R.call_tir(cls.transpose, (lv174,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv176 = R.call_tir(cls.transpose1, (lv171,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv177 = R.call_tir(cls.broadcast_to2, (lv175,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv178 = R.call_tir(cls.reshape6, (lv177,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv179 = R.call_tir(cls.broadcast_to3, (lv176,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv180 = R.call_tir(cls.reshape7, (lv179,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv181 = R.call_tir(cls.matmul1, (lv178, lv180), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv182 = R.call_tir(cls.reshape8, (lv181,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv183 = R.call_tir(cls.multiply, (lv182,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv184 = R.call_tir(cls.add3, (lv183, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv185 = R.call_tir(cls.softmax, (lv184,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv186 = R.call_tir(cls.broadcast_to4, (lv185,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv187 = R.call_tir(cls.reshape9, (lv186,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv188 = R.call_tir(cls.broadcast_to2, (lv173,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv189 = R.call_tir(cls.reshape6, (lv188,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv190 = R.call_tir(cls.matmul2, (lv187, lv189), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv191 = R.call_tir(cls.reshape10, (lv190,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv192 = R.call_tir(cls.transpose2, (lv191,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv193 = R.call_tir(cls.reshape11, (lv192,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv194 = R.call_tir(cls.reshape3, (lv193,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv195 = R.call_tir(cls.matmul3, (lv194, p_m_transformer_h_2_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv196 = R.call_tir(cls.add4, (p_m_transformer_h_2_attn_c_proj_bias, lv195), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv197 = R.call_tir(cls.reshape2, (lv196,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv198 = R.call_tir(cls.add1, (lv197, lv160), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv199 = R.call_tir(cls.layer_norm, (lv198, p_m_transformer_h_2_ln_2_weight, p_m_transformer_h_2_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv200 = R.call_tir(cls.reshape3, (lv199,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv201 = R.call_tir(cls.matmul4, (lv200, p_m_transformer_h_2_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv202 = R.call_tir(cls.add5, (p_m_transformer_h_2_mlp_c_fc_bias, lv201), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv203 = R.call_tir(cls.reshape12, (lv202,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv204 = R.call_tir(cls.multiply1, (lv203,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv205 = R.call_tir(cls.power, (lv203,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv206 = R.call_tir(cls.multiply2, (lv205,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv207 = R.call_tir(cls.add6, (lv203, lv206), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv208 = R.call_tir(cls.multiply3, (lv207,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv209 = R.call_tir(cls.tir_tanh, (lv208,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv210 = R.call_tir(cls.add7, (lv209,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv211 = R.call_tir(cls.multiply4, (lv204, lv210), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv212 = R.call_tir(cls.reshape13, (lv211,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv213 = R.call_tir(cls.matmul5, (lv212, p_m_transformer_h_2_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv214 = R.call_tir(cls.add4, (p_m_transformer_h_2_mlp_c_proj_bias, lv213), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv215 = R.call_tir(cls.reshape2, (lv214,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv216 = R.call_tir(cls.add1, (lv198, lv215), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv217 = R.call_tir(cls.layer_norm, (lv216, p_m_transformer_h_3_ln_1_weight, p_m_transformer_h_3_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv218 = R.call_tir(cls.reshape3, (lv217,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv219 = R.call_tir(cls.matmul, (lv218, p_m_transformer_h_3_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv220 = R.call_tir(cls.add2, (p_m_transformer_h_3_attn_c_attn_bias, lv219), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv221 = R.call_tir(cls.reshape4, (lv220,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv222 = R.call_tir(cls.split, (lv221,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv223: R.Tensor((1, 128, 768), dtype="float32") = lv222[0]
            lv224: R.Tensor((1, 128, 768), dtype="float32") = lv222[1]
            lv225: R.Tensor((1, 128, 768), dtype="float32") = lv222[2]
            lv226 = R.call_tir(cls.reshape5, (lv224,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv227 = R.call_tir(cls.transpose, (lv226,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv228 = R.call_tir(cls.reshape5, (lv225,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv229 = R.call_tir(cls.transpose, (lv228,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv230 = R.call_tir(cls.reshape5, (lv223,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv231 = R.call_tir(cls.transpose, (lv230,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv232 = R.call_tir(cls.transpose1, (lv227,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv233 = R.call_tir(cls.broadcast_to2, (lv231,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv234 = R.call_tir(cls.reshape6, (lv233,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv235 = R.call_tir(cls.broadcast_to3, (lv232,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv236 = R.call_tir(cls.reshape7, (lv235,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv237 = R.call_tir(cls.matmul1, (lv234, lv236), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv238 = R.call_tir(cls.reshape8, (lv237,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv239 = R.call_tir(cls.multiply, (lv238,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv240 = R.call_tir(cls.add3, (lv239, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv241 = R.call_tir(cls.softmax, (lv240,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv242 = R.call_tir(cls.broadcast_to4, (lv241,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv243 = R.call_tir(cls.reshape9, (lv242,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv244 = R.call_tir(cls.broadcast_to2, (lv229,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv245 = R.call_tir(cls.reshape6, (lv244,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv246 = R.call_tir(cls.matmul2, (lv243, lv245), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv247 = R.call_tir(cls.reshape10, (lv246,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv248 = R.call_tir(cls.transpose2, (lv247,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv249 = R.call_tir(cls.reshape11, (lv248,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv250 = R.call_tir(cls.reshape3, (lv249,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv251 = R.call_tir(cls.matmul3, (lv250, p_m_transformer_h_3_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv252 = R.call_tir(cls.add4, (p_m_transformer_h_3_attn_c_proj_bias, lv251), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv253 = R.call_tir(cls.reshape2, (lv252,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv254 = R.call_tir(cls.add1, (lv253, lv216), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv255 = R.call_tir(cls.layer_norm, (lv254, p_m_transformer_h_3_ln_2_weight, p_m_transformer_h_3_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv256 = R.call_tir(cls.reshape3, (lv255,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv257 = R.call_tir(cls.matmul4, (lv256, p_m_transformer_h_3_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv258 = R.call_tir(cls.add5, (p_m_transformer_h_3_mlp_c_fc_bias, lv257), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv259 = R.call_tir(cls.reshape12, (lv258,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv260 = R.call_tir(cls.multiply1, (lv259,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv261 = R.call_tir(cls.power, (lv259,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv262 = R.call_tir(cls.multiply2, (lv261,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv263 = R.call_tir(cls.add6, (lv259, lv262), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv264 = R.call_tir(cls.multiply3, (lv263,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv265 = R.call_tir(cls.tir_tanh, (lv264,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv266 = R.call_tir(cls.add7, (lv265,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv267 = R.call_tir(cls.multiply4, (lv260, lv266), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv268 = R.call_tir(cls.reshape13, (lv267,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv269 = R.call_tir(cls.matmul5, (lv268, p_m_transformer_h_3_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv270 = R.call_tir(cls.add4, (p_m_transformer_h_3_mlp_c_proj_bias, lv269), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv271 = R.call_tir(cls.reshape2, (lv270,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv272 = R.call_tir(cls.add1, (lv254, lv271), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv273 = R.call_tir(cls.layer_norm, (lv272, p_m_transformer_h_4_ln_1_weight, p_m_transformer_h_4_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv274 = R.call_tir(cls.reshape3, (lv273,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv275 = R.call_tir(cls.matmul, (lv274, p_m_transformer_h_4_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv276 = R.call_tir(cls.add2, (p_m_transformer_h_4_attn_c_attn_bias, lv275), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv277 = R.call_tir(cls.reshape4, (lv276,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv278 = R.call_tir(cls.split, (lv277,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv279: R.Tensor((1, 128, 768), dtype="float32") = lv278[0]
            lv280: R.Tensor((1, 128, 768), dtype="float32") = lv278[1]
            lv281: R.Tensor((1, 128, 768), dtype="float32") = lv278[2]
            lv282 = R.call_tir(cls.reshape5, (lv280,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv283 = R.call_tir(cls.transpose, (lv282,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv284 = R.call_tir(cls.reshape5, (lv281,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv285 = R.call_tir(cls.transpose, (lv284,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv286 = R.call_tir(cls.reshape5, (lv279,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv287 = R.call_tir(cls.transpose, (lv286,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv288 = R.call_tir(cls.transpose1, (lv283,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv289 = R.call_tir(cls.broadcast_to2, (lv287,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv290 = R.call_tir(cls.reshape6, (lv289,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv291 = R.call_tir(cls.broadcast_to3, (lv288,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv292 = R.call_tir(cls.reshape7, (lv291,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv293 = R.call_tir(cls.matmul1, (lv290, lv292), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv294 = R.call_tir(cls.reshape8, (lv293,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv295 = R.call_tir(cls.multiply, (lv294,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv296 = R.call_tir(cls.add3, (lv295, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv297 = R.call_tir(cls.softmax, (lv296,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv298 = R.call_tir(cls.broadcast_to4, (lv297,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv299 = R.call_tir(cls.reshape9, (lv298,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv300 = R.call_tir(cls.broadcast_to2, (lv285,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv301 = R.call_tir(cls.reshape6, (lv300,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv302 = R.call_tir(cls.matmul2, (lv299, lv301), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv303 = R.call_tir(cls.reshape10, (lv302,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv304 = R.call_tir(cls.transpose2, (lv303,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv305 = R.call_tir(cls.reshape11, (lv304,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv306 = R.call_tir(cls.reshape3, (lv305,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv307 = R.call_tir(cls.matmul3, (lv306, p_m_transformer_h_4_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv308 = R.call_tir(cls.add4, (p_m_transformer_h_4_attn_c_proj_bias, lv307), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv309 = R.call_tir(cls.reshape2, (lv308,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv310 = R.call_tir(cls.add1, (lv309, lv272), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv311 = R.call_tir(cls.layer_norm, (lv310, p_m_transformer_h_4_ln_2_weight, p_m_transformer_h_4_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv312 = R.call_tir(cls.reshape3, (lv311,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv313 = R.call_tir(cls.matmul4, (lv312, p_m_transformer_h_4_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv314 = R.call_tir(cls.add5, (p_m_transformer_h_4_mlp_c_fc_bias, lv313), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv315 = R.call_tir(cls.reshape12, (lv314,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv316 = R.call_tir(cls.multiply1, (lv315,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv317 = R.call_tir(cls.power, (lv315,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv318 = R.call_tir(cls.multiply2, (lv317,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv319 = R.call_tir(cls.add6, (lv315, lv318), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv320 = R.call_tir(cls.multiply3, (lv319,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv321 = R.call_tir(cls.tir_tanh, (lv320,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv322 = R.call_tir(cls.add7, (lv321,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv323 = R.call_tir(cls.multiply4, (lv316, lv322), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv324 = R.call_tir(cls.reshape13, (lv323,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv325 = R.call_tir(cls.matmul5, (lv324, p_m_transformer_h_4_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv326 = R.call_tir(cls.add4, (p_m_transformer_h_4_mlp_c_proj_bias, lv325), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv327 = R.call_tir(cls.reshape2, (lv326,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv328 = R.call_tir(cls.add1, (lv310, lv327), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv329 = R.call_tir(cls.layer_norm, (lv328, p_m_transformer_h_5_ln_1_weight, p_m_transformer_h_5_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv330 = R.call_tir(cls.reshape3, (lv329,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv331 = R.call_tir(cls.matmul, (lv330, p_m_transformer_h_5_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv332 = R.call_tir(cls.add2, (p_m_transformer_h_5_attn_c_attn_bias, lv331), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv333 = R.call_tir(cls.reshape4, (lv332,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv334 = R.call_tir(cls.split, (lv333,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv335: R.Tensor((1, 128, 768), dtype="float32") = lv334[0]
            lv336: R.Tensor((1, 128, 768), dtype="float32") = lv334[1]
            lv337: R.Tensor((1, 128, 768), dtype="float32") = lv334[2]
            lv338 = R.call_tir(cls.reshape5, (lv336,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv339 = R.call_tir(cls.transpose, (lv338,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv340 = R.call_tir(cls.reshape5, (lv337,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv341 = R.call_tir(cls.transpose, (lv340,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv342 = R.call_tir(cls.reshape5, (lv335,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv343 = R.call_tir(cls.transpose, (lv342,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv344 = R.call_tir(cls.transpose1, (lv339,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv345 = R.call_tir(cls.broadcast_to2, (lv343,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv346 = R.call_tir(cls.reshape6, (lv345,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv347 = R.call_tir(cls.broadcast_to3, (lv344,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv348 = R.call_tir(cls.reshape7, (lv347,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv349 = R.call_tir(cls.matmul1, (lv346, lv348), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv350 = R.call_tir(cls.reshape8, (lv349,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv351 = R.call_tir(cls.multiply, (lv350,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv352 = R.call_tir(cls.add3, (lv351, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv353 = R.call_tir(cls.softmax, (lv352,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv354 = R.call_tir(cls.broadcast_to4, (lv353,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv355 = R.call_tir(cls.reshape9, (lv354,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv356 = R.call_tir(cls.broadcast_to2, (lv341,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv357 = R.call_tir(cls.reshape6, (lv356,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv358 = R.call_tir(cls.matmul2, (lv355, lv357), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv359 = R.call_tir(cls.reshape10, (lv358,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv360 = R.call_tir(cls.transpose2, (lv359,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv361 = R.call_tir(cls.reshape11, (lv360,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv362 = R.call_tir(cls.reshape3, (lv361,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv363 = R.call_tir(cls.matmul3, (lv362, p_m_transformer_h_5_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv364 = R.call_tir(cls.add4, (p_m_transformer_h_5_attn_c_proj_bias, lv363), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv365 = R.call_tir(cls.reshape2, (lv364,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv366 = R.call_tir(cls.add1, (lv365, lv328), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv367 = R.call_tir(cls.layer_norm, (lv366, p_m_transformer_h_5_ln_2_weight, p_m_transformer_h_5_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv368 = R.call_tir(cls.reshape3, (lv367,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv369 = R.call_tir(cls.matmul4, (lv368, p_m_transformer_h_5_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv370 = R.call_tir(cls.add5, (p_m_transformer_h_5_mlp_c_fc_bias, lv369), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv371 = R.call_tir(cls.reshape12, (lv370,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv372 = R.call_tir(cls.multiply1, (lv371,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv373 = R.call_tir(cls.power, (lv371,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv374 = R.call_tir(cls.multiply2, (lv373,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv375 = R.call_tir(cls.add6, (lv371, lv374), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv376 = R.call_tir(cls.multiply3, (lv375,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv377 = R.call_tir(cls.tir_tanh, (lv376,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv378 = R.call_tir(cls.add7, (lv377,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv379 = R.call_tir(cls.multiply4, (lv372, lv378), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv380 = R.call_tir(cls.reshape13, (lv379,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv381 = R.call_tir(cls.matmul5, (lv380, p_m_transformer_h_5_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv382 = R.call_tir(cls.add4, (p_m_transformer_h_5_mlp_c_proj_bias, lv381), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv383 = R.call_tir(cls.reshape2, (lv382,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv384 = R.call_tir(cls.add1, (lv366, lv383), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv385 = R.call_tir(cls.layer_norm, (lv384, p_m_transformer_h_6_ln_1_weight, p_m_transformer_h_6_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv386 = R.call_tir(cls.reshape3, (lv385,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv387 = R.call_tir(cls.matmul, (lv386, p_m_transformer_h_6_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv388 = R.call_tir(cls.add2, (p_m_transformer_h_6_attn_c_attn_bias, lv387), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv389 = R.call_tir(cls.reshape4, (lv388,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv390 = R.call_tir(cls.split, (lv389,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv391: R.Tensor((1, 128, 768), dtype="float32") = lv390[0]
            lv392: R.Tensor((1, 128, 768), dtype="float32") = lv390[1]
            lv393: R.Tensor((1, 128, 768), dtype="float32") = lv390[2]
            lv394 = R.call_tir(cls.reshape5, (lv392,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv395 = R.call_tir(cls.transpose, (lv394,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv396 = R.call_tir(cls.reshape5, (lv393,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv397 = R.call_tir(cls.transpose, (lv396,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv398 = R.call_tir(cls.reshape5, (lv391,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv399 = R.call_tir(cls.transpose, (lv398,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv400 = R.call_tir(cls.transpose1, (lv395,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv401 = R.call_tir(cls.broadcast_to2, (lv399,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv402 = R.call_tir(cls.reshape6, (lv401,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv403 = R.call_tir(cls.broadcast_to3, (lv400,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv404 = R.call_tir(cls.reshape7, (lv403,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv405 = R.call_tir(cls.matmul1, (lv402, lv404), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv406 = R.call_tir(cls.reshape8, (lv405,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv407 = R.call_tir(cls.multiply, (lv406,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv408 = R.call_tir(cls.add3, (lv407, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv409 = R.call_tir(cls.softmax, (lv408,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv410 = R.call_tir(cls.broadcast_to4, (lv409,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv411 = R.call_tir(cls.reshape9, (lv410,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv412 = R.call_tir(cls.broadcast_to2, (lv397,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv413 = R.call_tir(cls.reshape6, (lv412,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv414 = R.call_tir(cls.matmul2, (lv411, lv413), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv415 = R.call_tir(cls.reshape10, (lv414,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv416 = R.call_tir(cls.transpose2, (lv415,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv417 = R.call_tir(cls.reshape11, (lv416,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv418 = R.call_tir(cls.reshape3, (lv417,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv419 = R.call_tir(cls.matmul3, (lv418, p_m_transformer_h_6_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv420 = R.call_tir(cls.add4, (p_m_transformer_h_6_attn_c_proj_bias, lv419), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv421 = R.call_tir(cls.reshape2, (lv420,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv422 = R.call_tir(cls.add1, (lv421, lv384), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv423 = R.call_tir(cls.layer_norm, (lv422, p_m_transformer_h_6_ln_2_weight, p_m_transformer_h_6_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv424 = R.call_tir(cls.reshape3, (lv423,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv425 = R.call_tir(cls.matmul4, (lv424, p_m_transformer_h_6_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv426 = R.call_tir(cls.add5, (p_m_transformer_h_6_mlp_c_fc_bias, lv425), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv427 = R.call_tir(cls.reshape12, (lv426,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv428 = R.call_tir(cls.multiply1, (lv427,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv429 = R.call_tir(cls.power, (lv427,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv430 = R.call_tir(cls.multiply2, (lv429,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv431 = R.call_tir(cls.add6, (lv427, lv430), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv432 = R.call_tir(cls.multiply3, (lv431,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv433 = R.call_tir(cls.tir_tanh, (lv432,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv434 = R.call_tir(cls.add7, (lv433,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv435 = R.call_tir(cls.multiply4, (lv428, lv434), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv436 = R.call_tir(cls.reshape13, (lv435,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv437 = R.call_tir(cls.matmul5, (lv436, p_m_transformer_h_6_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv438 = R.call_tir(cls.add4, (p_m_transformer_h_6_mlp_c_proj_bias, lv437), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv439 = R.call_tir(cls.reshape2, (lv438,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv440 = R.call_tir(cls.add1, (lv422, lv439), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv441 = R.call_tir(cls.layer_norm, (lv440, p_m_transformer_h_7_ln_1_weight, p_m_transformer_h_7_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv442 = R.call_tir(cls.reshape3, (lv441,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv443 = R.call_tir(cls.matmul, (lv442, p_m_transformer_h_7_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv444 = R.call_tir(cls.add2, (p_m_transformer_h_7_attn_c_attn_bias, lv443), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv445 = R.call_tir(cls.reshape4, (lv444,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv446 = R.call_tir(cls.split, (lv445,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv447: R.Tensor((1, 128, 768), dtype="float32") = lv446[0]
            lv448: R.Tensor((1, 128, 768), dtype="float32") = lv446[1]
            lv449: R.Tensor((1, 128, 768), dtype="float32") = lv446[2]
            lv450 = R.call_tir(cls.reshape5, (lv448,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv451 = R.call_tir(cls.transpose, (lv450,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv452 = R.call_tir(cls.reshape5, (lv449,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv453 = R.call_tir(cls.transpose, (lv452,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv454 = R.call_tir(cls.reshape5, (lv447,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv455 = R.call_tir(cls.transpose, (lv454,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv456 = R.call_tir(cls.transpose1, (lv451,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv457 = R.call_tir(cls.broadcast_to2, (lv455,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv458 = R.call_tir(cls.reshape6, (lv457,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv459 = R.call_tir(cls.broadcast_to3, (lv456,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv460 = R.call_tir(cls.reshape7, (lv459,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv461 = R.call_tir(cls.matmul1, (lv458, lv460), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv462 = R.call_tir(cls.reshape8, (lv461,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv463 = R.call_tir(cls.multiply, (lv462,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv464 = R.call_tir(cls.add3, (lv463, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv465 = R.call_tir(cls.softmax, (lv464,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv466 = R.call_tir(cls.broadcast_to4, (lv465,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv467 = R.call_tir(cls.reshape9, (lv466,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv468 = R.call_tir(cls.broadcast_to2, (lv453,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv469 = R.call_tir(cls.reshape6, (lv468,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv470 = R.call_tir(cls.matmul2, (lv467, lv469), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv471 = R.call_tir(cls.reshape10, (lv470,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv472 = R.call_tir(cls.transpose2, (lv471,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv473 = R.call_tir(cls.reshape11, (lv472,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv474 = R.call_tir(cls.reshape3, (lv473,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv475 = R.call_tir(cls.matmul3, (lv474, p_m_transformer_h_7_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv476 = R.call_tir(cls.add4, (p_m_transformer_h_7_attn_c_proj_bias, lv475), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv477 = R.call_tir(cls.reshape2, (lv476,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv478 = R.call_tir(cls.add1, (lv477, lv440), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv479 = R.call_tir(cls.layer_norm, (lv478, p_m_transformer_h_7_ln_2_weight, p_m_transformer_h_7_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv480 = R.call_tir(cls.reshape3, (lv479,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv481 = R.call_tir(cls.matmul4, (lv480, p_m_transformer_h_7_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv482 = R.call_tir(cls.add5, (p_m_transformer_h_7_mlp_c_fc_bias, lv481), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv483 = R.call_tir(cls.reshape12, (lv482,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv484 = R.call_tir(cls.multiply1, (lv483,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv485 = R.call_tir(cls.power, (lv483,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv486 = R.call_tir(cls.multiply2, (lv485,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv487 = R.call_tir(cls.add6, (lv483, lv486), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv488 = R.call_tir(cls.multiply3, (lv487,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv489 = R.call_tir(cls.tir_tanh, (lv488,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv490 = R.call_tir(cls.add7, (lv489,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv491 = R.call_tir(cls.multiply4, (lv484, lv490), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv492 = R.call_tir(cls.reshape13, (lv491,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv493 = R.call_tir(cls.matmul5, (lv492, p_m_transformer_h_7_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv494 = R.call_tir(cls.add4, (p_m_transformer_h_7_mlp_c_proj_bias, lv493), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv495 = R.call_tir(cls.reshape2, (lv494,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv496 = R.call_tir(cls.add1, (lv478, lv495), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv497 = R.call_tir(cls.layer_norm, (lv496, p_m_transformer_h_8_ln_1_weight, p_m_transformer_h_8_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv498 = R.call_tir(cls.reshape3, (lv497,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv499 = R.call_tir(cls.matmul, (lv498, p_m_transformer_h_8_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv500 = R.call_tir(cls.add2, (p_m_transformer_h_8_attn_c_attn_bias, lv499), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv501 = R.call_tir(cls.reshape4, (lv500,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv502 = R.call_tir(cls.split, (lv501,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv503: R.Tensor((1, 128, 768), dtype="float32") = lv502[0]
            lv504: R.Tensor((1, 128, 768), dtype="float32") = lv502[1]
            lv505: R.Tensor((1, 128, 768), dtype="float32") = lv502[2]
            lv506 = R.call_tir(cls.reshape5, (lv504,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv507 = R.call_tir(cls.transpose, (lv506,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv508 = R.call_tir(cls.reshape5, (lv505,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv509 = R.call_tir(cls.transpose, (lv508,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv510 = R.call_tir(cls.reshape5, (lv503,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv511 = R.call_tir(cls.transpose, (lv510,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv512 = R.call_tir(cls.transpose1, (lv507,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv513 = R.call_tir(cls.broadcast_to2, (lv511,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv514 = R.call_tir(cls.reshape6, (lv513,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv515 = R.call_tir(cls.broadcast_to3, (lv512,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv516 = R.call_tir(cls.reshape7, (lv515,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv517 = R.call_tir(cls.matmul1, (lv514, lv516), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv518 = R.call_tir(cls.reshape8, (lv517,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv519 = R.call_tir(cls.multiply, (lv518,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv520 = R.call_tir(cls.add3, (lv519, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv521 = R.call_tir(cls.softmax, (lv520,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv522 = R.call_tir(cls.broadcast_to4, (lv521,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv523 = R.call_tir(cls.reshape9, (lv522,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv524 = R.call_tir(cls.broadcast_to2, (lv509,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv525 = R.call_tir(cls.reshape6, (lv524,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv526 = R.call_tir(cls.matmul2, (lv523, lv525), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv527 = R.call_tir(cls.reshape10, (lv526,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv528 = R.call_tir(cls.transpose2, (lv527,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv529 = R.call_tir(cls.reshape11, (lv528,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv530 = R.call_tir(cls.reshape3, (lv529,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv531 = R.call_tir(cls.matmul3, (lv530, p_m_transformer_h_8_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv532 = R.call_tir(cls.add4, (p_m_transformer_h_8_attn_c_proj_bias, lv531), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv533 = R.call_tir(cls.reshape2, (lv532,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv534 = R.call_tir(cls.add1, (lv533, lv496), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv535 = R.call_tir(cls.layer_norm, (lv534, p_m_transformer_h_8_ln_2_weight, p_m_transformer_h_8_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv536 = R.call_tir(cls.reshape3, (lv535,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv537 = R.call_tir(cls.matmul4, (lv536, p_m_transformer_h_8_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv538 = R.call_tir(cls.add5, (p_m_transformer_h_8_mlp_c_fc_bias, lv537), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv539 = R.call_tir(cls.reshape12, (lv538,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv540 = R.call_tir(cls.multiply1, (lv539,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv541 = R.call_tir(cls.power, (lv539,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv542 = R.call_tir(cls.multiply2, (lv541,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv543 = R.call_tir(cls.add6, (lv539, lv542), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv544 = R.call_tir(cls.multiply3, (lv543,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv545 = R.call_tir(cls.tir_tanh, (lv544,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv546 = R.call_tir(cls.add7, (lv545,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv547 = R.call_tir(cls.multiply4, (lv540, lv546), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv548 = R.call_tir(cls.reshape13, (lv547,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv549 = R.call_tir(cls.matmul5, (lv548, p_m_transformer_h_8_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv550 = R.call_tir(cls.add4, (p_m_transformer_h_8_mlp_c_proj_bias, lv549), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv551 = R.call_tir(cls.reshape2, (lv550,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv552 = R.call_tir(cls.add1, (lv534, lv551), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv553 = R.call_tir(cls.layer_norm, (lv552, p_m_transformer_h_9_ln_1_weight, p_m_transformer_h_9_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv554 = R.call_tir(cls.reshape3, (lv553,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv555 = R.call_tir(cls.matmul, (lv554, p_m_transformer_h_9_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv556 = R.call_tir(cls.add2, (p_m_transformer_h_9_attn_c_attn_bias, lv555), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv557 = R.call_tir(cls.reshape4, (lv556,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv558 = R.call_tir(cls.split, (lv557,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv559: R.Tensor((1, 128, 768), dtype="float32") = lv558[0]
            lv560: R.Tensor((1, 128, 768), dtype="float32") = lv558[1]
            lv561: R.Tensor((1, 128, 768), dtype="float32") = lv558[2]
            lv562 = R.call_tir(cls.reshape5, (lv560,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv563 = R.call_tir(cls.transpose, (lv562,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv564 = R.call_tir(cls.reshape5, (lv561,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv565 = R.call_tir(cls.transpose, (lv564,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv566 = R.call_tir(cls.reshape5, (lv559,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv567 = R.call_tir(cls.transpose, (lv566,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv568 = R.call_tir(cls.transpose1, (lv563,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv569 = R.call_tir(cls.broadcast_to2, (lv567,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv570 = R.call_tir(cls.reshape6, (lv569,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv571 = R.call_tir(cls.broadcast_to3, (lv568,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv572 = R.call_tir(cls.reshape7, (lv571,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv573 = R.call_tir(cls.matmul1, (lv570, lv572), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv574 = R.call_tir(cls.reshape8, (lv573,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv575 = R.call_tir(cls.multiply, (lv574,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv576 = R.call_tir(cls.add3, (lv575, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv577 = R.call_tir(cls.softmax, (lv576,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv578 = R.call_tir(cls.broadcast_to4, (lv577,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv579 = R.call_tir(cls.reshape9, (lv578,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv580 = R.call_tir(cls.broadcast_to2, (lv565,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv581 = R.call_tir(cls.reshape6, (lv580,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv582 = R.call_tir(cls.matmul2, (lv579, lv581), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv583 = R.call_tir(cls.reshape10, (lv582,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv584 = R.call_tir(cls.transpose2, (lv583,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv585 = R.call_tir(cls.reshape11, (lv584,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv586 = R.call_tir(cls.reshape3, (lv585,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv587 = R.call_tir(cls.matmul3, (lv586, p_m_transformer_h_9_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv588 = R.call_tir(cls.add4, (p_m_transformer_h_9_attn_c_proj_bias, lv587), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv589 = R.call_tir(cls.reshape2, (lv588,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv590 = R.call_tir(cls.add1, (lv589, lv552), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv591 = R.call_tir(cls.layer_norm, (lv590, p_m_transformer_h_9_ln_2_weight, p_m_transformer_h_9_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv592 = R.call_tir(cls.reshape3, (lv591,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv593 = R.call_tir(cls.matmul4, (lv592, p_m_transformer_h_9_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv594 = R.call_tir(cls.add5, (p_m_transformer_h_9_mlp_c_fc_bias, lv593), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv595 = R.call_tir(cls.reshape12, (lv594,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv596 = R.call_tir(cls.multiply1, (lv595,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv597 = R.call_tir(cls.power, (lv595,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv598 = R.call_tir(cls.multiply2, (lv597,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv599 = R.call_tir(cls.add6, (lv595, lv598), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv600 = R.call_tir(cls.multiply3, (lv599,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv601 = R.call_tir(cls.tir_tanh, (lv600,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv602 = R.call_tir(cls.add7, (lv601,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv603 = R.call_tir(cls.multiply4, (lv596, lv602), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv604 = R.call_tir(cls.reshape13, (lv603,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv605 = R.call_tir(cls.matmul5, (lv604, p_m_transformer_h_9_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv606 = R.call_tir(cls.add4, (p_m_transformer_h_9_mlp_c_proj_bias, lv605), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv607 = R.call_tir(cls.reshape2, (lv606,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv608 = R.call_tir(cls.add1, (lv590, lv607), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv609 = R.call_tir(cls.layer_norm, (lv608, p_m_transformer_h_10_ln_1_weight, p_m_transformer_h_10_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv610 = R.call_tir(cls.reshape3, (lv609,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv611 = R.call_tir(cls.matmul, (lv610, p_m_transformer_h_10_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv612 = R.call_tir(cls.add2, (p_m_transformer_h_10_attn_c_attn_bias, lv611), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv613 = R.call_tir(cls.reshape4, (lv612,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv614 = R.call_tir(cls.split, (lv613,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv615: R.Tensor((1, 128, 768), dtype="float32") = lv614[0]
            lv616: R.Tensor((1, 128, 768), dtype="float32") = lv614[1]
            lv617: R.Tensor((1, 128, 768), dtype="float32") = lv614[2]
            lv618 = R.call_tir(cls.reshape5, (lv616,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv619 = R.call_tir(cls.transpose, (lv618,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv620 = R.call_tir(cls.reshape5, (lv617,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv621 = R.call_tir(cls.transpose, (lv620,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv622 = R.call_tir(cls.reshape5, (lv615,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv623 = R.call_tir(cls.transpose, (lv622,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv624 = R.call_tir(cls.transpose1, (lv619,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv625 = R.call_tir(cls.broadcast_to2, (lv623,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv626 = R.call_tir(cls.reshape6, (lv625,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv627 = R.call_tir(cls.broadcast_to3, (lv624,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv628 = R.call_tir(cls.reshape7, (lv627,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv629 = R.call_tir(cls.matmul1, (lv626, lv628), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv630 = R.call_tir(cls.reshape8, (lv629,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv631 = R.call_tir(cls.multiply, (lv630,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv632 = R.call_tir(cls.add3, (lv631, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv633 = R.call_tir(cls.softmax, (lv632,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv634 = R.call_tir(cls.broadcast_to4, (lv633,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv635 = R.call_tir(cls.reshape9, (lv634,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv636 = R.call_tir(cls.broadcast_to2, (lv621,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv637 = R.call_tir(cls.reshape6, (lv636,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv638 = R.call_tir(cls.matmul2, (lv635, lv637), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv639 = R.call_tir(cls.reshape10, (lv638,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv640 = R.call_tir(cls.transpose2, (lv639,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv641 = R.call_tir(cls.reshape11, (lv640,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv642 = R.call_tir(cls.reshape3, (lv641,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv643 = R.call_tir(cls.matmul3, (lv642, p_m_transformer_h_10_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv644 = R.call_tir(cls.add4, (p_m_transformer_h_10_attn_c_proj_bias, lv643), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv645 = R.call_tir(cls.reshape2, (lv644,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv646 = R.call_tir(cls.add1, (lv645, lv608), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv647 = R.call_tir(cls.layer_norm, (lv646, p_m_transformer_h_10_ln_2_weight, p_m_transformer_h_10_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv648 = R.call_tir(cls.reshape3, (lv647,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv649 = R.call_tir(cls.matmul4, (lv648, p_m_transformer_h_10_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv650 = R.call_tir(cls.add5, (p_m_transformer_h_10_mlp_c_fc_bias, lv649), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv651 = R.call_tir(cls.reshape12, (lv650,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv652 = R.call_tir(cls.multiply1, (lv651,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv653 = R.call_tir(cls.power, (lv651,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv654 = R.call_tir(cls.multiply2, (lv653,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv655 = R.call_tir(cls.add6, (lv651, lv654), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv656 = R.call_tir(cls.multiply3, (lv655,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv657 = R.call_tir(cls.tir_tanh, (lv656,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv658 = R.call_tir(cls.add7, (lv657,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv659 = R.call_tir(cls.multiply4, (lv652, lv658), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv660 = R.call_tir(cls.reshape13, (lv659,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv661 = R.call_tir(cls.matmul5, (lv660, p_m_transformer_h_10_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv662 = R.call_tir(cls.add4, (p_m_transformer_h_10_mlp_c_proj_bias, lv661), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv663 = R.call_tir(cls.reshape2, (lv662,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv664 = R.call_tir(cls.add1, (lv646, lv663), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv665 = R.call_tir(cls.layer_norm, (lv664, p_m_transformer_h_11_ln_1_weight, p_m_transformer_h_11_ln_1_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv666 = R.call_tir(cls.reshape3, (lv665,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv667 = R.call_tir(cls.matmul, (lv666, p_m_transformer_h_11_attn_c_attn_weight), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv668 = R.call_tir(cls.add2, (p_m_transformer_h_11_attn_c_attn_bias, lv667), out_sinfo=R.Tensor((128, 2304), dtype="float32"))
            lv669 = R.call_tir(cls.reshape4, (lv668,), out_sinfo=R.Tensor((1, 128, 2304), dtype="float32"))
            lv670 = R.call_tir(cls.split, (lv669,), out_sinfo=[R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32"), R.Tensor((1, 128, 768), dtype="float32")])
            lv671: R.Tensor((1, 128, 768), dtype="float32") = lv670[0]
            lv672: R.Tensor((1, 128, 768), dtype="float32") = lv670[1]
            lv673: R.Tensor((1, 128, 768), dtype="float32") = lv670[2]
            lv674 = R.call_tir(cls.reshape5, (lv672,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv675 = R.call_tir(cls.transpose, (lv674,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv676 = R.call_tir(cls.reshape5, (lv673,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv677 = R.call_tir(cls.transpose, (lv676,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv678 = R.call_tir(cls.reshape5, (lv671,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv679 = R.call_tir(cls.transpose, (lv678,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv680 = R.call_tir(cls.transpose1, (lv675,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv681 = R.call_tir(cls.broadcast_to2, (lv679,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv682 = R.call_tir(cls.reshape6, (lv681,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv683 = R.call_tir(cls.broadcast_to3, (lv680,), out_sinfo=R.Tensor((1, 12, 64, 128), dtype="float32"))
            lv684 = R.call_tir(cls.reshape7, (lv683,), out_sinfo=R.Tensor((12, 64, 128), dtype="float32"))
            lv685 = R.call_tir(cls.matmul1, (lv682, lv684), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv686 = R.call_tir(cls.reshape8, (lv685,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv687 = R.call_tir(cls.multiply, (lv686,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv688 = R.call_tir(cls.add3, (lv687, lv48), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv689 = R.call_tir(cls.softmax, (lv688,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv690 = R.call_tir(cls.broadcast_to4, (lv689,), out_sinfo=R.Tensor((1, 12, 128, 128), dtype="float32"))
            lv691 = R.call_tir(cls.reshape9, (lv690,), out_sinfo=R.Tensor((12, 128, 128), dtype="float32"))
            lv692 = R.call_tir(cls.broadcast_to2, (lv677,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv693 = R.call_tir(cls.reshape6, (lv692,), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv694 = R.call_tir(cls.matmul2, (lv691, lv693), out_sinfo=R.Tensor((12, 128, 64), dtype="float32"))
            lv695 = R.call_tir(cls.reshape10, (lv694,), out_sinfo=R.Tensor((1, 12, 128, 64), dtype="float32"))
            lv696 = R.call_tir(cls.transpose2, (lv695,), out_sinfo=R.Tensor((1, 128, 12, 64), dtype="float32"))
            lv697 = R.call_tir(cls.reshape11, (lv696,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv698 = R.call_tir(cls.reshape3, (lv697,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv699 = R.call_tir(cls.matmul3, (lv698, p_m_transformer_h_11_attn_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv700 = R.call_tir(cls.add4, (p_m_transformer_h_11_attn_c_proj_bias, lv699), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv701 = R.call_tir(cls.reshape2, (lv700,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv702 = R.call_tir(cls.add1, (lv701, lv664), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv703 = R.call_tir(cls.layer_norm, (lv702, p_m_transformer_h_11_ln_2_weight, p_m_transformer_h_11_ln_2_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv704 = R.call_tir(cls.reshape3, (lv703,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv705 = R.call_tir(cls.matmul4, (lv704, p_m_transformer_h_11_mlp_c_fc_weight), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv706 = R.call_tir(cls.add5, (p_m_transformer_h_11_mlp_c_fc_bias, lv705), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv707 = R.call_tir(cls.reshape12, (lv706,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv708 = R.call_tir(cls.multiply1, (lv707,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv709 = R.call_tir(cls.power, (lv707,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv710 = R.call_tir(cls.multiply2, (lv709,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv711 = R.call_tir(cls.add6, (lv707, lv710), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv712 = R.call_tir(cls.multiply3, (lv711,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv713 = R.call_tir(cls.tir_tanh, (lv712,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv714 = R.call_tir(cls.add7, (lv713,), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv715 = R.call_tir(cls.multiply4, (lv708, lv714), out_sinfo=R.Tensor((1, 128, 3072), dtype="float32"))
            lv716 = R.call_tir(cls.reshape13, (lv715,), out_sinfo=R.Tensor((128, 3072), dtype="float32"))
            lv717 = R.call_tir(cls.matmul5, (lv716, p_m_transformer_h_11_mlp_c_proj_weight), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv718 = R.call_tir(cls.add4, (p_m_transformer_h_11_mlp_c_proj_bias, lv717), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv719 = R.call_tir(cls.reshape2, (lv718,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv720 = R.call_tir(cls.add1, (lv702, lv719), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv721 = R.call_tir(cls.layer_norm, (lv720, p_m_transformer_ln_f_weight, p_m_transformer_ln_f_bias), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv722 = R.call_tir(cls.reshape14, (lv721,), out_sinfo=R.Tensor((1, 128, 768), dtype="float32"))
            lv723 = R.call_tir(cls.transpose3, (p_m_lm_head_weight,), out_sinfo=R.Tensor((768, 50257), dtype="float32"))
            lv724 = R.call_tir(cls.reshape3, (lv722,), out_sinfo=R.Tensor((128, 768), dtype="float32"))
            lv725 = R.call_tir(cls.matmul6, (lv724, lv723), out_sinfo=R.Tensor((128, 50257), dtype="float32"))
            lv726 = R.call_tir(cls.reshape15, (lv725,), out_sinfo=R.Tensor((1, 128, 50257), dtype="float32"))
            gv: R.Tuple(R.Tensor((1, 128, 50257), dtype="float32")) = (lv726,)
            R.output(gv)
        return gv

# Metadata omitted. Use show_meta=True in script() method to show it.