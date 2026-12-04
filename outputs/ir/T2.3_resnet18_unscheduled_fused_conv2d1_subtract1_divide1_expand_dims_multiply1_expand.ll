define internal fastcc range(i32 -1, 1) i32 @fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_(i32 %dev_id, ptr noalias readonly align 64 captures(none) %lv4, ptr noalias readonly align 64 captures(none) %p_layer1_0_conv1_weight, ptr noalias readonly align 64 captures(none) %param_0, ptr noalias readonly align 64 captures(none) %param_1, ptr noalias readonly align 64 captures(none) %p_layer1_0_bn1_weight, ptr noalias readonly align 64 captures(none) %p_layer1_0_bn1_bias, ptr noalias writeonly align 64 captures(none) %compute) unnamed_addr #3 !dbg !891 {
entry:
    #dbg_value(i32 %dev_id, !893, !DIExpression(), !901)
    #dbg_value(ptr %lv4, !894, !DIExpression(), !901)
    #dbg_value(ptr %p_layer1_0_conv1_weight, !895, !DIExpression(), !901)
    #dbg_value(ptr %param_0, !896, !DIExpression(), !901)
    #dbg_value(ptr %param_1, !897, !DIExpression(), !901)
    #dbg_value(ptr %p_layer1_0_bn1_weight, !898, !DIExpression(), !901)
    #dbg_value(ptr %p_layer1_0_bn1_bias, !899, !DIExpression(), !901)
    #dbg_value(ptr %compute, !900, !DIExpression(), !901)
  %expand_dims84 = alloca [64 x float], align 16, !dbg !901
  %0 = load ptr, ptr @__TVMBackendAllocWorkspace, align 8, !dbg !901, !tbaa !792
  %pad_temp = tail call ptr %0(i32 1, i32 %dev_id, i64 861184, i32 2, i32 32), !dbg !901
    #dbg_declare(ptr %pad_temp, !902, !DIExpression(), !901)
  %1 = icmp eq ptr %pad_temp, null, !dbg !901
  br i1 %1, label %common.ret, label %if_end, !dbg !901, !prof !16

common.ret:                                       ; preds = %if_end79, %for_end_i165, %if_end, %entry
  %common.ret.op = phi i32 [ -1, %for_end_i165 ], [ -1, %entry ], [ -1, %if_end ], [ %., %if_end79 ]
  ret i32 %common.ret.op, !dbg !901

if_end:                                           ; preds = %entry
  %2 = load ptr, ptr @__TVMBackendAllocWorkspace, align 8, !dbg !901, !tbaa !792
  %conv2d_nchw = tail call ptr %2(i32 1, i32 %dev_id, i64 802816, i32 2, i32 32), !dbg !901
    #dbg_declare(ptr %conv2d_nchw, !903, !DIExpression(), !901)
  %3 = icmp eq ptr %conv2d_nchw, null, !dbg !901
  br i1 %3, label %common.ret, label %for_begin_i2.preheader, !dbg !901, !prof !16

for_begin_i2.preheader:                           ; preds = %if_end, %for_end_i2
  %indvar = phi i64 [ %indvar.next, %for_end_i2 ], [ 0, %if_end ]
  %4 = mul nuw nsw i64 %indvar, 13456
    #dbg_value(i64 %indvar, !904, !DIExpression(), !901)
    #dbg_value(i32 0, !905, !DIExpression(), !901)
  %5 = getelementptr i8, ptr %pad_temp, i64 %4
  %.idx225 = mul i64 %indvar, 12544
  %invariant.gep = getelementptr i8, ptr %lv4, i64 %.idx225, !dbg !901
  %.idx227 = mul nuw nsw i64 %indvar, 13456
  %invariant.gep239 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 %.idx227, !dbg !901
  br label %for_begin_i3.preheader, !dbg !901

for_begin_i3.preheader:                           ; preds = %for_begin_i2.preheader, %for_end_i3
  %indvar118 = phi i64 [ 0, %for_begin_i2.preheader ], [ %indvar.next119, %for_end_i3 ]
    #dbg_value(i64 %indvar118, !905, !DIExpression(), !901)
  %6 = icmp ne i64 %indvar118, 57
  %7 = icmp ne i64 %indvar118, 0
  %8 = and i1 %7, %6
    #dbg_value(i32 0, !906, !DIExpression(), !901)
  %.fr = freeze i1 %8
  br i1 %.fr, label %iter.check, label %for_body_i3.us.preheader

for_body_i3.us.preheader:                         ; preds = %for_begin_i3.preheader
  %9 = mul nuw nsw i64 %indvar118, 232
  %scevgep = getelementptr i8, ptr %5, i64 %9
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(232) %scevgep, i8 0, i64 232, i1 false), !dbg !901, !tbaa !907
    #dbg_value(i64 poison, !906, !DIExpression(), !901)
  br label %for_end_i3, !dbg !901

