define internal fastcc range(i32 -1, 1) i32 @fused_matmul4_add5_compute_(i32 %dev_id, ptr noalias readonly align 64 captures(none) %lv88, ptr noalias readonly align 64 captures(none) %p_m_transformer_h_0_mlp_c_fc_weight, ptr noalias readonly align 64 captures(none) %p_m_transformer_h_0_mlp_c_fc_bias, ptr noalias writeonly align 64 captures(none) %T_add) unnamed_addr #4 !dbg !915 {
entry:
    #dbg_value(i32 %dev_id, !917, !DIExpression(), !922)
    #dbg_value(ptr %lv88, !918, !DIExpression(), !922)
    #dbg_value(ptr %p_m_transformer_h_0_mlp_c_fc_weight, !919, !DIExpression(), !922)
    #dbg_value(ptr %p_m_transformer_h_0_mlp_c_fc_bias, !920, !DIExpression(), !922)
    #dbg_value(ptr %T_add, !921, !DIExpression(), !922)
  %0 = load ptr, ptr @__TVMBackendAllocWorkspace, align 8, !dbg !922, !tbaa !837
  %matmul = tail call ptr %0(i32 1, i32 %dev_id, i64 1572864, i32 2, i32 32), !dbg !922
    #dbg_declare(ptr %matmul, !923, !DIExpression(), !922)
  %1 = icmp eq ptr %matmul, null, !dbg !922
  br i1 %1, label %common.ret, label %for_begin_i1.preheader, !dbg !922, !prof !16

common.ret:                                       ; preds = %for_end_ax0, %entry
  %common.ret.op = phi i32 [ -1, %entry ], [ %., %for_end_ax0 ]
  ret i32 %common.ret.op, !dbg !922

for_begin_i1.preheader:                           ; preds = %entry, %for_end_i1
  %indvars.iv18 = phi i64 [ %indvars.iv.next19, %for_end_i1 ], [ 0, %entry ]
    #dbg_value(i64 %indvars.iv18, !924, !DIExpression(), !922)
  %2 = mul nuw nsw i64 %indvars.iv18, 768
    #dbg_value(i32 0, !925, !DIExpression(), !922)
  %.phi.trans.insert = getelementptr inbounds nuw float, ptr %lv88, i64 %2
  %.pre = load float, ptr %.phi.trans.insert, align 64, !dbg !922, !tbaa !926
  %.idx = mul nuw nsw i64 %indvars.iv18, 12288
  %invariant.gep34 = getelementptr inbounds nuw i8, ptr %matmul, i64 %.idx, !dbg !922
  %invariant.gep = getelementptr inbounds nuw float, ptr %lv88, i64 %2
  br label %for_body_k.peel.next, !dbg !922

for_body_k.peel.next:                             ; preds = %for_end_k, %for_begin_i1.preheader
  %indvars.iv13 = phi i64 [ 0, %for_begin_i1.preheader ], [ %indvars.iv.next14, %for_end_k ]
    #dbg_value(i64 %indvars.iv13, !925, !DIExpression(), !922)
    #dbg_value(i32 0, !928, !DIExpression(), !922)
  %gep35 = getelementptr inbounds nuw float, ptr %invariant.gep34, i64 %indvars.iv13
    #dbg_value(!DIArgList(i64 %indvars.iv13, i64 %indvars.iv18), !929, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 3072, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !922)
    #dbg_value(i64 1, !928, !DIExpression(), !922)
  %3 = getelementptr inbounds nuw float, ptr %p_m_transformer_h_0_mlp_c_fc_weight, i64 %indvars.iv13, !dbg !922
  %4 = load float, ptr %3, align 4, !dbg !922, !tbaa !930
  %5 = tail call float @llvm.fmuladd.f32(float %.pre, float %4, float 0.000000e+00), !dbg !922
  %invariant.gep32 = getelementptr inbounds nuw float, ptr %p_m_transformer_h_0_mlp_c_fc_weight, i64 %indvars.iv13, !dbg !922
  br label %for_body_k, !dbg !922

