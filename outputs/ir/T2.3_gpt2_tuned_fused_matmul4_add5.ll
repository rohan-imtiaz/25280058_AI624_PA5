define internal fastcc i32 @fused_matmul4_add5_compute_(ptr noalias align 64 %lv88, ptr noalias align 64 %p_m_transformer_h_0_mlp_c_fc_weight, ptr noalias align 64 %p_m_transformer_h_0_mlp_c_fc_bias, ptr noalias align 64 %T_add, i32 %dev_id) unnamed_addr #4 !dbg !1103 {
entry:
    #dbg_value(ptr %lv88, !1105, !DIExpression(), !1110)
    #dbg_value(ptr %p_m_transformer_h_0_mlp_c_fc_weight, !1106, !DIExpression(), !1110)
    #dbg_value(ptr %p_m_transformer_h_0_mlp_c_fc_bias, !1107, !DIExpression(), !1110)
    #dbg_value(ptr %T_add, !1108, !DIExpression(), !1110)
    #dbg_value(i32 %dev_id, !1109, !DIExpression(), !1110)
  %0 = alloca %closure_loop_parallel_i0_0_i1_0_i0_1_fused_fused, align 8, !dbg !1110
  store i32 %dev_id, ptr %0, align 8, !dbg !1110
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1110
  store ptr %lv88, ptr %1, align 8, !dbg !1110
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1110
  store ptr %p_m_transformer_h_0_mlp_c_fc_weight, ptr %2, align 8, !dbg !1110
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1110
  store ptr %T_add, ptr %3, align 8, !dbg !1110
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1110
  store ptr %p_m_transformer_h_0_mlp_c_fc_bias, ptr %4, align 8, !dbg !1110
  %5 = load ptr, ptr @__TVMBackendParallelLaunch, align 8, !dbg !1110, !tbaa !837
  %6 = call i32 %5(ptr nonnull @__tvm_parallel_lambda.138, ptr nonnull %0, i32 0), !dbg !1110
  ret i32 %6, !dbg !1110
}
