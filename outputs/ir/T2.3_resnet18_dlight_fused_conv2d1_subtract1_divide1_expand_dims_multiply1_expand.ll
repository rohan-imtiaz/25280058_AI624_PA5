define internal fastcc i32 @fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_(ptr noalias align 64 %lv4, ptr noalias align 64 %p_layer1_0_conv1_weight, ptr noalias align 64 %param_0, ptr noalias align 64 %param_1, ptr noalias align 64 %p_layer1_0_bn1_weight, ptr noalias align 64 %p_layer1_0_bn1_bias, ptr noalias align 64 %compute, i32 %dev_id) unnamed_addr #3 !dbg !896 {
entry:
    #dbg_value(ptr %lv4, !898, !DIExpression(), !906)
    #dbg_value(ptr %p_layer1_0_conv1_weight, !899, !DIExpression(), !906)
    #dbg_value(ptr %param_0, !900, !DIExpression(), !906)
    #dbg_value(ptr %param_1, !901, !DIExpression(), !906)
    #dbg_value(ptr %p_layer1_0_bn1_weight, !902, !DIExpression(), !906)
    #dbg_value(ptr %p_layer1_0_bn1_bias, !903, !DIExpression(), !906)
    #dbg_value(ptr %compute, !904, !DIExpression(), !906)
    #dbg_value(i32 %dev_id, !905, !DIExpression(), !906)
  %0 = alloca %closure_loop_parallel_ax0.1, align 8, !dbg !906
  store i32 %dev_id, ptr %0, align 8, !dbg !906
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !906
  store ptr %p_layer1_0_bn1_bias, ptr %1, align 8, !dbg !906
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !906
  store ptr %p_layer1_0_bn1_weight, ptr %2, align 8, !dbg !906
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !906
  store ptr %lv4, ptr %3, align 8, !dbg !906
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !906
  store ptr %p_layer1_0_conv1_weight, ptr %4, align 8, !dbg !906
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !906
  store ptr %param_0, ptr %5, align 8, !dbg !906
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !906
  store ptr %param_1, ptr %6, align 8, !dbg !906
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !906
  store ptr %compute, ptr %7, align 8, !dbg !906
  %8 = load ptr, ptr @__TVMBackendParallelLaunch, align 8, !dbg !906, !tbaa !792
  %9 = call i32 %8(ptr nonnull @__tvm_parallel_lambda.135, ptr nonnull %0, i32 0), !dbg !906
  ret i32 %9, !dbg !906
}
