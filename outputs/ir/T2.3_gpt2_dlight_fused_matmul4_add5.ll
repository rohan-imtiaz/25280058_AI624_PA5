define internal fastcc i32 @fused_matmul4_add5_compute_(ptr noalias align 64 %lv88, ptr noalias align 64 %p_m_transformer_h_0_mlp_c_fc_weight, ptr noalias align 64 %p_m_transformer_h_0_mlp_c_fc_bias, ptr noalias align 64 %T_add) unnamed_addr #4 !dbg !909 {
entry:
    #dbg_value(ptr %lv88, !911, !DIExpression(), !915)
    #dbg_value(ptr %p_m_transformer_h_0_mlp_c_fc_weight, !912, !DIExpression(), !915)
    #dbg_value(ptr %p_m_transformer_h_0_mlp_c_fc_bias, !913, !DIExpression(), !915)
    #dbg_value(ptr %T_add, !914, !DIExpression(), !915)
  %0 = alloca %closure_loop_parallel_ax0_ax1_fused.0, align 8, !dbg !915
  store ptr %lv88, ptr %0, align 8, !dbg !915
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !915
  store ptr %p_m_transformer_h_0_mlp_c_fc_weight, ptr %1, align 8, !dbg !915
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !915
  store ptr %T_add, ptr %2, align 8, !dbg !915
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !915
  store ptr %p_m_transformer_h_0_mlp_c_fc_bias, ptr %3, align 8, !dbg !915
  %4 = load ptr, ptr @__TVMBackendParallelLaunch, align 8, !dbg !915, !tbaa !837
  %5 = call i32 %4(ptr nonnull @__tvm_parallel_lambda.138, ptr nonnull %0, i32 0), !dbg !915
  ret i32 %5, !dbg !915
}
