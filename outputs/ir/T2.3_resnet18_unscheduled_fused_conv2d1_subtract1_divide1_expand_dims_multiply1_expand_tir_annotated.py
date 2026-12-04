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
    for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(64), T.int64(1), T.int64(1)):    # <-- serial loop nest
        with T.sblock("expand_dims"):    # <-- block: one unit of computation
            v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])    # <-- axes: 4 spatial (S), 0 reduction (R)
            T.reads(p_layer1_0_bn1_weight[v_i1])    # <-- buffer regions read
            T.writes(expand_dims_intermediate[v_i0, v_i1, v_i2, v_i3])    # <-- buffer region written
            expand_dims_intermediate[v_i0, v_i1, v_i2, v_i3] = p_layer1_0_bn1_weight[v_i1]
    for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(64), T.int64(56), T.int64(56)):    # <-- serial loop nest
        with T.sblock("T_multiply"):    # <-- block: one unit of computation
            v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])    # <-- axes: 4 spatial (S), 0 reduction (R)
            T.reads(T_divide_intermediate[v_ax0, v_ax1, v_ax2, v_ax3], expand_dims_intermediate[v_ax0, v_ax1, T.int64(0), T.int64(0)])    # <-- buffer regions read
            T.writes(T_multiply_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])    # <-- buffer region written
            T_multiply_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_divide_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] * expand_dims_intermediate[v_ax0, v_ax1, T.int64(0), T.int64(0)]
    for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(64), T.int64(1), T.int64(1)):    # <-- serial loop nest
        with T.sblock("expand_dims1"):    # <-- block: one unit of computation
            v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])    # <-- axes: 4 spatial (S), 0 reduction (R)
            T.reads(p_layer1_0_bn1_bias[v_i1])    # <-- buffer regions read
            T.writes(expand_dims_intermediate_1[v_i0, v_i1, v_i2, v_i3])    # <-- buffer region written
            expand_dims_intermediate_1[v_i0, v_i1, v_i2, v_i3] = p_layer1_0_bn1_bias[v_i1]
    for ax0, ax1, ax2, ax3 in T.grid(T.int64(1), T.int64(64), T.int64(56), T.int64(56)):    # <-- serial loop nest
        with T.sblock("T_add"):    # <-- block: one unit of computation
            v_ax0, v_ax1, v_ax2, v_ax3 = T.axis.remap("SSSS", [ax0, ax1, ax2, ax3])    # <-- axes: 4 spatial (S), 0 reduction (R)
            T.reads(T_multiply_intermediate[v_ax0, v_ax1, v_ax2, v_ax3], expand_dims_intermediate_1[v_ax0, v_ax1, T.int64(0), T.int64(0)])    # <-- buffer regions read
            T.writes(T_add_intermediate[v_ax0, v_ax1, v_ax2, v_ax3])    # <-- buffer region written
            T_add_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] = T_multiply_intermediate[v_ax0, v_ax1, v_ax2, v_ax3] + expand_dims_intermediate_1[v_ax0, v_ax1, T.int64(0), T.int64(0)]
    for i0, i1, i2, i3 in T.grid(T.int64(1), T.int64(64), T.int64(56), T.int64(56)):    # <-- serial loop nest
        with T.sblock("compute"):    # <-- block: one unit of computation
            v_i0, v_i1, v_i2, v_i3 = T.axis.remap("SSSS", [i0, i1, i2, i3])    # <-- axes: 4 spatial (S), 0 reduction (R)
            T.reads(T_add_intermediate[v_i0, v_i1, v_i2, v_i3])    # <-- buffer regions read
            T.writes(compute_intermediate[v_i0, v_i1, v_i2, v_i3])    # <-- buffer region written
            compute_intermediate[v_i0, v_i1, v_i2, v_i3] = T.max(T_add_intermediate[v_i0, v_i1, v_i2, v_i3], T.float32(0.0))