for_end_i1:                                       ; preds = %for_end_k
  %indvars.iv.next19 = add nuw nsw i64 %indvars.iv18, 1, !dbg !922
    #dbg_value(i64 %indvars.iv.next19, !924, !DIExpression(), !922)
  %exitcond21.not = icmp eq i64 %indvars.iv.next19, 128, !dbg !922
  br i1 %exitcond21.not, label %for_begin_ax1.preheader, label %for_begin_i1.preheader, !dbg !922, !prof !822

for_body_k:                                       ; preds = %for_body_k.7, %for_body_k.peel.next
  %indvars.iv = phi i64 [ 1, %for_body_k.peel.next ], [ %indvars.iv.next.7, %for_body_k.7 ]
  %6 = phi float [ %5, %for_body_k.peel.next ], [ %30, %for_body_k.7 ]
    #dbg_value(i64 %indvars.iv, !928, !DIExpression(), !922)
    #dbg_value(!DIArgList(i64 %indvars.iv13, i64 %indvars.iv18), !929, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 3072, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !922)
  %gep = getelementptr inbounds nuw float, ptr %invariant.gep, i64 %indvars.iv, !dbg !922
  %7 = load float, ptr %gep, align 4, !dbg !922, !tbaa !926
  %.idx31 = mul nuw nsw i64 %indvars.iv, 12288, !dbg !922
  %gep33 = getelementptr inbounds nuw i8, ptr %invariant.gep32, i64 %.idx31, !dbg !922
  %8 = load float, ptr %gep33, align 4, !dbg !922, !tbaa !930
  %9 = tail call float @llvm.fmuladd.f32(float %7, float %8, float %6), !dbg !922
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !922
    #dbg_value(i64 %indvars.iv.next, !928, !DIExpression(), !922)
  %gep.1 = getelementptr inbounds nuw float, ptr %invariant.gep, i64 %indvars.iv.next, !dbg !922
  %10 = load float, ptr %gep.1, align 4, !dbg !922, !tbaa !926
  %.idx31.1 = mul nuw nsw i64 %indvars.iv.next, 12288, !dbg !922
  %gep33.1 = getelementptr inbounds nuw i8, ptr %invariant.gep32, i64 %.idx31.1, !dbg !922
  %11 = load float, ptr %gep33.1, align 4, !dbg !922, !tbaa !930
  %12 = tail call float @llvm.fmuladd.f32(float %10, float %11, float %9), !dbg !922
  %indvars.iv.next.1 = add nuw nsw i64 %indvars.iv, 2, !dbg !922
    #dbg_value(i64 %indvars.iv.next.1, !928, !DIExpression(), !922)
  %gep.2 = getelementptr inbounds nuw float, ptr %invariant.gep, i64 %indvars.iv.next.1, !dbg !922
  %13 = load float, ptr %gep.2, align 4, !dbg !922, !tbaa !926
  %.idx31.2 = mul nuw nsw i64 %indvars.iv.next.1, 12288, !dbg !922
  %gep33.2 = getelementptr inbounds nuw i8, ptr %invariant.gep32, i64 %.idx31.2, !dbg !922
  %14 = load float, ptr %gep33.2, align 4, !dbg !922, !tbaa !930
  %15 = tail call float @llvm.fmuladd.f32(float %13, float %14, float %12), !dbg !922
  %indvars.iv.next.2 = add nuw nsw i64 %indvars.iv, 3, !dbg !922
    #dbg_value(i64 %indvars.iv.next.2, !928, !DIExpression(), !922)
  %gep.3 = getelementptr inbounds nuw float, ptr %invariant.gep, i64 %indvars.iv.next.2, !dbg !922
  %16 = load float, ptr %gep.3, align 4, !dbg !922, !tbaa !926
  %.idx31.3 = mul nuw nsw i64 %indvars.iv.next.2, 12288, !dbg !922
  %gep33.3 = getelementptr inbounds nuw i8, ptr %invariant.gep32, i64 %.idx31.3, !dbg !922
  %17 = load float, ptr %gep33.3, align 4, !dbg !922, !tbaa !930
  %18 = tail call float @llvm.fmuladd.f32(float %16, float %17, float %15), !dbg !922
  %indvars.iv.next.3 = add nuw nsw i64 %indvars.iv, 4, !dbg !922
    #dbg_value(i64 %indvars.iv.next.3, !928, !DIExpression(), !922)
  %gep.4 = getelementptr inbounds nuw float, ptr %invariant.gep, i64 %indvars.iv.next.3, !dbg !922
  %19 = load float, ptr %gep.4, align 4, !dbg !922, !tbaa !926
  %.idx31.4 = mul nuw nsw i64 %indvars.iv.next.3, 12288, !dbg !922
  %gep33.4 = getelementptr inbounds nuw i8, ptr %invariant.gep32, i64 %.idx31.4, !dbg !922
  %20 = load float, ptr %gep33.4, align 4, !dbg !922, !tbaa !930
  %21 = tail call float @llvm.fmuladd.f32(float %19, float %20, float %18), !dbg !922
  %indvars.iv.next.4 = add nuw nsw i64 %indvars.iv, 5, !dbg !922
    #dbg_value(i64 %indvars.iv.next.4, !928, !DIExpression(), !922)
  %gep.5 = getelementptr inbounds nuw float, ptr %invariant.gep, i64 %indvars.iv.next.4, !dbg !922
  %22 = load float, ptr %gep.5, align 4, !dbg !922, !tbaa !926
  %.idx31.5 = mul nuw nsw i64 %indvars.iv.next.4, 12288, !dbg !922
  %gep33.5 = getelementptr inbounds nuw i8, ptr %invariant.gep32, i64 %.idx31.5, !dbg !922
  %23 = load float, ptr %gep33.5, align 4, !dbg !922, !tbaa !930
  %24 = tail call float @llvm.fmuladd.f32(float %22, float %23, float %21), !dbg !922
  %indvars.iv.next.5 = add nuw nsw i64 %indvars.iv, 6, !dbg !922
    #dbg_value(i64 %indvars.iv.next.5, !928, !DIExpression(), !922)
  %gep.6 = getelementptr inbounds nuw float, ptr %invariant.gep, i64 %indvars.iv.next.5, !dbg !922
  %25 = load float, ptr %gep.6, align 4, !dbg !922, !tbaa !926
  %.idx31.6 = mul nuw nsw i64 %indvars.iv.next.5, 12288, !dbg !922
  %gep33.6 = getelementptr inbounds nuw i8, ptr %invariant.gep32, i64 %.idx31.6, !dbg !922
  %26 = load float, ptr %gep33.6, align 4, !dbg !922, !tbaa !930
  %27 = tail call float @llvm.fmuladd.f32(float %25, float %26, float %24), !dbg !922
  %indvars.iv.next.6 = add nuw nsw i64 %indvars.iv, 7, !dbg !922
    #dbg_value(i64 %indvars.iv.next.6, !928, !DIExpression(), !922)
  %exitcond.not.6 = icmp eq i64 %indvars.iv.next.6, 768, !dbg !922
  br i1 %exitcond.not.6, label %for_end_k, label %for_body_k.7, !dbg !922, !prof !822, !llvm.loop !932

