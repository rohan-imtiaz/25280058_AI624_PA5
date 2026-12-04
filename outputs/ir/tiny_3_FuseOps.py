# from tvm.script import ir as I
# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis
# from tvm.script import relax as R

@I.ir_module
class Module:
    @T.prim_func(private=True, s_tir=True)
    def add(lv: T.Buffer((T.int64(1), T.int64(8), T.int64(16), T.int64(16)), "float32"), lv1: T.Buffer((T.int64(1), T.int64(8), T.int64(1), T.int64(1)), "float32"), T_add: T.Buffer((T.int64(1), T.int64(8), T.int64(16), T.int64(16)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(8), T.int64(16), T.int64(16)):
            with T.sblock("T_add"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(lv[v_ax0, v_ax1, v_ax2, v_ax3], lv1[v_ax0, v_ax1, T.int64(0), T.int64(0)])
                T.writes(T_add[v_ax0, v_ax1, v_ax2, v_ax3])
                T_add[v_ax0, v_ax1, v_ax2, v_ax3] = lv[v_ax0, v_ax1, v_ax2, v_ax3] + lv1[v_ax0, v_ax1, T.int64(0), T.int64(0)]

    @T.prim_func(private=True, s_tir=True)
    def add1(p_fc_bias: T.Buffer((T.int64(4),), "float32"), lv6: T.Buffer((T.int64(1), T.int64(4)), "float32"), T_add: T.Buffer((T.int64(1), T.int64(4)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(1), T.int64(4)):
            with T.sblock("T_add"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_fc_bias[v_ax1], lv6[v_ax0, v_ax1])
                T.writes(T_add[v_ax0, v_ax1])
                T_add[v_ax0, v_ax1] = p_fc_bias[v_ax1] + lv6[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def conv2d(x: T.Buffer((T.int64(1), T.int64(3), T.int64(16), T.int64(16)), "float32"), p_conv_weight: T.Buffer((T.int64(8), T.int64(3), T.int64(3), T.int64(3)), "float32"), conv2d_nchw: T.Buffer((T.int64(1), T.int64(8), T.int64(16), T.int64(16)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        pad_temp = T.sblock_alloc_buffer((T.int64(1), T.int64(3), T.int64(18), T.int64(18)))
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(3), T.int64(18), T.int64(18)):
            with T.sblock("pad_temp"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(x[v_i0, v_i1, v_i2 - T.int64(1), v_i3 - T.int64(1)])
                T.writes(pad_temp[v_i0, v_i1, v_i2, v_i3])
                pad_temp[v_i0, v_i1, v_i2, v_i3] = T.if_then_else(T.int64(1) <= v_i2 and v_i2 < T.int64(17) and T.int64(1) <= v_i3 and v_i3 < T.int64(17), x[v_i0, v_i1, v_i2 - T.int64(1), v_i3 - T.int64(1)], T.float32(0.0))
        for nn, ff, yy, xx, rc, ry, rx in T.grid(T.int64(1), T.int64(8), T.int64(16), T.int64(16), T.int64(3), T.int64(3), T.int64(3)):
            with T.sblock("conv2d_nchw"):
                v_nn, v_ff, v_yy, v_xx, v_rc, v_ry, v_rx = T.axis.remap("SSSSRRR", [nn, ff, yy, xx, rc, ry, rx])
                T.reads(pad_temp[v_nn, v_rc, v_yy + v_ry, v_xx + v_rx], p_conv_weight[v_ff, v_rc, v_ry, v_rx])
                T.writes(conv2d_nchw[v_nn, v_ff, v_yy, v_xx])
                with T.init():
                    conv2d_nchw[v_nn, v_ff, v_yy, v_xx] = T.float32(0.0)
                conv2d_nchw[v_nn, v_ff, v_yy, v_xx] = conv2d_nchw[v_nn, v_ff, v_yy, v_xx] + pad_temp[v_nn, v_rc, v_yy + v_ry, v_xx + v_rx] * p_conv_weight[v_ff, v_rc, v_ry, v_rx]

    @T.prim_func(private=True, s_tir=True)
    def gelu(lv7: T.Buffer((T.int64(1), T.int64(4)), "float32"), T_multiply: T.Buffer((T.int64(1), T.int64(4)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        T_multiply_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(4)))
        compute = T.sblock_alloc_buffer((T.int64(1), T.int64(4)))
        T_multiply_2 = T.sblock_alloc_buffer((T.int64(1), T.int64(4)))
        T_add = T.sblock_alloc_buffer((T.int64(1), T.int64(4)))
        for ax0, ax1 in T.grid(T.int64(1), T.int64(4)):
            with T.sblock("T_multiply"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv7[v_ax0, v_ax1])
                T.writes(T_multiply_1[v_ax0, v_ax1])
                T_multiply_1[v_ax0, v_ax1] = lv7[v_ax0, v_ax1] * T.float32(0.70710678118654757)
        for i0, i1 in T.grid(T.int64(1), T.int64(4)):
            with T.sblock("compute"):
                v_i0, v_i1 = T.axis.remap("SS", [i0, i1])
                T.reads(T_multiply_1[v_i0, v_i1])
                T.writes(compute[v_i0, v_i1])
                compute[v_i0, v_i1] = T.erf(T_multiply_1[v_i0, v_i1])
        for ax0, ax1 in T.grid(T.int64(1), T.int64(4)):
            with T.sblock("T_multiply_1"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(compute[v_ax0, v_ax1])
                T.writes(T_multiply_2[v_ax0, v_ax1])
                T_multiply_2[v_ax0, v_ax1] = compute[v_ax0, v_ax1] * T.float32(0.5)
        for ax0, ax1 in T.grid(T.int64(1), T.int64(4)):
            with T.sblock("T_add"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(T_multiply_2[v_ax0, v_ax1])
                T.writes(T_add[v_ax0, v_ax1])
                T_add[v_ax0, v_ax1] = T.float32(0.5) + T_multiply_2[v_ax0, v_ax1]
        for ax0, ax1 in T.grid(T.int64(1), T.int64(4)):
            with T.sblock("T_multiply_2"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv7[v_ax0, v_ax1], T_add[v_ax0, v_ax1])
                T.writes(T_multiply[v_ax0, v_ax1])
                T_multiply[v_ax0, v_ax1] = lv7[v_ax0, v_ax1] * T_add[v_ax0, v_ax1]

    @T.prim_func(private=True, s_tir=True)
    def matmul(lv4: T.Buffer((T.int64(1), T.int64(8)), "float32"), lv5: T.Buffer((T.int64(8), T.int64(4)), "float32"), matmul: T.Buffer((T.int64(1), T.int64(4)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, k in T.grid(T.int64(1), T.int64(4), T.int64(8)):
            with T.sblock("matmul"):
                v_i0, v_i1, v_k = T.axis.remap("SSR", [i0, i1, k])
                T.reads(lv4[v_i0, v_k], lv5[v_k, v_i1])
                T.writes(matmul[v_i0, v_i1])
                with T.init():
                    matmul[v_i0, v_i1] = T.float32(0.0)
                matmul[v_i0, v_i1] = matmul[v_i0, v_i1] + lv4[v_i0, v_k] * lv5[v_k, v_i1]

    @T.prim_func(private=True, s_tir=True)
    def mean(lv3: T.Buffer((T.int64(1), T.int64(8), T.int64(16), T.int64(16)), "float32"), T_divide: T.Buffer((T.int64(1), T.int64(8)), "float32")):
        T.func_attr({"op_pattern": 4, "tirx.noalias": True})
        # with T.sblock("root"):
        lv3_red = T.sblock_alloc_buffer((T.int64(1), T.int64(8)))
        for ax0, ax1, k2, k3 in T.grid(T.int64(1), T.int64(8), T.int64(16), T.int64(16)):
            with T.sblock("lv3_red"):
                v_ax0, v_ax1, v_k2, v_k3 = T.axis.remap("SSRR", [ax0, ax1, k2, k3])
                T.reads(lv3[v_ax0, v_ax1, v_k2, v_k3])
                T.writes(lv3_red[v_ax0, v_ax1])
                with T.init():
                    lv3_red[v_ax0, v_ax1] = T.float32(0.0)
                lv3_red[v_ax0, v_ax1] = lv3_red[v_ax0, v_ax1] + lv3[v_ax0, v_ax1, v_k2, v_k3]
        for ax0, ax1 in T.grid(T.int64(1), T.int64(8)):
            with T.sblock("T_divide"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(lv3_red[v_ax0, v_ax1])
                T.writes(T_divide[v_ax0, v_ax1])
                T_divide[v_ax0, v_ax1] = lv3_red[v_ax0, v_ax1] / T.float32(256.0)

    @T.prim_func(private=True, s_tir=True)
    def relu(lv2: T.Buffer((T.int64(1), T.int64(8), T.int64(16), T.int64(16)), "float32"), compute: T.Buffer((T.int64(1), T.int64(8), T.int64(16), T.int64(16)), "float32")):
        T.func_attr({"op_pattern": 0, "tirx.noalias": True})
        # with T.sblock("root"):
        for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(8), T.int64(16), T.int64(16)):
            with T.sblock("compute"):
                v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])
                T.reads(lv2[v_i0, v_i1, v_i2, v_i3])
                T.writes(compute[v_i0, v_i1, v_i2, v_i3])
                compute[v_i0, v_i1, v_i2, v_i3] = T.max(lv2[v_i0, v_i1, v_i2, v_i3], T.float32(0.0))

    @T.prim_func(private=True, s_tir=True)
    def reshape(p_conv_bias: T.Buffer((T.int64(8),), "float32"), T_reshape: T.Buffer((T.int64(1), T.int64(8), T.int64(1), T.int64(1)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(8), T.int64(1), T.int64(1)):
            with T.sblock("T_reshape"):
                v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])
                T.reads(p_conv_bias[(v_ax1 + v_ax2 + v_ax3) % T.int64(8)])
                T.writes(T_reshape[v_ax0, v_ax1, v_ax2, v_ax3])
                T_reshape[v_ax0, v_ax1, v_ax2, v_ax3] = p_conv_bias[(v_ax1 + v_ax2 + v_ax3) % T.int64(8)]

    @T.prim_func(private=True, s_tir=True)
    def transpose(p_fc_weight: T.Buffer((T.int64(4), T.int64(8)), "float32"), T_transpose: T.Buffer((T.int64(8), T.int64(4)), "float32")):
        T.func_attr({"op_pattern": 2, "tirx.noalias": True})
        # with T.sblock("root"):
        for ax0, ax1 in T.grid(T.int64(8), T.int64(4)):
            with T.sblock("T_transpose"):
                v_ax0, v_ax1 = T.axis.remap("SS", [ax0, ax1])
                T.reads(p_fc_weight[v_ax1, v_ax0])
                T.writes(T_transpose[v_ax0, v_ax1])
                T_transpose[v_ax0, v_ax1] = p_fc_weight[v_ax1, v_ax0]

    @R.function(private=True)
    def fused_conv2d_add_relu(x: R.Tensor((1, 3, 16, 16), dtype="float32"), p_conv_weight: R.Tensor((8, 3, 3, 3), dtype="float32"), lv1: R.Tensor((1, 8, 1, 1), dtype="float32")) -> R.Tensor((1, 8, 16, 16), dtype="float32"):
        R.func_attr({"Primitive": True})
        cls = Module
        with R.dataflow():
            lv = R.call_tir(cls.conv2d, (x, p_conv_weight), out_sinfo=R.Tensor((1, 8, 16, 16), dtype="float32"))
            lv2 = R.call_tir(cls.add, (lv, lv1), out_sinfo=R.Tensor((1, 8, 16, 16), dtype="float32"))
            gv = R.call_tir(cls.relu, (lv2,), out_sinfo=R.Tensor((1, 8, 16, 16), dtype="float32"))
            R.output(gv)
        return gv

    @R.function(private=True)
    def fused_matmul_add1_gelu(lv4: R.Tensor((1, 8), dtype="float32"), lv5: R.Tensor((8, 4), dtype="float32"), p_fc_bias: R.Tensor((4,), dtype="float32")) -> R.Tensor((1, 4), dtype="float32"):
        R.func_attr({"Primitive": True})
        cls = Module
        with R.dataflow():
            lv6 = R.call_tir(cls.matmul, (lv4, lv5), out_sinfo=R.Tensor((1, 4), dtype="float32"))
            lv7 = R.call_tir(cls.add1, (p_fc_bias, lv6), out_sinfo=R.Tensor((1, 4), dtype="float32"))
            gv = R.call_tir(cls.gelu, (lv7,), out_sinfo=R.Tensor((1, 4), dtype="float32"))
            R.output(gv)
        return gv

    @R.function
    def main(x: R.Tensor((1, 3, 16, 16), dtype="float32"), p_conv_weight: R.Tensor((8, 3, 3, 3), dtype="float32"), p_conv_bias: R.Tensor((8,), dtype="float32"), p_fc_weight: R.Tensor((4, 8), dtype="float32"), p_fc_bias: R.Tensor((4,), dtype="float32")) -> R.Tuple(R.Tensor((1, 4), dtype="float32")):
        R.func_attr({"num_input": 1})
        cls = Module
        with R.dataflow():
            lv1 = R.call_tir(cls.reshape, (p_conv_bias,), out_sinfo=R.Tensor((1, 8, 1, 1), dtype="float32"))
            lv: R.Tensor((1, 8, 16, 16), dtype="float32") = cls.fused_conv2d_add_relu(x, p_conv_weight, lv1)
            lv4 = R.call_tir(cls.mean, (lv,), out_sinfo=R.Tensor((1, 8), dtype="float32"))
            lv5 = R.call_tir(cls.transpose, (p_fc_weight,), out_sinfo=R.Tensor((8, 4), dtype="float32"))
            lv1_1: R.Tensor((1, 4), dtype="float32") = cls.fused_matmul_add1_gelu(lv4, lv5, p_fc_bias)
            gv: R.Tuple(R.Tensor((1, 4), dtype="float32")) = (lv1_1,)
            R.output(gv)
        return gv