iter.check:                                       ; preds = %for_begin_i3.preheader
  %.idx = mul i64 %indvar118, 224
  %gep = getelementptr i8, ptr %invariant.gep, i64 %.idx
  %.idx226 = mul nuw nsw i64 %indvar118, 232
  %gep240 = getelementptr inbounds nuw i8, ptr %invariant.gep239, i64 %.idx226
  %10 = getelementptr i8, ptr %gep, i64 -228, !dbg !901
  %11 = getelementptr i8, ptr %gep, i64 -196, !dbg !901
  %wide.masked.load = tail call <8 x float> @llvm.masked.load.v8f32.p0(ptr align 4 %10, <8 x i1> <i1 false, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> <float 0.000000e+00, float poison, float poison, float poison, float poison, float poison, float poison, float poison>), !dbg !901, !tbaa !909
  %unmaskedload = load <8 x float>, ptr %11, align 4, !dbg !901, !tbaa !909
  %12 = getelementptr inbounds nuw i8, ptr %gep240, i64 32, !dbg !901
  store <8 x float> %wide.masked.load, ptr %gep240, align 4, !dbg !901, !tbaa !907
  store <8 x float> %unmaskedload, ptr %12, align 4, !dbg !901, !tbaa !907
  %13 = getelementptr i8, ptr %gep, i64 -164, !dbg !901
  %14 = getelementptr i8, ptr %gep, i64 -132, !dbg !901
  %unmaskedload383 = load <8 x float>, ptr %13, align 4, !dbg !901, !tbaa !909
  %unmaskedload384 = load <8 x float>, ptr %14, align 4, !dbg !901, !tbaa !909
  %15 = getelementptr inbounds nuw i8, ptr %gep240, i64 64, !dbg !901
  %16 = getelementptr inbounds nuw i8, ptr %gep240, i64 96, !dbg !901
  store <8 x float> %unmaskedload383, ptr %15, align 4, !dbg !901, !tbaa !907
  store <8 x float> %unmaskedload384, ptr %16, align 4, !dbg !901, !tbaa !907
  %17 = getelementptr i8, ptr %gep, i64 -100, !dbg !901
  %18 = getelementptr i8, ptr %gep, i64 -68, !dbg !901
  %unmaskedload385 = load <8 x float>, ptr %17, align 4, !dbg !901, !tbaa !909
  %unmaskedload386 = load <8 x float>, ptr %18, align 4, !dbg !901, !tbaa !909
  %19 = getelementptr inbounds nuw i8, ptr %gep240, i64 128, !dbg !901
  %20 = getelementptr inbounds nuw i8, ptr %gep240, i64 160, !dbg !901
  store <8 x float> %unmaskedload385, ptr %19, align 4, !dbg !901, !tbaa !907
  store <8 x float> %unmaskedload386, ptr %20, align 4, !dbg !901, !tbaa !907
  %21 = getelementptr i8, ptr %gep, i64 -36, !dbg !901
  %unmaskedload387 = load <8 x float>, ptr %21, align 4, !dbg !901, !tbaa !909
  %22 = getelementptr inbounds nuw i8, ptr %gep240, i64 192, !dbg !901
  store <8 x float> %unmaskedload387, ptr %22, align 4, !dbg !901, !tbaa !907
    #dbg_value(i64 56, !906, !DIExpression(), !901)
  %23 = getelementptr i8, ptr %gep, i64 -4, !dbg !901
  %24 = load float, ptr %23, align 4, !dbg !901, !tbaa !909
  %25 = getelementptr inbounds nuw i8, ptr %gep240, i64 224, !dbg !901
  store float %24, ptr %25, align 4, !dbg !901, !tbaa !907
    #dbg_value(i64 57, !906, !DIExpression(), !901)
  %26 = getelementptr inbounds nuw i8, ptr %gep240, i64 228, !dbg !901
  store float 0.000000e+00, ptr %26, align 4, !dbg !901, !tbaa !907
    #dbg_value(i64 58, !906, !DIExpression(), !901)
  br label %for_end_i3, !dbg !901

for_end_i2:                                       ; preds = %for_end_i3
  %indvar.next = add nuw nsw i64 %indvar, 1, !dbg !901
    #dbg_value(i64 %indvar.next, !904, !DIExpression(), !901)
  %exitcond125.not = icmp eq i64 %indvar.next, 64, !dbg !901
  br i1 %exitcond125.not, label %for_begin_yy.preheader, label %for_begin_i2.preheader, !dbg !901, !prof !806

for_end_i3:                                       ; preds = %iter.check, %for_body_i3.us.preheader
  %indvar.next119 = add nuw nsw i64 %indvar118, 1, !dbg !901
    #dbg_value(i64 %indvar.next119, !905, !DIExpression(), !901)
  %exitcond123.not = icmp eq i64 %indvar.next119, 58, !dbg !901
  br i1 %exitcond123.not, label %for_end_i2, label %for_begin_i3.preheader, !dbg !901, !prof !806

for_begin_yy.preheader:                           ; preds = %for_end_i2, %for_end_yy
  %indvars.iv150 = phi i64 [ %indvars.iv.next151, %for_end_yy ], [ 0, %for_end_i2 ]
    #dbg_value(i64 %indvars.iv150, !911, !DIExpression(), !901)
  %27 = mul nuw nsw i64 %indvars.iv150, 576
    #dbg_value(i32 0, !912, !DIExpression(), !901)
  %.phi.trans.insert.phi.trans.insert = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %27
  %.pre.pre = load float, ptr %.phi.trans.insert.phi.trans.insert, align 64, !dbg !901, !tbaa !913
  %.idx229 = mul nuw nsw i64 %indvars.iv150, 12544
  %invariant.gep241 = getelementptr inbounds nuw i8, ptr %conv2d_nchw, i64 %.idx229, !dbg !901
  %28 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %27
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 32
  %30 = load float, ptr %29, align 32, !tbaa !913
  %31 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %27
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 28
  %33 = load float, ptr %32, align 4, !tbaa !913
  %34 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %27
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 24
  %36 = load float, ptr %35, align 8, !tbaa !913
  %37 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %27
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 20
  %39 = load float, ptr %38, align 4, !tbaa !913
  %40 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %27
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 16
  %42 = load float, ptr %41, align 16, !tbaa !913
  %43 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %27
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 12
  %45 = load float, ptr %44, align 4, !tbaa !913
  %46 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %27
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 8
  %48 = load float, ptr %47, align 8, !tbaa !913
  %49 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %27
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 4
  %51 = load float, ptr %50, align 4, !tbaa !913
  br label %for_begin_xx.preheader, !dbg !901

for_begin_xx.preheader:                           ; preds = %for_begin_yy.preheader, %for_end_xx
  %indvars.iv146 = phi i64 [ 0, %for_begin_yy.preheader ], [ %53, %for_end_xx ]
    #dbg_value(i64 %indvars.iv146, !912, !DIExpression(), !901)
    #dbg_value(i32 0, !915, !DIExpression(), !901)
  %.idx228 = mul nuw nsw i64 %indvars.iv146, 224
  %gep242 = getelementptr inbounds nuw i8, ptr %invariant.gep241, i64 %.idx228
  %52 = mul nuw nsw i64 %indvars.iv146, 58
  %53 = add nuw nsw i64 %indvars.iv146, 1
  %54 = mul nuw nsw i64 %53, 58
  %55 = mul nuw i64 %indvars.iv146, 58
  %56 = add nuw i64 %55, 116
  br label %for_begin_ry.preheader.peel.next, !dbg !901

for_end_yy:                                       ; preds = %for_end_xx
  %indvars.iv.next151 = add nuw nsw i64 %indvars.iv150, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next151, !911, !DIExpression(), !901)
  %exitcond153.not = icmp eq i64 %indvars.iv.next151, 64, !dbg !901
  br i1 %exitcond153.not, label %for_begin_ax2.preheader, label %for_begin_yy.preheader, !dbg !901, !prof !806

