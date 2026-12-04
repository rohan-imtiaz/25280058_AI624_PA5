define internal fastcc i32 @fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_(i32 %dev_id, ptr noalias align 64 %lv4, ptr noalias align 64 %p_layer1_0_conv1_weight, ptr noalias align 64 %param_0, ptr noalias align 64 %param_1, ptr noalias align 64 %p_layer1_0_bn1_weight, ptr noalias align 64 %p_layer1_0_bn1_bias, ptr noalias align 64 %compute) unnamed_addr #3 !dbg !1561 {
entry:
    #dbg_value(i32 %dev_id, !1565, !DIExpression(), !1573)
    #dbg_value(ptr %lv4, !1566, !DIExpression(), !1573)
    #dbg_value(ptr %p_layer1_0_conv1_weight, !1567, !DIExpression(), !1573)
    #dbg_value(ptr %param_0, !1568, !DIExpression(), !1573)
    #dbg_value(ptr %param_1, !1569, !DIExpression(), !1573)
    #dbg_value(ptr %p_layer1_0_bn1_weight, !1570, !DIExpression(), !1573)
    #dbg_value(ptr %p_layer1_0_bn1_bias, !1571, !DIExpression(), !1573)
    #dbg_value(ptr %compute, !1572, !DIExpression(), !1573)
  %0 = alloca %closure_loop_parallel_nn_0_ff_0_yy_0_fused, align 8, !dbg !1573
  %1 = alloca %closure_loop_parallel_i0_i1_fused, align 8, !dbg !1573
  %2 = load ptr, ptr @__TVMBackendAllocWorkspace, align 8, !dbg !1573, !tbaa !791
  %pad_temp = tail call ptr %2(i32 1, i32 %dev_id, i64 861184, i32 2, i32 32), !dbg !1573
    #dbg_declare(ptr %pad_temp, !1574, !DIExpression(), !1573)
    #dbg_declare(ptr %pad_temp, !1574, !DIExpression(), !1573)
  %3 = icmp eq ptr %pad_temp, null, !dbg !1573
  br i1 %3, label %common.ret, label %if_end, !dbg !1573, !prof !16

common.ret:                                       ; preds = %call_end2, %call_end, %if_end, %entry
  %common.ret.op = phi i32 [ %16, %call_end ], [ -1, %entry ], [ %6, %if_end ], [ %., %call_end2 ]
  ret i32 %common.ret.op, !dbg !1573

if_end:                                           ; preds = %entry
  store ptr %pad_temp, ptr %1, align 8, !dbg !1573
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1573
  store ptr %lv4, ptr %4, align 8, !dbg !1573
  %5 = load ptr, ptr @__TVMBackendParallelLaunch, align 8, !dbg !1573, !tbaa !791
  %6 = call i32 %5(ptr nonnull @__tvm_parallel_lambda.135, ptr nonnull %1, i32 0), !dbg !1573
  %7 = icmp eq i32 %6, 0, !dbg !1573
  br i1 %7, label %call_end, label %common.ret, !dbg !1573, !prof !16

call_end:                                         ; preds = %if_end
  store i32 %dev_id, ptr %0, align 8, !dbg !1573
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1573
  store ptr %pad_temp, ptr %8, align 8, !dbg !1573
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1573
  store ptr %p_layer1_0_conv1_weight, ptr %9, align 8, !dbg !1573
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1573
  store ptr %compute, ptr %10, align 8, !dbg !1573
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1573
  store ptr %param_0, ptr %11, align 8, !dbg !1573
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1573
  store ptr %param_1, ptr %12, align 8, !dbg !1573
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1573
  store ptr %p_layer1_0_bn1_weight, ptr %13, align 8, !dbg !1573
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1573
  store ptr %p_layer1_0_bn1_bias, ptr %14, align 8, !dbg !1573
  %15 = load ptr, ptr @__TVMBackendParallelLaunch, align 8, !dbg !1573, !tbaa !791
  %16 = call i32 %15(ptr nonnull @__tvm_parallel_lambda.136, ptr nonnull %0, i32 0), !dbg !1573
  %17 = icmp eq i32 %16, 0, !dbg !1573
  br i1 %17, label %call_end2, label %common.ret, !dbg !1573, !prof !16

call_end2:                                        ; preds = %call_end
  %18 = load ptr, ptr @__TVMBackendFreeWorkspace, align 8, !dbg !1573, !tbaa !791
  %19 = call i32 %18(i32 1, i32 %dev_id, ptr nonnull %pad_temp), !dbg !1573
  %.not = icmp ne i32 %19, 0, !dbg !1573
  %. = sext i1 %.not to i32, !dbg !1573
  br label %common.ret, !dbg !1573
}