for_body_k.7:                                     ; preds = %for_body_k
    #dbg_value(i64 %indvars.iv.next.6, !928, !DIExpression(), !922)
    #dbg_value(!DIArgList(i64 %indvars.iv13, i64 %indvars.iv18), !929, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 3072, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !922)
  %gep.7 = getelementptr inbounds nuw float, ptr %invariant.gep, i64 %indvars.iv.next.6, !dbg !922
  %28 = load float, ptr %gep.7, align 4, !dbg !922, !tbaa !926
  %.idx31.7 = mul nuw nsw i64 %indvars.iv.next.6, 12288, !dbg !922
  %gep33.7 = getelementptr inbounds nuw i8, ptr %invariant.gep32, i64 %.idx31.7, !dbg !922
  %29 = load float, ptr %gep33.7, align 4, !dbg !922, !tbaa !930
  %30 = tail call float @llvm.fmuladd.f32(float %28, float %29, float %27), !dbg !922
  %indvars.iv.next.7 = add nuw nsw i64 %indvars.iv, 8, !dbg !922
    #dbg_value(i64 %indvars.iv.next.7, !928, !DIExpression(), !922)
  br label %for_body_k, !dbg !922

for_end_k:                                        ; preds = %for_body_k
  store float %27, ptr %gep35, align 4, !dbg !922, !tbaa !933
  %indvars.iv.next14 = add nuw nsw i64 %indvars.iv13, 1, !dbg !922
    #dbg_value(i64 %indvars.iv.next14, !925, !DIExpression(), !922)
  %exitcond17.not = icmp eq i64 %indvars.iv.next14, 3072, !dbg !922
  br i1 %exitcond17.not, label %for_end_i1, label %for_body_k.peel.next, !dbg !922, !prof !822