for_begin_ry.preheader.peel.next:                 ; preds = %for_end_rc, %for_begin_xx.preheader
  %indvars.iv141 = phi i64 [ 0, %for_begin_xx.preheader ], [ %indvars.iv.next142, %for_end_rc ]
    #dbg_value(i64 %indvars.iv141, !915, !DIExpression(), !901)
  %57 = getelementptr inbounds nuw float, ptr %gep242, i64 %indvars.iv141
    #dbg_value(i64 0, !916, !DIExpression(), !901)
    #dbg_value(i64 0, !917, !DIExpression(), !901)
    #dbg_value(!DIArgList(i64 %indvars.iv146, i64 %indvars.iv141, i64 %indvars.iv150), !918, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 56, DW_OP_mul, DW_OP_LLVM_arg, 2, DW_OP_constu, 3136, DW_OP_mul, DW_OP_plus, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !901)
    #dbg_value(i64 3, !919, !DIExpression(), !901)
    #dbg_value(i64 1, !917, !DIExpression(), !901)
    #dbg_value(i64 2, !917, !DIExpression(), !901)
    #dbg_value(i64 3, !917, !DIExpression(), !901)
    #dbg_value(i64 1, !916, !DIExpression(), !901)
  %58 = add nuw nsw i64 %indvars.iv141, %56
  %59 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %58, !dbg !901
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 8, !dbg !901
  %61 = load float, ptr %60, align 4, !dbg !901, !tbaa !907
  %62 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %58, !dbg !901
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 4, !dbg !901
  %64 = load float, ptr %63, align 4, !dbg !901, !tbaa !907
  %65 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %58, !dbg !901
  %66 = load float, ptr %65, align 4, !dbg !901, !tbaa !907
  %67 = add nuw nsw i64 %indvars.iv141, %54
  %68 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %67, !dbg !901
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 8, !dbg !901
  %70 = load float, ptr %69, align 4, !dbg !901, !tbaa !907
  %71 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %67, !dbg !901
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 4, !dbg !901
  %73 = load float, ptr %72, align 4, !dbg !901, !tbaa !907
  %74 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %67, !dbg !901
  %75 = load float, ptr %74, align 4, !dbg !901, !tbaa !907
  %76 = add nuw nsw i64 %indvars.iv141, %52
  %77 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %76, !dbg !901
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 8, !dbg !901
  %79 = load float, ptr %78, align 4, !dbg !901, !tbaa !907
  %80 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %76, !dbg !901
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 4, !dbg !901
  %82 = load float, ptr %81, align 4, !dbg !901, !tbaa !907
  %83 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %76, !dbg !901
  %84 = load float, ptr %83, align 4, !dbg !901, !tbaa !907
  %85 = tail call float @llvm.fmuladd.f32(float %84, float %.pre.pre, float 0.000000e+00), !dbg !901
  %86 = tail call float @llvm.fmuladd.f32(float %82, float %51, float %85), !dbg !901
  %87 = tail call float @llvm.fmuladd.f32(float %79, float %48, float %86), !dbg !901
  %88 = tail call float @llvm.fmuladd.f32(float %75, float %45, float %87), !dbg !901
  %89 = tail call float @llvm.fmuladd.f32(float %73, float %42, float %88), !dbg !901
  %90 = tail call float @llvm.fmuladd.f32(float %70, float %39, float %89), !dbg !901
  %91 = tail call float @llvm.fmuladd.f32(float %66, float %36, float %90), !dbg !901
  %92 = tail call float @llvm.fmuladd.f32(float %64, float %33, float %91), !dbg !901
  %93 = tail call float @llvm.fmuladd.f32(float %61, float %30, float %92), !dbg !901
  br label %for_begin_ry.preheader, !dbg !901

for_end_xx:                                       ; preds = %for_end_rc
    #dbg_value(i64 %53, !912, !DIExpression(), !901)
  %exitcond149.not = icmp eq i64 %53, 56, !dbg !901
  br i1 %exitcond149.not, label %for_end_yy, label %for_begin_xx.preheader, !dbg !901, !prof !806

