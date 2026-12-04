# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis

@T.prim_func(private=True, s_tir=True)
def main(lv4: T.Buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)), "float32"), p_layer1_0_conv1_weight: T.Buffer((T.int64(64), T.int64(64), T.int64(3), T.int64(3)), "float32"), param_0: T.Buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)), "float32"), param_1: T.Buffer((T.int64(1), T.int64(64), T.int64(1), T.int64(1)), "float32"), p_layer1_0_bn1_weight: T.Buffer((T.int64(64),), "float32"), p_layer1_0_bn1_bias: T.Buffer((T.int64(64),), "float32"), compute_intermediate: T.Buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)), "float32")):    # <-- kernel (PrimFunc): its arguments are the input/output buffers
    T.func_attr({"tirx.is_scheduled": True, "tirx.noalias": True})
    # with T.sblock("root"):    # <-- block: one unit of computation
    pad_temp = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(58), T.int64(58)))
    conv2d_nchw_intermediate = T.sblock_alloc_buffer((T.int64(1), T.int64(64), T.int64(56), T.int64(56)))
    for i0_i1_fused in T.parallel(T.int64(64)):    # <-- parallel loop -> TVMBackendParallelLaunch (multi-core)
        for i2 in range(T.int64(58)):    # <-- loop
            for i3_fused in T.vectorized(T.int64(58)):    # <-- vectorized loop -> SIMD instructions
                with T.sblock("pad_temp"):    # <-- block: one unit of computation
                    v_i0 = T.axis.spatial(T.int64(1), T.int64(0))    # <-- spatial axis
                    v_i1, v_i2, v_i3 = T.axis.remap("SSS", [i0_i1_fused, i2, i3_fused])    # <-- axes: 3 spatial (S), 0 reduction (R)
                    T.reads(lv4[v_i0, v_i1, v_i2 - T.int64(1), v_i3 - T.int64(1)])    # <-- buffer regions read
                    T.writes(pad_temp[v_i0, v_i1, v_i2, v_i3])    # <-- buffer region written
                    pad_temp[v_i0, v_i1, v_i2, v_i3] = T.if_then_else(T.int64(1) <= v_i2 and v_i2 < T.int64(57) and T.int64(1) <= v_i3 and v_i3 < T.int64(57), lv4[v_i0, v_i1, v_i2 - T.int64(1), v_i3 - T.int64(1)], T.float32(0.0))
    for nn_0_ff_0_yy_0_fused in T.parallel(T.int64(56), annotations={"pragma_auto_unroll_max_step": 16, "pragma_unroll_explicit": 1}):    # <-- parallel loop -> TVMBackendParallelLaunch (multi-core)
        for xx_0, nn_1, ff_1, yy_1, xx_1 in T.grid(T.int64(1), T.int64(1), T.int64(4), T.int64(1), T.int64(2)):    # <-- serial loop nest
            for nn_2_init, ff_2_init, yy_2_init, xx_2_init, nn_3_init, ff_3_init, yy_3_init in T.grid(T.int64(1), T.int64(2), T.int64(8), T.int64(7), T.int64(1), T.int64(1), T.int64(1)):    # <-- serial loop nest
                for xx_3_fused_init in T.vectorized(T.int64(4)):    # <-- vectorized loop -> SIMD instructions
                    with T.sblock("conv2d_nchw_init"):    # <-- block: one unit of computation
                        v_nn = T.axis.spatial(T.int64(1), nn_1 + nn_2_init + nn_3_init)    # <-- spatial axis
                        v_ff = T.axis.spatial(T.int64(64), nn_0_ff_0_yy_0_fused // T.int64(7) * T.int64(8) + ff_1 * T.int64(2) + ff_2_init + ff_3_init)    # <-- spatial axis
                        v_yy = T.axis.spatial(T.int64(56), nn_0_ff_0_yy_0_fused % T.int64(7) * T.int64(8) + yy_1 * T.int64(8) + yy_2_init + yy_3_init)    # <-- spatial axis
                        v_xx = T.axis.spatial(T.int64(56), xx_0 * T.int64(56) + xx_1 * T.int64(28) + xx_2_init * T.int64(4) + xx_3_fused_init)    # <-- spatial axis
                        T.reads()    # <-- buffer regions read
                        T.writes(conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx])    # <-- buffer region written
                        T.sblock_attr({"meta_schedule.tiling_structure": "SSRSRS"})
                        conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx] = T.float32(0.0)
            for rc_0, ry_0, rx_0, nn_2, ff_2, yy_2, xx_2, rc_1, ry_1, rx_1, nn_3, ff_3, yy_3 in T.grid(T.int64(8), T.int64(3), T.int64(3), T.int64(1), T.int64(2), T.int64(8), T.int64(7), T.int64(8), T.int64(1), T.int64(1), T.int64(1), T.int64(1), T.int64(1)):    # <-- serial loop nest
                for xx_3_fused in T.vectorized(T.int64(4)):    # <-- vectorized loop -> SIMD instructions
                    with T.sblock("conv2d_nchw_update"):    # <-- block: one unit of computation
                        v_nn = T.axis.spatial(T.int64(1), nn_1 + nn_2 + nn_3)    # <-- spatial axis
                        v_ff = T.axis.spatial(T.int64(64), nn_0_ff_0_yy_0_fused // T.int64(7) * T.int64(8) + ff_1 * T.int64(2) + ff_2 + ff_3)    # <-- spatial axis
                        v_yy = T.axis.spatial(T.int64(56), nn_0_ff_0_yy_0_fused % T.int64(7) * T.int64(8) + yy_1 * T.int64(8) + yy_2 + yy_3)    # <-- spatial axis
                        v_xx = T.axis.spatial(T.int64(56), xx_0 * T.int64(56) + xx_1 * T.int64(28) + xx_2 * T.int64(4) + xx_3_fused)    # <-- spatial axis
                        v_rc = T.axis.reduce(T.int64(64), rc_0 * T.int64(8) + rc_1)    # <-- reduction axis
                        v_ry = T.axis.reduce(T.int64(3), ry_0 + ry_1)    # <-- reduction axis
                        v_rx = T.axis.reduce(T.int64(3), rx_0 + rx_1)    # <-- reduction axis
                        T.reads(conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx], pad_temp[v_nn, v_rc, v_yy + v_ry, v_xx + v_rx], p_layer1_0_conv1_weight[v_ff, v_rc, v_ry, v_rx])    # <-- buffer regions read
                        T.writes(conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx])    # <-- buffer region written
                        T.sblock_attr({"meta_schedule.tiling_structure": "SSRSRS"})
                        conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx] = conv2d_nchw_intermediate[v_nn, v_ff, v_yy, v_xx] + pad_temp[v_nn, v_rc, v_yy + v_ry, v_xx + v_rx] * p_layer1_0_conv1_weight[v_ff, v_rc, v_ry, v_rx]
            for ax0, ax1, ax2 in T.grid(T.int64(1), T.int64(2), T.int64(8)):    # <-- serial loop nest
                for ax3_fused in T.vectorized(T.int64(28)):    # <-- vectorized loop -> SIMD instructions
                    with T.sblock("compute"):    # <-- block: one unit of computation
                        v_i0 = T.axis.spatial(T.int64(1), ax0)    # <-- spatial axis
                        v_i1 = T.axis.spatial(T.int64(64), nn_0_ff_0_yy_0_fused // T.int64(7) * T.int64(8) + ff_1 * T.int64(2) + ax1)    # <-- spatial axis
                        v_i2 = T.axis.spatial(T.int64(56), nn_0_ff_0_yy_0_fused % T.int64(7) * T.int64(8) + ax2)    # <-- spatial axis
                        v_i3 = T.axis.spatial(T.int64(56), xx_1 * T.int64(28) + ax3_fused)    # <-- spatial axis
                        T.reads(conv2d_nchw_intermediate[v_i0, v_i1, v_i2, v_i3], param_0[v_i0, v_i1, T.int64(0), T.int64(0)], param_1[v_i0, v_i1, T.int64(0), T.int64(0)], p_layer1_0_bn1_weight[v_i1], p_layer1_0_bn1_bias[v_i1])    # <-- buffer regions read
                        T.writes(compute_intermediate[v_i0, v_i1, v_i2, v_i3])    # <-- buffer region written
                        compute_intermediate[v_i0, v_i1, v_i2, v_i3] = T.max((conv2d_nchw_intermediate[v_i0, v_i1, v_i2, v_i3] - param_0[v_i0, v_i1, T.int64(0), T.int64(0)]) / param_1[v_i0, v_i1, T.int64(0), T.int64(0)] * p_layer1_0_bn1_weight[v_i1] + p_layer1_0_bn1_bias[v_i1], T.float32(0.0))