for_begin_ax1.preheader:                          ; preds = %for_end_i1, %for_end_ax1
  %indvars.iv27 = phi i64 [ %indvars.iv.next28, %for_end_ax1 ], [ 0, %for_end_i1 ]
    #dbg_value(i64 %indvars.iv27, !935, !DIExpression(), !922)
  %31 = mul nuw nsw i64 %indvars.iv27, 3072
    #dbg_value(i32 0, !936, !DIExpression(), !922)
  br label %vector.body, !dbg !922

vector.body:                                      ; preds = %vector.body, %for_begin_ax1.preheader
  %index = phi i64 [ 0, %for_begin_ax1.preheader ], [ %index.next.1, %vector.body ], !dbg !922
  %32 = add nuw nsw i64 %index, %31, !dbg !922
  %33 = getelementptr inbounds nuw float, ptr %matmul, i64 %32, !dbg !922
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 32, !dbg !922
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 64, !dbg !922
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 96, !dbg !922
  %wide.load = load <8 x float>, ptr %33, align 4, !dbg !922, !tbaa !933
  %wide.load36 = load <8 x float>, ptr %34, align 4, !dbg !922, !tbaa !933
  %wide.load37 = load <8 x float>, ptr %35, align 4, !dbg !922, !tbaa !933
  %wide.load38 = load <8 x float>, ptr %36, align 4, !dbg !922, !tbaa !933
  %37 = getelementptr inbounds nuw float, ptr %p_m_transformer_h_0_mlp_c_fc_bias, i64 %index, !dbg !922
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 32, !dbg !922
  %39 = getelementptr inbounds nuw i8, ptr %37, i64 64, !dbg !922
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 96, !dbg !922
  %wide.load39 = load <8 x float>, ptr %37, align 64, !dbg !922, !tbaa !937
  %wide.load40 = load <8 x float>, ptr %38, align 32, !dbg !922, !tbaa !937
  %wide.load41 = load <8 x float>, ptr %39, align 64, !dbg !922, !tbaa !937
  %wide.load42 = load <8 x float>, ptr %40, align 32, !dbg !922, !tbaa !937
  %41 = fadd <8 x float> %wide.load, %wide.load39, !dbg !922
  %42 = fadd <8 x float> %wide.load36, %wide.load40, !dbg !922
  %43 = fadd <8 x float> %wide.load37, %wide.load41, !dbg !922
  %44 = fadd <8 x float> %wide.load38, %wide.load42, !dbg !922
  %45 = getelementptr inbounds nuw float, ptr %T_add, i64 %32, !dbg !922
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 32, !dbg !922
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 64, !dbg !922
  %48 = getelementptr inbounds nuw i8, ptr %45, i64 96, !dbg !922
  store <8 x float> %41, ptr %45, align 64, !dbg !922, !tbaa !939
  store <8 x float> %42, ptr %46, align 32, !dbg !922, !tbaa !939
  store <8 x float> %43, ptr %47, align 64, !dbg !922, !tbaa !939
  store <8 x float> %44, ptr %48, align 32, !dbg !922, !tbaa !939
  %index.next = or disjoint i64 %index, 32, !dbg !922
  %49 = add nuw nsw i64 %index.next, %31, !dbg !922
  %50 = getelementptr inbounds nuw float, ptr %matmul, i64 %49, !dbg !922
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 32, !dbg !922
  %52 = getelementptr inbounds nuw i8, ptr %50, i64 64, !dbg !922
  %53 = getelementptr inbounds nuw i8, ptr %50, i64 96, !dbg !922
  %wide.load.1 = load <8 x float>, ptr %50, align 4, !dbg !922, !tbaa !933
  %wide.load36.1 = load <8 x float>, ptr %51, align 4, !dbg !922, !tbaa !933
  %wide.load37.1 = load <8 x float>, ptr %52, align 4, !dbg !922, !tbaa !933
  %wide.load38.1 = load <8 x float>, ptr %53, align 4, !dbg !922, !tbaa !933
  %54 = getelementptr inbounds nuw float, ptr %p_m_transformer_h_0_mlp_c_fc_bias, i64 %index.next, !dbg !922
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 32, !dbg !922
  %56 = getelementptr inbounds nuw i8, ptr %54, i64 64, !dbg !922
  %57 = getelementptr inbounds nuw i8, ptr %54, i64 96, !dbg !922
  %wide.load39.1 = load <8 x float>, ptr %54, align 64, !dbg !922, !tbaa !937
  %wide.load40.1 = load <8 x float>, ptr %55, align 32, !dbg !922, !tbaa !937
  %wide.load41.1 = load <8 x float>, ptr %56, align 64, !dbg !922, !tbaa !937
  %wide.load42.1 = load <8 x float>, ptr %57, align 32, !dbg !922, !tbaa !937
  %58 = fadd <8 x float> %wide.load.1, %wide.load39.1, !dbg !922
  %59 = fadd <8 x float> %wide.load36.1, %wide.load40.1, !dbg !922
  %60 = fadd <8 x float> %wide.load37.1, %wide.load41.1, !dbg !922
  %61 = fadd <8 x float> %wide.load38.1, %wide.load42.1, !dbg !922
  %62 = getelementptr inbounds nuw float, ptr %T_add, i64 %49, !dbg !922
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 32, !dbg !922
  %64 = getelementptr inbounds nuw i8, ptr %62, i64 64, !dbg !922
  %65 = getelementptr inbounds nuw i8, ptr %62, i64 96, !dbg !922
  store <8 x float> %58, ptr %62, align 64, !dbg !922, !tbaa !939
  store <8 x float> %59, ptr %63, align 32, !dbg !922, !tbaa !939
  store <8 x float> %60, ptr %64, align 64, !dbg !922, !tbaa !939
  store <8 x float> %61, ptr %65, align 32, !dbg !922, !tbaa !939
  %index.next.1 = add nuw nsw i64 %index, 64, !dbg !922
  %66 = icmp eq i64 %index.next.1, 3072, !dbg !922
  br i1 %66, label %for_end_ax1, label %vector.body, !dbg !922, !prof !912, !llvm.loop !941

for_end_ax0:                                      ; preds = %for_end_ax1
  %67 = load ptr, ptr @__TVMBackendFreeWorkspace, align 8, !dbg !922, !tbaa !837
  %68 = tail call i32 %67(i32 1, i32 %dev_id, ptr nonnull %matmul), !dbg !922
  %.not = icmp ne i32 %68, 0, !dbg !922
  %. = sext i1 %.not to i32, !dbg !922
  br label %common.ret, !dbg !922

for_end_ax1:                                      ; preds = %vector.body
  %indvars.iv.next28 = add nuw nsw i64 %indvars.iv27, 1, !dbg !922
    #dbg_value(i64 %indvars.iv.next28, !935, !DIExpression(), !922)
  %exitcond30.not = icmp eq i64 %indvars.iv.next28, 128, !dbg !922
  br i1 %exitcond30.not, label %for_end_ax0, label %for_begin_ax1.preheader, !dbg !922, !prof !822
}