for_begin_ry.preheader:                           ; preds = %for_begin_ry.preheader.peel.next, %for_begin_ry.preheader
  %indvars.iv136 = phi i64 [ 1, %for_begin_ry.preheader.peel.next ], [ %indvars.iv.next137, %for_begin_ry.preheader ]
  %.lcssa91.lcssa9495 = phi float [ %93, %for_begin_ry.preheader.peel.next ], [ %159, %for_begin_ry.preheader ]
    #dbg_value(i64 %indvars.iv136, !916, !DIExpression(), !901)
  %94 = mul nuw nsw i64 %indvars.iv136, 3364
  %95 = add nuw nsw i64 %94, %indvars.iv141
  %96 = mul nuw nsw i64 %indvars.iv136, 9
  %97 = add nuw nsw i64 %96, %27
    #dbg_value(i64 0, !917, !DIExpression(), !901)
  %98 = add nuw nsw i64 %95, %52
    #dbg_value(i64 0, !919, !DIExpression(), !901)
    #dbg_value(!DIArgList(i64 %indvars.iv146, i64 %indvars.iv141, i64 %indvars.iv150), !918, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 56, DW_OP_mul, DW_OP_LLVM_arg, 2, DW_OP_constu, 3136, DW_OP_mul, DW_OP_plus, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !901)
  %99 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %98, !dbg !901
  %100 = load float, ptr %99, align 4, !dbg !901, !tbaa !907
  %101 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %97, !dbg !901
  %102 = load float, ptr %101, align 4, !dbg !901, !tbaa !913
  %103 = tail call float @llvm.fmuladd.f32(float %100, float %102, float %.lcssa91.lcssa9495), !dbg !901
    #dbg_value(i64 1, !919, !DIExpression(), !901)
  %104 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %98, !dbg !901
  %105 = getelementptr inbounds nuw i8, ptr %104, i64 4, !dbg !901
  %106 = load float, ptr %105, align 4, !dbg !901, !tbaa !907
  %107 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %97, !dbg !901
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 4, !dbg !901
  %109 = load float, ptr %108, align 4, !dbg !901, !tbaa !913
  %110 = tail call float @llvm.fmuladd.f32(float %106, float %109, float %103), !dbg !901
    #dbg_value(i64 2, !919, !DIExpression(), !901)
  %111 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %98, !dbg !901
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 8, !dbg !901
  %113 = load float, ptr %112, align 4, !dbg !901, !tbaa !907
  %114 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %97, !dbg !901
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 8, !dbg !901
  %116 = load float, ptr %115, align 4, !dbg !901, !tbaa !913
  %117 = tail call float @llvm.fmuladd.f32(float %113, float %116, float %110), !dbg !901
    #dbg_value(i64 3, !919, !DIExpression(), !901)
    #dbg_value(i64 1, !917, !DIExpression(), !901)
  %118 = add nuw nsw i64 %95, %54
    #dbg_value(i64 0, !919, !DIExpression(), !901)
  %119 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %118, !dbg !901
  %120 = load float, ptr %119, align 4, !dbg !901, !tbaa !907
  %121 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %97, !dbg !901
  %122 = getelementptr inbounds nuw i8, ptr %121, i64 12, !dbg !901
  %123 = load float, ptr %122, align 4, !dbg !901, !tbaa !913
  %124 = tail call float @llvm.fmuladd.f32(float %120, float %123, float %117), !dbg !901
    #dbg_value(i64 1, !919, !DIExpression(), !901)
  %125 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %118, !dbg !901
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 4, !dbg !901
  %127 = load float, ptr %126, align 4, !dbg !901, !tbaa !907
  %128 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %97, !dbg !901
  %129 = getelementptr inbounds nuw i8, ptr %128, i64 16, !dbg !901
  %130 = load float, ptr %129, align 4, !dbg !901, !tbaa !913
  %131 = tail call float @llvm.fmuladd.f32(float %127, float %130, float %124), !dbg !901
    #dbg_value(i64 2, !919, !DIExpression(), !901)
  %132 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %118, !dbg !901
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 8, !dbg !901
  %134 = load float, ptr %133, align 4, !dbg !901, !tbaa !907
  %135 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %97, !dbg !901
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 20, !dbg !901
  %137 = load float, ptr %136, align 4, !dbg !901, !tbaa !913
  %138 = tail call float @llvm.fmuladd.f32(float %134, float %137, float %131), !dbg !901
    #dbg_value(i64 3, !919, !DIExpression(), !901)
    #dbg_value(i64 2, !917, !DIExpression(), !901)
  %139 = add nuw nsw i64 %95, %56
    #dbg_value(i64 0, !919, !DIExpression(), !901)
  %140 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %139, !dbg !901
  %141 = load float, ptr %140, align 4, !dbg !901, !tbaa !907
  %142 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %97, !dbg !901
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 24, !dbg !901
  %144 = load float, ptr %143, align 4, !dbg !901, !tbaa !913
  %145 = tail call float @llvm.fmuladd.f32(float %141, float %144, float %138), !dbg !901
    #dbg_value(i64 1, !919, !DIExpression(), !901)
  %146 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %139, !dbg !901
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 4, !dbg !901
  %148 = load float, ptr %147, align 4, !dbg !901, !tbaa !907
  %149 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %97, !dbg !901
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 28, !dbg !901
  %151 = load float, ptr %150, align 4, !dbg !901, !tbaa !913
  %152 = tail call float @llvm.fmuladd.f32(float %148, float %151, float %145), !dbg !901
    #dbg_value(i64 2, !919, !DIExpression(), !901)
  %153 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %139, !dbg !901
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 8, !dbg !901
  %155 = load float, ptr %154, align 4, !dbg !901, !tbaa !907
  %156 = getelementptr inbounds nuw float, ptr %p_layer1_0_conv1_weight, i64 %97, !dbg !901
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 32, !dbg !901
  %158 = load float, ptr %157, align 4, !dbg !901, !tbaa !913
  %159 = tail call float @llvm.fmuladd.f32(float %155, float %158, float %152), !dbg !901
    #dbg_value(i64 3, !919, !DIExpression(), !901)
    #dbg_value(i64 3, !917, !DIExpression(), !901)
  %indvars.iv.next137 = add nuw nsw i64 %indvars.iv136, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next137, !916, !DIExpression(), !901)
  %exitcond139.not = icmp eq i64 %indvars.iv.next137, 64, !dbg !901
  br i1 %exitcond139.not, label %for_end_rc, label %for_begin_ry.preheader, !dbg !901, !prof !806, !llvm.loop !920

for_end_rc:                                       ; preds = %for_begin_ry.preheader
  store float %159, ptr %57, align 4, !tbaa !921
  %indvars.iv.next142 = add nuw nsw i64 %indvars.iv141, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next142, !915, !DIExpression(), !901)
  %exitcond145.not = icmp eq i64 %indvars.iv.next142, 56, !dbg !901
  br i1 %exitcond145.not, label %for_end_xx, label %for_begin_ry.preheader.peel.next, !dbg !901, !prof !806

for_begin_ax2.preheader:                          ; preds = %for_end_yy, %for_end_ax2
  %indvars.iv163 = phi i64 [ %indvars.iv.next164, %for_end_ax2 ], [ 0, %for_end_yy ]
    #dbg_value(i64 %indvars.iv163, !923, !DIExpression(), !901)
  %160 = getelementptr inbounds nuw float, ptr %param_0, i64 %indvars.iv163
  %161 = load float, ptr %160, align 4, !tbaa !924
    #dbg_value(i32 0, !926, !DIExpression(), !901)
  %.idx231 = mul nuw nsw i64 %indvars.iv163, 12544
  %invariant.gep243 = getelementptr inbounds nuw i8, ptr %conv2d_nchw, i64 %.idx231, !dbg !901
  %broadcast.splatinsert274 = insertelement <8 x float> poison, float %161, i64 0
  %broadcast.splat275 = shufflevector <8 x float> %broadcast.splatinsert274, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert264 = insertelement <8 x float> poison, float %161, i64 0
  %broadcast.splat265 = shufflevector <8 x float> %broadcast.splatinsert264, <8 x float> poison, <8 x i32> zeroinitializer
  br label %iter.check261, !dbg !901

