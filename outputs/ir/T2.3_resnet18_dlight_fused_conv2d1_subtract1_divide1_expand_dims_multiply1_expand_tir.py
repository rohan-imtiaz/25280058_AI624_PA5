# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis

@T.prim_func(private=True, s_tir=True)
def main(lv4: T.Buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)), "float32"), p_layer1_0_conv1_weight: T.Buffer((T.int64(64), T.int64(64), T.int64(3), T.int64(3)), "float32"), param_0: T.Buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)), "float32"), param_1: T.Buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)), "float32"), p_layer1_0_bn1_weight: T.Buffer((T.int64(64),), "float32"), p_layer1_0_bn1_bias: T.Buffer((T.int64(64),), "float32"), compute_intermediate: T.Buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)), "float32")):
    T.func_attr({"tirx.is_scheduled": True, "tirx.noalias": True})
    # with T.sblock("root"):
    pad_temp = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(58), T.int64(58)))
    conv2d_nchw_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    T_subtract_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    T_divide_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    expand_dims_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)))
    T_multiply_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    expand_dims_intermediate_1 = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)))
    T_add_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    for ax0 in T.parallel(T.int64(64)):
        for ax0_1 in range(T.int64(1)):
            with T.sblock("expand_dims1"):
                v0 = T.axis.spatial(T.int64(64), ax0 + ax0_1)
                T.reads(p_layer1_0_bn1_bias[v0])
                T.writes(expand_dims_intermediate_1[T.int64(0), v0, T.int64(0), T.int64(0)])
                expand_dims_intermediate_1[T.int64(0), v0, T.int64(0), T.int64(0)] = p_layer1_0_bn1_bias[v0]
        for ax0_1 in range(T.int64(1)):
            with T.sblock("expand_dims"):
                v0 = T.axis.spatial(T.int64(64), ax0 + ax0_1)
                T.reads(p_layer1_0_bn1_weight[v0])
                T.writes(expand_dims_intermediate[T.int64(0), v0, T.int64(0), T.int64(0)])
                expand_dims_intermediate[T.int64(0), v0, T.int64(0), T.int64(0)] = p_layer1_0_bn1_weight[v0]
        for ax0_1, ax1, ax2_0 in T.grid(T.int64(64), T.int64(58), T.int64(4)):
            for ax2_1 in T.vectorized(T.int64(16)):
                with T.sblock("pad_temp"):
                    v0, v1 = T.axis.remap("SS", [ax0_1, ax1])
                    v2 = T.axis.spatial(T.int64(58), ax2_0 * T.int64(16) + ax2_1)
                    T.where(ax2_0 * T.int64(16) + ax2_1 < T.int64(58))
                    T.reads(lv4[T.int64(0), v0, v1 + T.int64(-1), v2 + T.int64(-1)])
                    T.writes(pad_temp[T.int64(0), v0, v1, v2])
                    pad_temp[T.int64(0), v0, v1, v2] = T.if_then_else(T.int64(1) <= v1 and v1 < T.int64(57) and T.int64(1) <= v2 and v2 < T.int64(57), lv4[T.int64(0), v0, v1 - T.int64(1), v2 - T.int64(1)], T.float32(0.0))
        for ax0_1, ax1, ax2, ax3, ax4, ax5 in T.grid(T.int64(1), T.int64(56), T.int64(56), T.int64(64), T.int64(3), T.int64(3)):
            with T.sblock("conv2d_nchw"):
                v0 = T.axis.spatial(T.int64(64), ax0 + ax0_1)
                v1, v2, v3, v4, v5 = T.axis.remap("SSRRR", [ax1, ax2, ax3, ax4, ax5])
                T.reads(pad_temp[T.int64(0), v3, v1 + v4, v2 + v5], p_layer1_0_conv1_weight[v0, v3, v4, v5])
                T.writes(conv2d_nchw_intermediate[T.int64(0), v0, v1, v2])
                with T.init():
                    conv2d_nchw_intermediate[T.int64(0), v0, v1, v2] = T.float32(0.0)
                conv2d_nchw_intermediate[T.int64(0), v0, v1, v2] = conv2d_nchw_intermediate[T.int64(0), v0, v1, v2] + pad_temp[T.int64(0), v3, v1 + v4, v2 + v5] * p_layer1_0_conv1_weight[v0, v3, v4, v5]
        for ax0_1, ax1, ax2_0 in T.grid(T.int64(1), T.int64(56), T.int64(4)):
            for ax2_1 in T.vectorized(T.int64(16)):
                with T.sblock("T_subtract"):
                    v0 = T.axis.spatial(T.int64(64), ax0 + ax0_1)
                    v1 = T.axis.spatial(T.int64(56), ax1)
                    v2 = T.axis.spatial(T.int64(56), ax2_0 * T.int64(16) + ax2_1)
                    T.where(ax2_0 * T.int64(16) + ax2_1 < T.int64(56))
                    T.reads(conv2d_nchw_intermediate[T.int64(0), v0, v1, v2], param_0[T.int64(0), v0, T.int64(0), T.int64(0)])
                    T.writes(T_subtract_intermediate[T.int64(0), v0, v1, v2])
                    T_subtract_intermediate[T.int64(0), v0, v1, v2] = conv2d_nchw_intermediate[T.int64(0), v0, v1, v2] - param_0[T.int64(0), v0, T.int64(0), T.int64(0)]
        for ax0_1, ax1, ax2_0 in T.grid(T.int64(1), T.int64(56), T.int64(4)):
            for ax2_1 in T.vectorized(T.int64(16)):
                with T.sblock("T_divide"):
                    v0 = T.axis.spatial(T.int64(64), ax0 + ax0_1)
                    v1 = T.axis.spatial(T.int64(56), ax1)
                    v2 = T.axis.spatial(T.int64(56), ax2_0 * T.int64(16) + ax2_1)
                    T.where(ax2_0 * T.int64(16) + ax2_1 < T.int64(56))
                    T.reads(T_subtract_intermediate[T.int64(0), v0, v1, v2], param_1[T.int64(0), v0, T.int64(0), T.int64(0)])
                    T.writes(T_divide_intermediate[T.int64(0), v0, v1, v2])
                    T_divide_intermediate[T.int64(0), v0, v1, v2] = T_subtract_intermediate[T.int64(0), v0, v1, v2] / param_1[T.int64(0), v0, T.int64(0), T.int64(0)]
        for ax0_1, ax1, ax2_0 in T.grid(T.int64(1), T.int64(56), T.int64(4)):
            for ax2_1 in T.vectorized(T.int64(16)):
                with T.sblock("T_multiply"):
                    v0 = T.axis.spatial(T.int64(64), ax0 + ax0_1)
                    v1 = T.axis.spatial(T.int64(56), ax1)
                    v2 = T.axis.spatial(T.int64(56), ax2_0 * T.int64(16) + ax2_1)
                    T.where(ax2_0 * T.int64(16) + ax2_1 < T.int64(56))
                    T.reads(T_divide_intermediate[T.int64(0), v0, v1, v2], expand_dims_intermediate[T.int64(0), v0, T.int64(0), T.int64(0)])
                    T.writes(T_multiply_intermediate[T.int64(0), v0, v1, v2])
                    T_multiply_intermediate[T.int64(0), v0, v1, v2] = T_divide_intermediate[T.int64(0), v0, v1, v2] * expand_dims_intermediate[T.int64(0), v0, T.int64(0), T.int64(0)]
        for ax0_1, ax1, ax2_0 in T.grid(T.int64(1), T.int64(56), T.int64(4)):
            for ax2_1 in T.vectorized(T.int64(16)):
                with T.sblock("T_add"):
                    v0 = T.axis.spatial(T.int64(64), ax0 + ax0_1)
                    v1 = T.axis.spatial(T.int64(56), ax1)
                    v2 = T.axis.spatial(T.int64(56), ax2_0 * T.int64(16) + ax2_1)
                    T.where(ax2_0 * T.int64(16) + ax2_1 < T.int64(56))
                    T.reads(T_multiply_intermediate[T.int64(0), v0, v1, v2], expand_dims_intermediate_1[T.int64(0), v0, T.int64(0), T.int64(0)])
                    T.writes(T_add_intermediate[T.int64(0), v0, v1, v2])
                    T_add_intermediate[T.int64(0), v0, v1, v2] = T_multiply_intermediate[T.int64(0), v0, v1, v2] + expand_dims_intermediate_1[T.int64(0), v0, T.int64(0), T.int64(0)]
        for ax1, ax2_0 in T.grid(T.int64(56), T.int64(4)):
            for ax2_1 in T.vectorized(T.int64(16)):
                with T.sblock("compute"):
                    v0, v1 = T.axis.remap("SS", [ax0, ax1])
                    v2 = T.axis.spatial(T.int64(56), ax2_0 * T.int64(16) + ax2_1)
                    T.where(ax2_0 * T.int64(16) + ax2_1 < T.int64(56))
                    T.reads(T_add_intermediate[T.int64(0), v0, v1, v2])
                    T.writes(compute_intermediate[T.int64(0), v0, v1, v2])
                    compute_intermediate[T.int64(0), v0, v1, v2] = T.max(T_add_intermediate[T.int64(0), v0, v1, v2], T.float32(0.0))