iter.check261:                                    ; preds = %for_begin_ax2.preheader, %iter.check261
  %indvars.iv159 = phi i64 [ 0, %for_begin_ax2.preheader ], [ %indvars.iv.next160, %iter.check261 ]
    #dbg_value(i64 %indvars.iv159, !926, !DIExpression(), !901)
    #dbg_value(i32 0, !927, !DIExpression(), !901)
  %.idx230 = mul nuw nsw i64 %indvars.iv159, 224
  %gep244 = getelementptr inbounds nuw i8, ptr %invariant.gep243, i64 %.idx230
  %162 = getelementptr inbounds nuw i8, ptr %gep244, i64 32, !dbg !901
  %wide.load = load <8 x float>, ptr %gep244, align 4, !dbg !901, !tbaa !921
  %wide.load268 = load <8 x float>, ptr %162, align 4, !dbg !901, !tbaa !921
  %163 = fsub <8 x float> %wide.load, %broadcast.splat265, !dbg !901
  %164 = fsub <8 x float> %wide.load268, %broadcast.splat265, !dbg !901
  store <8 x float> %163, ptr %gep244, align 4, !dbg !901, !tbaa !921
  store <8 x float> %164, ptr %162, align 4, !dbg !901, !tbaa !921
  %165 = getelementptr inbounds nuw i8, ptr %gep244, i64 64, !dbg !901
  %166 = getelementptr inbounds nuw i8, ptr %gep244, i64 96, !dbg !901
  %wide.load.1 = load <8 x float>, ptr %165, align 4, !dbg !901, !tbaa !921
  %wide.load268.1 = load <8 x float>, ptr %166, align 4, !dbg !901, !tbaa !921
  %167 = fsub <8 x float> %wide.load.1, %broadcast.splat265, !dbg !901
  %168 = fsub <8 x float> %wide.load268.1, %broadcast.splat265, !dbg !901
  store <8 x float> %167, ptr %165, align 4, !dbg !901, !tbaa !921
  store <8 x float> %168, ptr %166, align 4, !dbg !901, !tbaa !921
  %169 = getelementptr inbounds nuw i8, ptr %gep244, i64 128, !dbg !901
  %170 = getelementptr inbounds nuw i8, ptr %gep244, i64 160, !dbg !901
  %wide.load.2 = load <8 x float>, ptr %169, align 4, !dbg !901, !tbaa !921
  %wide.load268.2 = load <8 x float>, ptr %170, align 4, !dbg !901, !tbaa !921
  %171 = fsub <8 x float> %wide.load.2, %broadcast.splat265, !dbg !901
  %172 = fsub <8 x float> %wide.load268.2, %broadcast.splat265, !dbg !901
  store <8 x float> %171, ptr %169, align 4, !dbg !901, !tbaa !921
  store <8 x float> %172, ptr %170, align 4, !dbg !901, !tbaa !921
  %173 = getelementptr inbounds nuw i8, ptr %gep244, i64 192, !dbg !901
  %wide.load278 = load <8 x float>, ptr %173, align 4, !dbg !901, !tbaa !921
  %174 = fsub <8 x float> %wide.load278, %broadcast.splat275, !dbg !901
  store <8 x float> %174, ptr %173, align 4, !dbg !901, !tbaa !921
  %indvars.iv.next160 = add nuw nsw i64 %indvars.iv159, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next160, !926, !DIExpression(), !901)
  %exitcond162.not = icmp eq i64 %indvars.iv.next160, 56, !dbg !901
  br i1 %exitcond162.not, label %for_end_ax2, label %iter.check261, !dbg !901, !prof !806

for_end_ax2:                                      ; preds = %iter.check261
  %indvars.iv.next164 = add nuw nsw i64 %indvars.iv163, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next164, !923, !DIExpression(), !901)
  %exitcond166.not = icmp eq i64 %indvars.iv.next164, 64, !dbg !901
  br i1 %exitcond166.not, label %for_begin_ax213.preheader, label %for_begin_ax2.preheader, !dbg !901, !prof !806

for_begin_ax213.preheader:                        ; preds = %for_end_ax2, %for_end_ax215
  %indvars.iv176 = phi i64 [ %indvars.iv.next177, %for_end_ax215 ], [ 0, %for_end_ax2 ]
    #dbg_value(i64 %indvars.iv176, !923, !DIExpression(), !901)
  %175 = getelementptr inbounds nuw float, ptr %param_1, i64 %indvars.iv176
  %176 = load float, ptr %175, align 4, !tbaa !928
    #dbg_value(i32 0, !926, !DIExpression(), !901)
  %.idx233 = mul nuw nsw i64 %indvars.iv176, 12544
  %invariant.gep245 = getelementptr inbounds nuw i8, ptr %conv2d_nchw, i64 %.idx233, !dbg !901
  %broadcast.splatinsert298 = insertelement <8 x float> poison, float %176, i64 0
  %broadcast.splat299 = shufflevector <8 x float> %broadcast.splatinsert298, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert286 = insertelement <8 x float> poison, float %176, i64 0
  %broadcast.splat287 = shufflevector <8 x float> %broadcast.splatinsert286, <8 x float> poison, <8 x i32> zeroinitializer
  br label %iter.check283, !dbg !901

iter.check283:                                    ; preds = %for_begin_ax213.preheader, %iter.check283
  %indvars.iv172 = phi i64 [ 0, %for_begin_ax213.preheader ], [ %indvars.iv.next173, %iter.check283 ]
    #dbg_value(i64 %indvars.iv172, !926, !DIExpression(), !901)
    #dbg_value(i32 0, !927, !DIExpression(), !901)
  %.idx232 = mul nuw nsw i64 %indvars.iv172, 224
  %gep246 = getelementptr inbounds nuw i8, ptr %invariant.gep245, i64 %.idx232
  %177 = getelementptr inbounds nuw i8, ptr %gep246, i64 32, !dbg !901
  %wide.load290 = load <8 x float>, ptr %gep246, align 4, !dbg !901, !tbaa !921
  %wide.load291 = load <8 x float>, ptr %177, align 4, !dbg !901, !tbaa !921
  %178 = fdiv <8 x float> %wide.load290, %broadcast.splat287, !dbg !901
  %179 = fdiv <8 x float> %wide.load291, %broadcast.splat287, !dbg !901
  store <8 x float> %178, ptr %gep246, align 4, !dbg !901, !tbaa !921
  store <8 x float> %179, ptr %177, align 4, !dbg !901, !tbaa !921
  %180 = getelementptr inbounds nuw i8, ptr %gep246, i64 64, !dbg !901
  %181 = getelementptr inbounds nuw i8, ptr %gep246, i64 96, !dbg !901
  %wide.load290.1 = load <8 x float>, ptr %180, align 4, !dbg !901, !tbaa !921
  %wide.load291.1 = load <8 x float>, ptr %181, align 4, !dbg !901, !tbaa !921
  %182 = fdiv <8 x float> %wide.load290.1, %broadcast.splat287, !dbg !901
  %183 = fdiv <8 x float> %wide.load291.1, %broadcast.splat287, !dbg !901
  store <8 x float> %182, ptr %180, align 4, !dbg !901, !tbaa !921
  store <8 x float> %183, ptr %181, align 4, !dbg !901, !tbaa !921
  %184 = getelementptr inbounds nuw i8, ptr %gep246, i64 128, !dbg !901
  %185 = getelementptr inbounds nuw i8, ptr %gep246, i64 160, !dbg !901
  %wide.load290.2 = load <8 x float>, ptr %184, align 4, !dbg !901, !tbaa !921
  %wide.load291.2 = load <8 x float>, ptr %185, align 4, !dbg !901, !tbaa !921
  %186 = fdiv <8 x float> %wide.load290.2, %broadcast.splat287, !dbg !901
  %187 = fdiv <8 x float> %wide.load291.2, %broadcast.splat287, !dbg !901
  store <8 x float> %186, ptr %184, align 4, !dbg !901, !tbaa !921
  store <8 x float> %187, ptr %185, align 4, !dbg !901, !tbaa !921
  %188 = getelementptr inbounds nuw i8, ptr %gep246, i64 192, !dbg !901
  %wide.load302 = load <8 x float>, ptr %188, align 4, !dbg !901, !tbaa !921
  %189 = fdiv <8 x float> %wide.load302, %broadcast.splat299, !dbg !901
  store <8 x float> %189, ptr %188, align 4, !dbg !901, !tbaa !921
  %indvars.iv.next173 = add nuw nsw i64 %indvars.iv172, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next173, !926, !DIExpression(), !901)
  %exitcond175.not = icmp eq i64 %indvars.iv.next173, 56, !dbg !901
  br i1 %exitcond175.not, label %for_end_ax215, label %iter.check283, !dbg !901, !prof !806

for_end_ax215:                                    ; preds = %iter.check283
  %indvars.iv.next177 = add nuw nsw i64 %indvars.iv176, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next177, !923, !DIExpression(), !901)
  %exitcond179.not = icmp eq i64 %indvars.iv.next177, 64, !dbg !901
  br i1 %exitcond179.not, label %for_body_i124.preheader, label %for_begin_ax213.preheader, !dbg !901, !prof !806

for_body_i124.preheader:                          ; preds = %for_end_ax215
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(256) %expand_dims84, ptr noundef nonnull align 64 dereferenceable(256) %p_layer1_0_bn1_weight, i64 256, i1 false), !dbg !901
    #dbg_value(i64 poison, !904, !DIExpression(), !901)
  br label %for_begin_ax233.preheader, !dbg !901

for_begin_ax233.preheader:                        ; preds = %for_body_i124.preheader, %for_end_ax235
  %indvars.iv192 = phi i64 [ 0, %for_body_i124.preheader ], [ %indvars.iv.next193, %for_end_ax235 ]
    #dbg_value(i64 %indvars.iv192, !923, !DIExpression(), !901)
  %190 = getelementptr inbounds nuw float, ptr %expand_dims84, i64 %indvars.iv192
  %191 = load float, ptr %190, align 4, !tbaa !930
    #dbg_value(i32 0, !926, !DIExpression(), !901)
  %.idx235 = mul nuw nsw i64 %indvars.iv192, 12544
  %invariant.gep247 = getelementptr inbounds nuw i8, ptr %conv2d_nchw, i64 %.idx235, !dbg !901
  %broadcast.splatinsert322 = insertelement <8 x float> poison, float %191, i64 0
  %broadcast.splat323 = shufflevector <8 x float> %broadcast.splatinsert322, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert310 = insertelement <8 x float> poison, float %191, i64 0
  %broadcast.splat311 = shufflevector <8 x float> %broadcast.splatinsert310, <8 x float> poison, <8 x i32> zeroinitializer
  br label %iter.check307, !dbg !901

iter.check307:                                    ; preds = %for_begin_ax233.preheader, %iter.check307
  %indvars.iv188 = phi i64 [ 0, %for_begin_ax233.preheader ], [ %indvars.iv.next189, %iter.check307 ]
    #dbg_value(i64 %indvars.iv188, !926, !DIExpression(), !901)
    #dbg_value(i32 0, !927, !DIExpression(), !901)
  %.idx234 = mul nuw nsw i64 %indvars.iv188, 224
  %gep248 = getelementptr inbounds nuw i8, ptr %invariant.gep247, i64 %.idx234
  %192 = getelementptr inbounds nuw i8, ptr %gep248, i64 32, !dbg !901
  %wide.load314 = load <8 x float>, ptr %gep248, align 4, !dbg !901, !tbaa !921
  %wide.load315 = load <8 x float>, ptr %192, align 4, !dbg !901, !tbaa !921
  %193 = fmul <8 x float> %broadcast.splat311, %wide.load314, !dbg !901
  %194 = fmul <8 x float> %broadcast.splat311, %wide.load315, !dbg !901
  store <8 x float> %193, ptr %gep248, align 4, !dbg !901, !tbaa !921
  store <8 x float> %194, ptr %192, align 4, !dbg !901, !tbaa !921
  %195 = getelementptr inbounds nuw i8, ptr %gep248, i64 64, !dbg !901
  %196 = getelementptr inbounds nuw i8, ptr %gep248, i64 96, !dbg !901
  %wide.load314.1 = load <8 x float>, ptr %195, align 4, !dbg !901, !tbaa !921
  %wide.load315.1 = load <8 x float>, ptr %196, align 4, !dbg !901, !tbaa !921
  %197 = fmul <8 x float> %broadcast.splat311, %wide.load314.1, !dbg !901
  %198 = fmul <8 x float> %broadcast.splat311, %wide.load315.1, !dbg !901
  store <8 x float> %197, ptr %195, align 4, !dbg !901, !tbaa !921
  store <8 x float> %198, ptr %196, align 4, !dbg !901, !tbaa !921
  %199 = getelementptr inbounds nuw i8, ptr %gep248, i64 128, !dbg !901
  %200 = getelementptr inbounds nuw i8, ptr %gep248, i64 160, !dbg !901
  %wide.load314.2 = load <8 x float>, ptr %199, align 4, !dbg !901, !tbaa !921
  %wide.load315.2 = load <8 x float>, ptr %200, align 4, !dbg !901, !tbaa !921
  %201 = fmul <8 x float> %broadcast.splat311, %wide.load314.2, !dbg !901
  %202 = fmul <8 x float> %broadcast.splat311, %wide.load315.2, !dbg !901
  store <8 x float> %201, ptr %199, align 4, !dbg !901, !tbaa !921
  store <8 x float> %202, ptr %200, align 4, !dbg !901, !tbaa !921
  %203 = getelementptr inbounds nuw i8, ptr %gep248, i64 192, !dbg !901
  %wide.load326 = load <8 x float>, ptr %203, align 4, !dbg !901, !tbaa !921
  %204 = fmul <8 x float> %broadcast.splat323, %wide.load326, !dbg !901
  store <8 x float> %204, ptr %203, align 4, !dbg !901, !tbaa !921
  %indvars.iv.next189 = add nuw nsw i64 %indvars.iv188, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next189, !926, !DIExpression(), !901)
  %exitcond191.not = icmp eq i64 %indvars.iv.next189, 56, !dbg !901
  br i1 %exitcond191.not, label %for_end_ax235, label %iter.check307, !dbg !901, !prof !806

for_end_ax235:                                    ; preds = %iter.check307
  %indvars.iv.next193 = add nuw nsw i64 %indvars.iv192, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next193, !923, !DIExpression(), !901)
  %exitcond195.not = icmp eq i64 %indvars.iv.next193, 64, !dbg !901
  br i1 %exitcond195.not, label %for_body_i144.preheader, label %for_begin_ax233.preheader, !dbg !901, !prof !806

for_body_i144.preheader:                          ; preds = %for_end_ax235
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(256) %expand_dims84, ptr noundef nonnull align 64 dereferenceable(256) %p_layer1_0_bn1_bias, i64 256, i1 false), !dbg !901
    #dbg_value(i64 poison, !904, !DIExpression(), !901)
  br label %for_begin_ax253.preheader, !dbg !901

for_begin_ax253.preheader:                        ; preds = %for_body_i144.preheader, %for_end_ax255
  %indvars.iv208 = phi i64 [ 0, %for_body_i144.preheader ], [ %indvars.iv.next209, %for_end_ax255 ]
    #dbg_value(i64 %indvars.iv208, !923, !DIExpression(), !901)
  %205 = getelementptr inbounds nuw float, ptr %expand_dims84, i64 %indvars.iv208
  %206 = load float, ptr %205, align 4, !tbaa !930
    #dbg_value(i32 0, !926, !DIExpression(), !901)
  %.idx237 = mul nuw nsw i64 %indvars.iv208, 12544
  %invariant.gep249 = getelementptr inbounds nuw i8, ptr %conv2d_nchw, i64 %.idx237, !dbg !901
  %broadcast.splatinsert346 = insertelement <8 x float> poison, float %206, i64 0
  %broadcast.splat347 = shufflevector <8 x float> %broadcast.splatinsert346, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert334 = insertelement <8 x float> poison, float %206, i64 0
  %broadcast.splat335 = shufflevector <8 x float> %broadcast.splatinsert334, <8 x float> poison, <8 x i32> zeroinitializer
  br label %iter.check331, !dbg !901

iter.check331:                                    ; preds = %for_begin_ax253.preheader, %iter.check331
  %indvars.iv204 = phi i64 [ 0, %for_begin_ax253.preheader ], [ %indvars.iv.next205, %iter.check331 ]
    #dbg_value(i64 %indvars.iv204, !926, !DIExpression(), !901)
    #dbg_value(i32 0, !927, !DIExpression(), !901)
  %.idx236 = mul nuw nsw i64 %indvars.iv204, 224
  %gep250 = getelementptr inbounds nuw i8, ptr %invariant.gep249, i64 %.idx236
  %207 = getelementptr inbounds nuw i8, ptr %gep250, i64 32, !dbg !901
  %wide.load338 = load <8 x float>, ptr %gep250, align 4, !dbg !901, !tbaa !921
  %wide.load339 = load <8 x float>, ptr %207, align 4, !dbg !901, !tbaa !921
  %208 = fadd <8 x float> %broadcast.splat335, %wide.load338, !dbg !901
  %209 = fadd <8 x float> %broadcast.splat335, %wide.load339, !dbg !901
  store <8 x float> %208, ptr %gep250, align 4, !dbg !901, !tbaa !921
  store <8 x float> %209, ptr %207, align 4, !dbg !901, !tbaa !921
  %210 = getelementptr inbounds nuw i8, ptr %gep250, i64 64, !dbg !901
  %211 = getelementptr inbounds nuw i8, ptr %gep250, i64 96, !dbg !901
  %wide.load338.1 = load <8 x float>, ptr %210, align 4, !dbg !901, !tbaa !921
  %wide.load339.1 = load <8 x float>, ptr %211, align 4, !dbg !901, !tbaa !921
  %212 = fadd <8 x float> %broadcast.splat335, %wide.load338.1, !dbg !901
  %213 = fadd <8 x float> %broadcast.splat335, %wide.load339.1, !dbg !901
  store <8 x float> %212, ptr %210, align 4, !dbg !901, !tbaa !921
  store <8 x float> %213, ptr %211, align 4, !dbg !901, !tbaa !921
  %214 = getelementptr inbounds nuw i8, ptr %gep250, i64 128, !dbg !901
  %215 = getelementptr inbounds nuw i8, ptr %gep250, i64 160, !dbg !901
  %wide.load338.2 = load <8 x float>, ptr %214, align 4, !dbg !901, !tbaa !921
  %wide.load339.2 = load <8 x float>, ptr %215, align 4, !dbg !901, !tbaa !921
  %216 = fadd <8 x float> %broadcast.splat335, %wide.load338.2, !dbg !901
  %217 = fadd <8 x float> %broadcast.splat335, %wide.load339.2, !dbg !901
  store <8 x float> %216, ptr %214, align 4, !dbg !901, !tbaa !921
  store <8 x float> %217, ptr %215, align 4, !dbg !901, !tbaa !921
  %218 = getelementptr inbounds nuw i8, ptr %gep250, i64 192, !dbg !901
  %wide.load350 = load <8 x float>, ptr %218, align 4, !dbg !901, !tbaa !921
  %219 = fadd <8 x float> %broadcast.splat347, %wide.load350, !dbg !901
  store <8 x float> %219, ptr %218, align 4, !dbg !901, !tbaa !921
  %indvars.iv.next205 = add nuw nsw i64 %indvars.iv204, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next205, !926, !DIExpression(), !901)
  %exitcond207.not = icmp eq i64 %indvars.iv.next205, 56, !dbg !901
  br i1 %exitcond207.not, label %for_end_ax255, label %iter.check331, !dbg !901, !prof !806

for_end_ax255:                                    ; preds = %iter.check331
  %indvars.iv.next209 = add nuw nsw i64 %indvars.iv208, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next209, !923, !DIExpression(), !901)
  %exitcond211.not = icmp eq i64 %indvars.iv.next209, 64, !dbg !901
  br i1 %exitcond211.not, label %for_begin_i268.preheader, label %for_begin_ax253.preheader, !dbg !901, !prof !806

for_begin_i268.preheader:                         ; preds = %for_end_ax255, %for_end_i270
  %indvars.iv221 = phi i64 [ %indvars.iv.next222, %for_end_i270 ], [ 0, %for_end_ax255 ]
    #dbg_value(i64 %indvars.iv221, !904, !DIExpression(), !901)
  %220 = mul nuw nsw i64 %indvars.iv221, 3136
    #dbg_value(i32 0, !905, !DIExpression(), !901)
  br label %iter.check355, !dbg !901

for_end_i165:                                     ; preds = %for_end_i270
  %221 = load ptr, ptr @__TVMBackendFreeWorkspace, align 8, !dbg !901, !tbaa !792
  %222 = tail call i32 %221(i32 1, i32 %dev_id, ptr nonnull %conv2d_nchw), !dbg !901
  %.not = icmp eq i32 %222, 0, !dbg !901
  br i1 %.not, label %if_end79, label %common.ret, !dbg !901, !prof !17

iter.check355:                                    ; preds = %for_begin_i268.preheader, %iter.check355
  %indvars.iv217 = phi i64 [ 0, %for_begin_i268.preheader ], [ %indvars.iv.next218, %iter.check355 ]
    #dbg_value(i64 %indvars.iv217, !905, !DIExpression(), !901)
  %223 = mul nuw nsw i64 %indvars.iv217, 56
  %224 = add nuw nsw i64 %223, %220
    #dbg_value(i32 0, !906, !DIExpression(), !901)
  %225 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %224, !dbg !901
  %226 = getelementptr inbounds nuw i8, ptr %225, i64 32, !dbg !901
  %wide.load360 = load <8 x float>, ptr %225, align 4, !dbg !901, !tbaa !921
  %wide.load361 = load <8 x float>, ptr %226, align 4, !dbg !901, !tbaa !921
  %227 = fcmp ogt <8 x float> %wide.load360, zeroinitializer, !dbg !901
  %228 = fcmp ogt <8 x float> %wide.load361, zeroinitializer, !dbg !901
  %229 = select <8 x i1> %227, <8 x float> %wide.load360, <8 x float> zeroinitializer, !dbg !901
  %230 = select <8 x i1> %228, <8 x float> %wide.load361, <8 x float> zeroinitializer, !dbg !901
  %231 = getelementptr inbounds nuw float, ptr %compute, i64 %224, !dbg !901
  %232 = getelementptr inbounds nuw i8, ptr %231, i64 32, !dbg !901
  store <8 x float> %229, ptr %231, align 32, !dbg !901, !tbaa !932
  store <8 x float> %230, ptr %232, align 32, !dbg !901, !tbaa !932
  %233 = add nuw nsw i64 %224, 16, !dbg !901
  %234 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %233, !dbg !901
  %235 = getelementptr inbounds nuw i8, ptr %234, i64 32, !dbg !901
  %wide.load360.1 = load <8 x float>, ptr %234, align 4, !dbg !901, !tbaa !921
  %wide.load361.1 = load <8 x float>, ptr %235, align 4, !dbg !901, !tbaa !921
  %236 = fcmp ogt <8 x float> %wide.load360.1, zeroinitializer, !dbg !901
  %237 = fcmp ogt <8 x float> %wide.load361.1, zeroinitializer, !dbg !901
  %238 = select <8 x i1> %236, <8 x float> %wide.load360.1, <8 x float> zeroinitializer, !dbg !901
  %239 = select <8 x i1> %237, <8 x float> %wide.load361.1, <8 x float> zeroinitializer, !dbg !901
  %240 = getelementptr inbounds nuw float, ptr %compute, i64 %233, !dbg !901
  %241 = getelementptr inbounds nuw i8, ptr %240, i64 32, !dbg !901
  store <8 x float> %238, ptr %240, align 32, !dbg !901, !tbaa !932
  store <8 x float> %239, ptr %241, align 32, !dbg !901, !tbaa !932
  %242 = add nuw nsw i64 %224, 32, !dbg !901
  %243 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %242, !dbg !901
  %244 = getelementptr inbounds nuw i8, ptr %243, i64 32, !dbg !901
  %wide.load360.2 = load <8 x float>, ptr %243, align 4, !dbg !901, !tbaa !921
  %wide.load361.2 = load <8 x float>, ptr %244, align 4, !dbg !901, !tbaa !921
  %245 = fcmp ogt <8 x float> %wide.load360.2, zeroinitializer, !dbg !901
  %246 = fcmp ogt <8 x float> %wide.load361.2, zeroinitializer, !dbg !901
  %247 = select <8 x i1> %245, <8 x float> %wide.load360.2, <8 x float> zeroinitializer, !dbg !901
  %248 = select <8 x i1> %246, <8 x float> %wide.load361.2, <8 x float> zeroinitializer, !dbg !901
  %249 = getelementptr inbounds nuw float, ptr %compute, i64 %242, !dbg !901
  %250 = getelementptr inbounds nuw i8, ptr %249, i64 32, !dbg !901
  store <8 x float> %247, ptr %249, align 32, !dbg !901, !tbaa !932
  store <8 x float> %248, ptr %250, align 32, !dbg !901, !tbaa !932
  %251 = add nuw nsw i64 %224, 48, !dbg !901
  %252 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %251, !dbg !901
  %wide.load370 = load <8 x float>, ptr %252, align 4, !dbg !901, !tbaa !921
  %253 = fcmp ogt <8 x float> %wide.load370, zeroinitializer, !dbg !901
  %254 = select <8 x i1> %253, <8 x float> %wide.load370, <8 x float> zeroinitializer, !dbg !901
  %255 = getelementptr inbounds nuw float, ptr %compute, i64 %251, !dbg !901
  store <8 x float> %254, ptr %255, align 32, !dbg !901, !tbaa !932
  %indvars.iv.next218 = add nuw nsw i64 %indvars.iv217, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next218, !905, !DIExpression(), !901)
  %exitcond220.not = icmp eq i64 %indvars.iv.next218, 56, !dbg !901
  br i1 %exitcond220.not, label %for_end_i270, label %iter.check355, !dbg !901, !prof !806

for_end_i270:                                     ; preds = %iter.check355
  %indvars.iv.next222 = add nuw nsw i64 %indvars.iv221, 1, !dbg !901
    #dbg_value(i64 %indvars.iv.next222, !904, !DIExpression(), !901)
  %exitcond224.not = icmp eq i64 %indvars.iv.next222, 64, !dbg !901
  br i1 %exitcond224.not, label %for_end_i165, label %for_begin_i268.preheader, !dbg !901, !prof !806

if_end79:                                         ; preds = %for_end_i165
  %256 = load ptr, ptr @__TVMBackendFreeWorkspace, align 8, !dbg !901, !tbaa !792
  %257 = tail call i32 %256(i32 1, i32 %dev_id, ptr nonnull %pad_temp), !dbg !901
  %.not85 = icmp ne i32 %257, 0, !dbg !901
  %. = sext i1 %.not85 to i32, !dbg !901
  br label %common.ret, !dbg !901
}
