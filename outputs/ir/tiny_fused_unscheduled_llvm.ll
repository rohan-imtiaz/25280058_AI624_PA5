; ModuleID = 'TVMMod'
source_filename = "TVMMod"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-conda-linux-gnu"

@.str = private constant [10 x i8] c"TypeError\00", align 1
@.str.1 = private constant [10 x i8] c"Expected \00", align 1
@.str.2 = private constant [2 x i8] c"4\00", align 1
@.str.3 = private constant [11 x i8] c" arguments\00", align 1
@.str.4 = private constant [19 x i8] c" when calling:\0A  `\00", align 1
@.str.5 = private constant [339 x i8] c"fused_conv2d_add_relu(x: Tensor([T.int64(1), T.int64(3), T.int64(16), T.int64(16)], float32), p_conv_weight: Tensor([T.int64(8), T.int64(3), T.int64(3), T.int64(3)], float32), lv1: Tensor([T.int64(1), T.int64(8), T.int64(1), T.int64(1)], float32), compute_intermediate: Tensor([T.int64(1), T.int64(8), T.int64(16), T.int64(16)], float32))\00", align 1
@.str.6 = private constant [2 x i8] c"`\00", align 1
@.str.7 = private constant [21 x i8] c"args pointer is NULL\00", align 1
@.str.8 = private constant [30 x i8] c"Mismatched type on argument #\00", align 1
@.str.9 = private constant [2 x i8] c"0\00", align 1
@.str.10 = private constant [15 x i8] c"`,\0A  expected \00", align 1
@.str.11 = private constant [7 x i8] c"Tensor\00", align 1
@.str.12 = private constant [2 x i8] c"1\00", align 1
@.str.13 = private constant [2 x i8] c"2\00", align 1
@.str.14 = private constant [2 x i8] c"3\00", align 1
@.str.15 = private constant [11 x i8] c"ValueError\00", align 1
@.str.16 = private constant [12 x i8] c"Mismatched \00", align 1
@.str.17 = private constant [2 x i8] c"x\00", align 1
@.str.18 = private constant [20 x i8] c".ndim on argument #\00", align 1
@.str.19 = private constant [21 x i8] c".dtype on argument #\00", align 1
@.str.20 = private constant [8 x i8] c"float32\00", align 1
@.str.21 = private constant [27 x i8] c".device_type on argument #\00", align 1
@.str.22 = private constant [4 x i8] c"cpu\00", align 1
@.str.23 = private constant [14 x i8] c"p_conv_weight\00", align 1
@.str.24 = private constant [4 x i8] c"lv1\00", align 1
@.str.25 = private constant [21 x i8] c"compute_intermediate\00", align 1
@.str.26 = private constant [23 x i8] c".strides on argument #\00", align 1
@.str.27 = private constant [34 x i8] c"`,\0A  expected to be compact array\00", align 1
@.str.28 = private constant [36 x i8] c" data pointer is NULL on argument #\00", align 1
@.str.29 = private constant [36 x i8] c"`,\0A  expected non-NULL data pointer\00", align 1
@.str.30 = private constant [24 x i8] c"p_conv_weight.device_id\00", align 1
@.str.31 = private constant [15 x i8] c" on argument #\00", align 1
@.str.32 = private constant [24 x i8] c"`,\0A  expected to match \00", align 1
@.str.33 = private constant [12 x i8] c"x.device_id\00", align 1
@.str.34 = private constant [14 x i8] c"lv1.device_id\00", align 1
@.str.35 = private constant [31 x i8] c"compute_intermediate.device_id\00", align 1
@.str.36 = private constant [9 x i8] c"Invalid \00", align 1
@.str.37 = private constant [11 x i8] c"x.shape[0]\00", align 1
@.str.38 = private constant [11 x i8] c"x.shape[1]\00", align 1
@.str.39 = private constant [11 x i8] c"x.shape[2]\00", align 1
@.str.40 = private constant [3 x i8] c"16\00", align 1
@.str.41 = private constant [11 x i8] c"x.shape[3]\00", align 1
@.str.42 = private constant [14 x i8] c"x.byte_offset\00", align 1
@.str.43 = private constant [23 x i8] c"p_conv_weight.shape[0]\00", align 1
@.str.44 = private constant [2 x i8] c"8\00", align 1
@.str.45 = private constant [23 x i8] c"p_conv_weight.shape[1]\00", align 1
@.str.46 = private constant [23 x i8] c"p_conv_weight.shape[2]\00", align 1
@.str.47 = private constant [23 x i8] c"p_conv_weight.shape[3]\00", align 1
@.str.48 = private constant [26 x i8] c"p_conv_weight.byte_offset\00", align 1
@.str.49 = private constant [13 x i8] c"lv1.shape[0]\00", align 1
@.str.50 = private constant [13 x i8] c"lv1.shape[1]\00", align 1
@.str.51 = private constant [13 x i8] c"lv1.shape[2]\00", align 1
@.str.52 = private constant [13 x i8] c"lv1.shape[3]\00", align 1
@.str.53 = private constant [16 x i8] c"lv1.byte_offset\00", align 1
@.str.54 = private constant [30 x i8] c"compute_intermediate.shape[0]\00", align 1
@.str.55 = private constant [30 x i8] c"compute_intermediate.shape[1]\00", align 1
@.str.56 = private constant [30 x i8] c"compute_intermediate.shape[2]\00", align 1
@.str.57 = private constant [30 x i8] c"compute_intermediate.shape[3]\00", align 1
@.str.58 = private constant [33 x i8] c"compute_intermediate.byte_offset\00", align 1
@__TVMBackendAllocWorkspace = linkonce dllexport local_unnamed_addr global ptr null, align 8
@__TVMBackendFreeWorkspace = linkonce dllexport local_unnamed_addr global ptr null, align 8
@.str.59 = private constant [229 x i8] c"fused_matmul_add1_gelu(lv4: Tensor([T.int64(1), T.int64(8)], float32), lv5: Tensor([T.int64(8), T.int64(4)], float32), p_fc_bias: Tensor([T.int64(4)], float32), T_multiply_intermediate: Tensor([T.int64(1), T.int64(4)], float32))\00", align 1
@.str.60 = private constant [4 x i8] c"lv4\00", align 1
@.str.61 = private constant [4 x i8] c"lv5\00", align 1
@.str.62 = private constant [10 x i8] c"p_fc_bias\00", align 1
@.str.63 = private constant [24 x i8] c"T_multiply_intermediate\00", align 1
@.str.64 = private constant [14 x i8] c"lv5.device_id\00", align 1
@.str.65 = private constant [14 x i8] c"lv4.device_id\00", align 1
@.str.66 = private constant [20 x i8] c"p_fc_bias.device_id\00", align 1
@.str.67 = private constant [34 x i8] c"T_multiply_intermediate.device_id\00", align 1
@.str.68 = private constant [13 x i8] c"lv4.shape[0]\00", align 1
@.str.69 = private constant [13 x i8] c"lv4.shape[1]\00", align 1
@.str.70 = private constant [16 x i8] c"lv4.byte_offset\00", align 1
@.str.71 = private constant [13 x i8] c"lv5.shape[0]\00", align 1
@.str.72 = private constant [13 x i8] c"lv5.shape[1]\00", align 1
@.str.73 = private constant [16 x i8] c"lv5.byte_offset\00", align 1
@.str.74 = private constant [19 x i8] c"p_fc_bias.shape[0]\00", align 1
@.str.75 = private constant [22 x i8] c"p_fc_bias.byte_offset\00", align 1
@.str.76 = private constant [33 x i8] c"T_multiply_intermediate.shape[0]\00", align 1
@.str.77 = private constant [33 x i8] c"T_multiply_intermediate.shape[1]\00", align 1
@.str.78 = private constant [36 x i8] c"T_multiply_intermediate.byte_offset\00", align 1
@.str.79 = private constant [132 x i8] c"mean(lv3: Tensor([T.int64(1), T.int64(8), T.int64(16), T.int64(16)], float32), T_divide: Tensor([T.int64(1), T.int64(8)], float32))\00", align 1
@.str.80 = private constant [4 x i8] c"lv3\00", align 1
@.str.81 = private constant [9 x i8] c"T_divide\00", align 1
@.str.82 = private constant [19 x i8] c"T_divide.device_id\00", align 1
@.str.83 = private constant [14 x i8] c"lv3.device_id\00", align 1
@.str.84 = private constant [13 x i8] c"lv3.shape[0]\00", align 1
@.str.85 = private constant [13 x i8] c"lv3.shape[1]\00", align 1
@.str.86 = private constant [13 x i8] c"lv3.shape[2]\00", align 1
@.str.87 = private constant [13 x i8] c"lv3.shape[3]\00", align 1
@.str.88 = private constant [16 x i8] c"lv3.byte_offset\00", align 1
@.str.89 = private constant [18 x i8] c"T_divide.shape[0]\00", align 1
@.str.90 = private constant [18 x i8] c"T_divide.shape[1]\00", align 1
@.str.91 = private constant [21 x i8] c"T_divide.byte_offset\00", align 1
@.str.92 = private constant [130 x i8] c"reshape(p_conv_bias: Tensor([T.int64(8)], float32), T_reshape: Tensor([T.int64(1), T.int64(8), T.int64(1), T.int64(1)], float32))\00", align 1
@.str.93 = private constant [12 x i8] c"p_conv_bias\00", align 1
@.str.94 = private constant [10 x i8] c"T_reshape\00", align 1
@.str.95 = private constant [20 x i8] c"T_reshape.device_id\00", align 1
@.str.96 = private constant [22 x i8] c"p_conv_bias.device_id\00", align 1
@.str.97 = private constant [21 x i8] c"p_conv_bias.shape[0]\00", align 1
@.str.98 = private constant [24 x i8] c"p_conv_bias.byte_offset\00", align 1
@.str.99 = private constant [19 x i8] c"T_reshape.shape[0]\00", align 1
@.str.100 = private constant [19 x i8] c"T_reshape.shape[1]\00", align 1
@.str.101 = private constant [19 x i8] c"T_reshape.shape[2]\00", align 1
@.str.102 = private constant [19 x i8] c"T_reshape.shape[3]\00", align 1
@.str.103 = private constant [22 x i8] c"T_reshape.byte_offset\00", align 1
@.str.104 = private constant [122 x i8] c"transpose(p_fc_weight: Tensor([T.int64(4), T.int64(8)], float32), T_transpose: Tensor([T.int64(8), T.int64(4)], float32))\00", align 1
@.str.105 = private constant [12 x i8] c"p_fc_weight\00", align 1
@.str.106 = private constant [12 x i8] c"T_transpose\00", align 1
@.str.107 = private constant [22 x i8] c"T_transpose.device_id\00", align 1
@.str.108 = private constant [22 x i8] c"p_fc_weight.device_id\00", align 1
@.str.109 = private constant [21 x i8] c"p_fc_weight.shape[0]\00", align 1
@.str.110 = private constant [21 x i8] c"p_fc_weight.shape[1]\00", align 1
@.str.111 = private constant [24 x i8] c"p_fc_weight.byte_offset\00", align 1
@.str.112 = private constant [21 x i8] c"T_transpose.shape[0]\00", align 1
@.str.113 = private constant [21 x i8] c"T_transpose.shape[1]\00", align 1
@.str.114 = private constant [24 x i8] c"T_transpose.byte_offset\00", align 1
@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

define dllexport range(i32 -1, 1) i32 @__tvm_ffi_fused_conv2d_add_relu(ptr noalias readnone captures(none) %self_handle, ptr noalias readonly captures(address_is_null) %args, i32 %num_args, ptr noalias readnone captures(none) %result) local_unnamed_addr #0 !dbg !5 {
entry:
    #dbg_value(ptr %self_handle, !11, !DIExpression(), !15)
    #dbg_value(ptr %args, !12, !DIExpression(), !15)
    #dbg_value(i32 %num_args, !13, !DIExpression(), !15)
    #dbg_value(ptr %result, !14, !DIExpression(), !15)
  %0 = icmp eq i32 %num_args, 4, !dbg !15
  br i1 %0, label %assert_end, label %assert_fail, !dbg !15, !prof !16

common.ret:                                       ; preds = %assert_end110, %assert_fail109, %assert_fail107, %assert_fail105, %assert_fail103, %assert_fail101, %assert_fail99, %assert_fail97, %assert_fail95, %assert_fail93, %assert_fail91, %assert_fail89, %assert_fail87, %assert_fail85, %assert_fail83, %assert_fail81, %assert_fail79, %assert_fail77, %assert_fail75, %assert_fail73, %assert_fail71, %assert_fail69, %assert_fail67, %assert_fail65, %assert_fail61, %assert_fail59, %assert_fail57, %assert_fail53, %assert_fail51, %assert_fail49, %assert_fail45, %assert_fail43, %assert_fail41, %assert_fail39, %assert_fail37, %assert_fail35, %assert_fail33, %assert_fail31, %assert_fail29, %assert_fail27, %assert_fail25, %assert_fail23, %assert_fail21, %assert_fail19, %assert_fail17, %assert_fail15, %assert_fail13, %assert_fail11, %assert_fail9, %assert_fail7, %assert_fail5, %assert_fail3, %assert_fail1, %assert_fail
  %common.ret.op = phi i32 [ -1, %assert_fail ], [ -1, %assert_fail1 ], [ -1, %assert_fail3 ], [ -1, %assert_fail5 ], [ -1, %assert_fail7 ], [ -1, %assert_fail9 ], [ -1, %assert_fail11 ], [ -1, %assert_fail13 ], [ -1, %assert_fail15 ], [ -1, %assert_fail17 ], [ -1, %assert_fail19 ], [ -1, %assert_fail21 ], [ -1, %assert_fail23 ], [ -1, %assert_fail25 ], [ -1, %assert_fail27 ], [ -1, %assert_fail29 ], [ -1, %assert_fail31 ], [ -1, %assert_fail33 ], [ -1, %assert_fail35 ], [ -1, %assert_fail37 ], [ -1, %assert_fail39 ], [ -1, %assert_fail41 ], [ -1, %assert_fail43 ], [ -1, %assert_fail45 ], [ -1, %assert_fail49 ], [ -1, %assert_fail51 ], [ -1, %assert_fail53 ], [ -1, %assert_fail57 ], [ -1, %assert_fail59 ], [ -1, %assert_fail61 ], [ -1, %assert_fail65 ], [ -1, %assert_fail67 ], [ -1, %assert_fail69 ], [ -1, %assert_fail71 ], [ -1, %assert_fail73 ], [ -1, %assert_fail75 ], [ -1, %assert_fail77 ], [ -1, %assert_fail79 ], [ -1, %assert_fail81 ], [ -1, %assert_fail83 ], [ -1, %assert_fail85 ], [ -1, %assert_fail87 ], [ -1, %assert_fail89 ], [ -1, %assert_fail91 ], [ -1, %assert_fail93 ], [ -1, %assert_fail95 ], [ -1, %assert_fail97 ], [ -1, %assert_fail99 ], [ -1, %assert_fail101 ], [ -1, %assert_fail103 ], [ -1, %assert_fail105 ], [ -1, %assert_fail107 ], [ -1, %assert_fail109 ], [ %191, %assert_end110 ]
  ret i32 %common.ret.op, !dbg !15

assert_fail:                                      ; preds = %entry
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.1, ptr nonnull @.str.2, ptr nonnull @.str.3, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.6), !dbg !15
  br label %common.ret, !dbg !15

assert_end:                                       ; preds = %entry
  %.not = icmp eq ptr %args, null, !dbg !15
  br i1 %.not, label %assert_fail1, label %assert_end2, !dbg !15, !prof !17

assert_fail1:                                     ; preds = %assert_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 4, ptr nonnull @.str.7, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.6, ptr null, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_end2:                                      ; preds = %assert_end
  %p_x.type_index = load i32, ptr %args, align 4, !dbg !15
    #dbg_value(i32 %p_x.type_index, !18, !DIExpression(), !15)
    #dbg_value(i32 %p_x.type_index, !18, !DIExpression(), !15)
  %p_x.type_index.fr = freeze i32 %p_x.type_index, !dbg !15
  %1 = icmp sgt i32 %p_x.type_index.fr, 63, !dbg !15
  br i1 %1, label %assert_end4, label %switch.early.test, !dbg !15

switch.early.test:                                ; preds = %assert_end2
  switch i32 %p_x.type_index.fr, label %assert_fail3 [
    i32 7, label %assert_end4
    i32 4, label %assert_end4
    i32 0, label %assert_end4
  ], !dbg !15, !prof !19

assert_fail3:                                     ; preds = %switch.early.test
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end4:                                      ; preds = %switch.early.test, %switch.early.test, %switch.early.test, %assert_end2
  %2 = getelementptr inbounds nuw i8, ptr %args, i64 8, !dbg !15
  %3 = load ptr, ptr %2, align 8, !dbg !15
  %4 = icmp eq i32 %p_x.type_index.fr, 70, !dbg !15
  %p_x.idx = select i1 %4, i64 24, i64 0, !dbg !15
  %p_x = getelementptr inbounds nuw i8, ptr %3, i64 %p_x.idx, !dbg !15
    #dbg_declare(ptr %p_x, !20, !DIExpression(), !15)
    #dbg_declare(ptr %p_x, !20, !DIExpression(), !15)
  %5 = getelementptr inbounds nuw i8, ptr %args, i64 16, !dbg !15
  %p_p_conv_weight.type_index = load i32, ptr %5, align 8, !dbg !15
    #dbg_value(i32 %p_p_conv_weight.type_index, !21, !DIExpression(), !15)
    #dbg_value(i32 %p_p_conv_weight.type_index, !21, !DIExpression(), !15)
  %p_p_conv_weight.type_index.fr = freeze i32 %p_p_conv_weight.type_index, !dbg !15
  %6 = icmp sgt i32 %p_p_conv_weight.type_index.fr, 63, !dbg !15
  br i1 %6, label %assert_end6, label %switch.early.test111, !dbg !15

switch.early.test111:                             ; preds = %assert_end4
  switch i32 %p_p_conv_weight.type_index.fr, label %assert_fail5 [
    i32 7, label %assert_end6
    i32 4, label %assert_end6
    i32 0, label %assert_end6
  ], !dbg !15, !prof !19

assert_fail5:                                     ; preds = %switch.early.test111
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end6:                                      ; preds = %switch.early.test111, %switch.early.test111, %switch.early.test111, %assert_end4
  %7 = getelementptr inbounds nuw i8, ptr %args, i64 24, !dbg !15
  %8 = load ptr, ptr %7, align 8, !dbg !15
  %9 = icmp eq i32 %p_p_conv_weight.type_index.fr, 70, !dbg !15
  %p_p_conv_weight.idx = select i1 %9, i64 24, i64 0, !dbg !15
  %p_p_conv_weight = getelementptr inbounds nuw i8, ptr %8, i64 %p_p_conv_weight.idx, !dbg !15
    #dbg_declare(ptr %p_p_conv_weight, !22, !DIExpression(), !15)
    #dbg_declare(ptr %p_p_conv_weight, !22, !DIExpression(), !15)
  %10 = getelementptr inbounds nuw i8, ptr %args, i64 32, !dbg !15
  %p_lv1.type_index = load i32, ptr %10, align 8, !dbg !15
    #dbg_value(i32 %p_lv1.type_index, !23, !DIExpression(), !15)
    #dbg_value(i32 %p_lv1.type_index, !23, !DIExpression(), !15)
  %p_lv1.type_index.fr = freeze i32 %p_lv1.type_index, !dbg !15
  %11 = icmp sgt i32 %p_lv1.type_index.fr, 63, !dbg !15
  br i1 %11, label %assert_end8, label %switch.early.test112, !dbg !15

switch.early.test112:                             ; preds = %assert_end6
  switch i32 %p_lv1.type_index.fr, label %assert_fail7 [
    i32 7, label %assert_end8
    i32 4, label %assert_end8
    i32 0, label %assert_end8
  ], !dbg !15, !prof !19

assert_fail7:                                     ; preds = %switch.early.test112
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.13, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end8:                                      ; preds = %switch.early.test112, %switch.early.test112, %switch.early.test112, %assert_end6
  %12 = getelementptr inbounds nuw i8, ptr %args, i64 40, !dbg !15
  %13 = load ptr, ptr %12, align 8, !dbg !15
  %14 = icmp eq i32 %p_lv1.type_index.fr, 70, !dbg !15
  %p_lv1.idx = select i1 %14, i64 24, i64 0, !dbg !15
  %p_lv1 = getelementptr inbounds nuw i8, ptr %13, i64 %p_lv1.idx, !dbg !15
    #dbg_declare(ptr %p_lv1, !24, !DIExpression(), !15)
    #dbg_declare(ptr %p_lv1, !24, !DIExpression(), !15)
  %15 = getelementptr inbounds nuw i8, ptr %args, i64 48, !dbg !15
  %p_output0.type_index = load i32, ptr %15, align 8, !dbg !15
    #dbg_value(i32 %p_output0.type_index, !25, !DIExpression(), !15)
    #dbg_value(i32 %p_output0.type_index, !25, !DIExpression(), !15)
  %p_output0.type_index.fr = freeze i32 %p_output0.type_index, !dbg !15
  %16 = icmp sgt i32 %p_output0.type_index.fr, 63, !dbg !15
  br i1 %16, label %assert_end10, label %switch.early.test113, !dbg !15

switch.early.test113:                             ; preds = %assert_end8
  switch i32 %p_output0.type_index.fr, label %assert_fail9 [
    i32 7, label %assert_end10
    i32 4, label %assert_end10
    i32 0, label %assert_end10
  ], !dbg !15, !prof !19

assert_fail9:                                     ; preds = %switch.early.test113
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.14, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end10:                                     ; preds = %switch.early.test113, %switch.early.test113, %switch.early.test113, %assert_end8
  %17 = getelementptr inbounds nuw i8, ptr %args, i64 56, !dbg !15
  %18 = load ptr, ptr %17, align 8, !dbg !15
  %19 = icmp eq i32 %p_output0.type_index.fr, 70, !dbg !15
  %p_output0.idx = select i1 %19, i64 24, i64 0, !dbg !15
  %p_output0 = getelementptr inbounds nuw i8, ptr %18, i64 %p_output0.idx, !dbg !15
    #dbg_declare(ptr %p_output0, !26, !DIExpression(), !15)
    #dbg_declare(ptr %p_output0, !26, !DIExpression(), !15)
  %.not114 = icmp eq ptr %3, null, !dbg !15
  br i1 %.not114, label %assert_fail11, label %assert_end12, !dbg !15, !prof !17

assert_fail11:                                    ; preds = %assert_end10
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end12:                                     ; preds = %assert_end10
  %20 = getelementptr inbounds nuw i8, ptr %p_x, i64 16, !dbg !15
  %21 = load i32, ptr %20, align 4, !dbg !15
  %22 = icmp eq i32 %21, 4, !dbg !15
  br i1 %22, label %assert_end14, label %assert_fail13, !dbg !15, !prof !16

assert_fail13:                                    ; preds = %assert_end12
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.17, ptr nonnull @.str.18, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !15
  br label %common.ret, !dbg !15

assert_end14:                                     ; preds = %assert_end12
  %23 = getelementptr inbounds nuw i8, ptr %p_x, i64 22, !dbg !15
  %24 = load i16, ptr %23, align 2, !dbg !15
  %25 = icmp eq i16 %24, 1, !dbg !15
  %26 = getelementptr inbounds nuw i8, ptr %p_x, i64 21, !dbg !15
  %27 = load i8, ptr %26, align 1, !dbg !15
  %28 = icmp eq i8 %27, 32, !dbg !15
  %29 = getelementptr inbounds nuw i8, ptr %p_x, i64 20, !dbg !15
  %30 = load i8, ptr %29, align 2, !dbg !15
  %31 = icmp eq i8 %30, 2, !dbg !15
  %32 = and i1 %28, %31, !dbg !15
  %33 = and i1 %25, %32, !dbg !15
  br i1 %33, label %assert_end16, label %assert_fail15, !dbg !15, !prof !16

assert_fail15:                                    ; preds = %assert_end14
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.17, ptr nonnull @.str.19, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !15
  br label %common.ret, !dbg !15

assert_end16:                                     ; preds = %assert_end14
  %34 = getelementptr inbounds nuw i8, ptr %p_x, i64 24, !dbg !15
  %fused_conv2d_add_relu.p_x_shape = load ptr, ptr %34, align 8, !dbg !15
    #dbg_declare(ptr %fused_conv2d_add_relu.p_x_shape, !27, !DIExpression(), !15)
    #dbg_declare(ptr %fused_conv2d_add_relu.p_x_shape, !27, !DIExpression(), !15)
  %35 = getelementptr inbounds nuw i8, ptr %p_x, i64 32, !dbg !15
  %fused_conv2d_add_relu.p_x_strides = load ptr, ptr %35, align 8, !dbg !15
    #dbg_declare(ptr %fused_conv2d_add_relu.p_x_strides, !28, !DIExpression(), !15)
    #dbg_declare(ptr %fused_conv2d_add_relu.p_x_strides, !28, !DIExpression(), !15)
  %36 = getelementptr inbounds nuw i8, ptr %p_x, i64 8, !dbg !15
  %37 = load i32, ptr %36, align 8, !dbg !15
  %38 = icmp eq i32 %37, 1, !dbg !15
  br i1 %38, label %assert_end18, label %assert_fail17, !dbg !15, !prof !16

assert_fail17:                                    ; preds = %assert_end16
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.17, ptr nonnull @.str.21, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !15
  br label %common.ret, !dbg !15

assert_end18:                                     ; preds = %assert_end16
  %39 = getelementptr inbounds nuw i8, ptr %p_x, i64 12, !dbg !15
  %dev_id = load i32, ptr %39, align 4, !dbg !15
    #dbg_value(i32 %dev_id, !29, !DIExpression(), !15)
    #dbg_value(i32 %dev_id, !29, !DIExpression(), !15)
  %x = load ptr, ptr %p_x, align 8, !dbg !15
    #dbg_declare(ptr %x, !30, !DIExpression(), !15)
    #dbg_declare(ptr %x, !30, !DIExpression(), !15)
  call void @llvm.assume(i1 true) [ "align"(ptr %x, i64 64) ], !dbg !15
  %.not115 = icmp eq ptr %8, null, !dbg !15
  br i1 %.not115, label %assert_fail19, label %assert_end20, !dbg !15, !prof !17

assert_fail19:                                    ; preds = %assert_end18
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end20:                                     ; preds = %assert_end18
  %40 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 16, !dbg !15
  %41 = load i32, ptr %40, align 4, !dbg !15
  %42 = icmp eq i32 %41, 4, !dbg !15
  br i1 %42, label %assert_end22, label %assert_fail21, !dbg !15, !prof !16

assert_fail21:                                    ; preds = %assert_end20
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.23, ptr nonnull @.str.18, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !15
  br label %common.ret, !dbg !15

assert_end22:                                     ; preds = %assert_end20
  %43 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 22, !dbg !15
  %44 = load i16, ptr %43, align 2, !dbg !15
  %45 = icmp eq i16 %44, 1, !dbg !15
  %46 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 21, !dbg !15
  %47 = load i8, ptr %46, align 1, !dbg !15
  %48 = icmp eq i8 %47, 32, !dbg !15
  %49 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 20, !dbg !15
  %50 = load i8, ptr %49, align 2, !dbg !15
  %51 = icmp eq i8 %50, 2, !dbg !15
  %52 = and i1 %48, %51, !dbg !15
  %53 = and i1 %45, %52, !dbg !15
  br i1 %53, label %assert_end24, label %assert_fail23, !dbg !15, !prof !16

assert_fail23:                                    ; preds = %assert_end22
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.23, ptr nonnull @.str.19, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !15
  br label %common.ret, !dbg !15

assert_end24:                                     ; preds = %assert_end22
  %54 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 24, !dbg !15
  %fused_conv2d_add_relu.p_p_conv_weight_shape = load ptr, ptr %54, align 8, !dbg !15
    #dbg_declare(ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, !33, !DIExpression(), !15)
    #dbg_declare(ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, !33, !DIExpression(), !15)
  %55 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 32, !dbg !15
  %fused_conv2d_add_relu.p_p_conv_weight_strides = load ptr, ptr %55, align 8, !dbg !15
    #dbg_declare(ptr %fused_conv2d_add_relu.p_p_conv_weight_strides, !34, !DIExpression(), !15)
    #dbg_declare(ptr %fused_conv2d_add_relu.p_p_conv_weight_strides, !34, !DIExpression(), !15)
  %56 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 8, !dbg !15
  %57 = load i32, ptr %56, align 8, !dbg !15
  %58 = icmp eq i32 %57, 1, !dbg !15
  br i1 %58, label %assert_end26, label %assert_fail25, !dbg !15, !prof !16

assert_fail25:                                    ; preds = %assert_end24
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.23, ptr nonnull @.str.21, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !15
  br label %common.ret, !dbg !15

assert_end26:                                     ; preds = %assert_end24
  %p_conv_weight = load ptr, ptr %p_p_conv_weight, align 8, !dbg !15
    #dbg_declare(ptr %p_conv_weight, !35, !DIExpression(), !15)
    #dbg_declare(ptr %p_conv_weight, !35, !DIExpression(), !15)
  call void @llvm.assume(i1 true) [ "align"(ptr %p_conv_weight, i64 64) ], !dbg !15
  %.not116 = icmp eq ptr %13, null, !dbg !15
  br i1 %.not116, label %assert_fail27, label %assert_end28, !dbg !15, !prof !17

assert_fail27:                                    ; preds = %assert_end26
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.13, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end28:                                     ; preds = %assert_end26
  %59 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 16, !dbg !15
  %60 = load i32, ptr %59, align 4, !dbg !15
  %61 = icmp eq i32 %60, 4, !dbg !15
  br i1 %61, label %assert_end30, label %assert_fail29, !dbg !15, !prof !16

assert_fail29:                                    ; preds = %assert_end28
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.24, ptr nonnull @.str.18, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !15
  br label %common.ret, !dbg !15

assert_end30:                                     ; preds = %assert_end28
  %62 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 22, !dbg !15
  %63 = load i16, ptr %62, align 2, !dbg !15
  %64 = icmp eq i16 %63, 1, !dbg !15
  %65 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 21, !dbg !15
  %66 = load i8, ptr %65, align 1, !dbg !15
  %67 = icmp eq i8 %66, 32, !dbg !15
  %68 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 20, !dbg !15
  %69 = load i8, ptr %68, align 2, !dbg !15
  %70 = icmp eq i8 %69, 2, !dbg !15
  %71 = and i1 %67, %70, !dbg !15
  %72 = and i1 %64, %71, !dbg !15
  br i1 %72, label %assert_end32, label %assert_fail31, !dbg !15, !prof !16

assert_fail31:                                    ; preds = %assert_end30
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.24, ptr nonnull @.str.19, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !15
  br label %common.ret, !dbg !15

assert_end32:                                     ; preds = %assert_end30
  %73 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 24, !dbg !15
  %fused_conv2d_add_relu.p_lv1_shape = load ptr, ptr %73, align 8, !dbg !15
    #dbg_declare(ptr %fused_conv2d_add_relu.p_lv1_shape, !36, !DIExpression(), !15)
    #dbg_declare(ptr %fused_conv2d_add_relu.p_lv1_shape, !36, !DIExpression(), !15)
  %74 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 32, !dbg !15
  %fused_conv2d_add_relu.p_lv1_strides = load ptr, ptr %74, align 8, !dbg !15
    #dbg_declare(ptr %fused_conv2d_add_relu.p_lv1_strides, !37, !DIExpression(), !15)
    #dbg_declare(ptr %fused_conv2d_add_relu.p_lv1_strides, !37, !DIExpression(), !15)
  %75 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 8, !dbg !15
  %76 = load i32, ptr %75, align 8, !dbg !15
  %77 = icmp eq i32 %76, 1, !dbg !15
  br i1 %77, label %assert_end34, label %assert_fail33, !dbg !15, !prof !16

assert_fail33:                                    ; preds = %assert_end32
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.24, ptr nonnull @.str.21, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !15
  br label %common.ret, !dbg !15

assert_end34:                                     ; preds = %assert_end32
  %lv1 = load ptr, ptr %p_lv1, align 8, !dbg !15
    #dbg_declare(ptr %lv1, !38, !DIExpression(), !15)
    #dbg_declare(ptr %lv1, !38, !DIExpression(), !15)
  call void @llvm.assume(i1 true) [ "align"(ptr %lv1, i64 64) ], !dbg !15
  %.not117 = icmp eq ptr %18, null, !dbg !15
  br i1 %.not117, label %assert_fail35, label %assert_end36, !dbg !15, !prof !17

assert_fail35:                                    ; preds = %assert_end34
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.14, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end36:                                     ; preds = %assert_end34
  %78 = getelementptr inbounds nuw i8, ptr %p_output0, i64 16, !dbg !15
  %79 = load i32, ptr %78, align 4, !dbg !15
  %80 = icmp eq i32 %79, 4, !dbg !15
  br i1 %80, label %assert_end38, label %assert_fail37, !dbg !15, !prof !16

assert_fail37:                                    ; preds = %assert_end36
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.25, ptr nonnull @.str.18, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !15
  br label %common.ret, !dbg !15

assert_end38:                                     ; preds = %assert_end36
  %81 = getelementptr inbounds nuw i8, ptr %p_output0, i64 22, !dbg !15
  %82 = load i16, ptr %81, align 2, !dbg !15
  %83 = icmp eq i16 %82, 1, !dbg !15
  %84 = getelementptr inbounds nuw i8, ptr %p_output0, i64 21, !dbg !15
  %85 = load i8, ptr %84, align 1, !dbg !15
  %86 = icmp eq i8 %85, 32, !dbg !15
  %87 = getelementptr inbounds nuw i8, ptr %p_output0, i64 20, !dbg !15
  %88 = load i8, ptr %87, align 2, !dbg !15
  %89 = icmp eq i8 %88, 2, !dbg !15
  %90 = and i1 %86, %89, !dbg !15
  %91 = and i1 %83, %90, !dbg !15
  br i1 %91, label %assert_end40, label %assert_fail39, !dbg !15, !prof !16

assert_fail39:                                    ; preds = %assert_end38
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.25, ptr nonnull @.str.19, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !15
  br label %common.ret, !dbg !15

assert_end40:                                     ; preds = %assert_end38
  %92 = getelementptr inbounds nuw i8, ptr %p_output0, i64 24, !dbg !15
  %fused_conv2d_add_relu.p_output0_shape = load ptr, ptr %92, align 8, !dbg !15
    #dbg_declare(ptr %fused_conv2d_add_relu.p_output0_shape, !39, !DIExpression(), !15)
    #dbg_declare(ptr %fused_conv2d_add_relu.p_output0_shape, !39, !DIExpression(), !15)
  %93 = getelementptr inbounds nuw i8, ptr %p_output0, i64 32, !dbg !15
  %fused_conv2d_add_relu.p_output0_strides = load ptr, ptr %93, align 8, !dbg !15
    #dbg_declare(ptr %fused_conv2d_add_relu.p_output0_strides, !40, !DIExpression(), !15)
    #dbg_declare(ptr %fused_conv2d_add_relu.p_output0_strides, !40, !DIExpression(), !15)
  %94 = getelementptr inbounds nuw i8, ptr %p_output0, i64 8, !dbg !15
  %95 = load i32, ptr %94, align 8, !dbg !15
  %96 = icmp eq i32 %95, 1, !dbg !15
  br i1 %96, label %assert_end42, label %assert_fail41, !dbg !15, !prof !16

assert_fail41:                                    ; preds = %assert_end40
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.25, ptr nonnull @.str.21, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !15
  br label %common.ret, !dbg !15

assert_end42:                                     ; preds = %assert_end40
  %compute = load ptr, ptr %p_output0, align 8, !dbg !15
    #dbg_declare(ptr %compute, !41, !DIExpression(), !15)
    #dbg_declare(ptr %compute, !41, !DIExpression(), !15)
  call void @llvm.assume(i1 true) [ "align"(ptr %compute, i64 64) ], !dbg !15
  %.not118 = icmp eq ptr %fused_conv2d_add_relu.p_x_strides, null, !dbg !15
  br i1 %.not118, label %if_end, label %if_then, !dbg !15, !prof !17

if_then:                                          ; preds = %assert_end42
  %97 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_x_strides, i64 8, !dbg !15
  %98 = load i64, ptr %97, align 8, !dbg !15
  %99 = icmp eq i64 %98, 256, !dbg !15
  %100 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_x_strides, i64 16, !dbg !15
  %101 = load i64, ptr %100, align 8, !dbg !15
  %102 = icmp eq i64 %101, 16, !dbg !15
  %103 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_x_strides, i64 24, !dbg !15
  %104 = load i64, ptr %103, align 8, !dbg !15
  %105 = icmp eq i64 %104, 1, !dbg !15
  %106 = and i1 %102, %105, !dbg !15
  %107 = and i1 %99, %106, !dbg !15
  br i1 %107, label %if_end, label %assert_fail43, !dbg !15, !prof !16

if_end:                                           ; preds = %if_then, %assert_end42
  %.not119 = icmp eq ptr %x, null, !dbg !15
  br i1 %.not119, label %assert_fail45, label %assert_end46, !dbg !15, !prof !17

assert_fail43:                                    ; preds = %if_then
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.17, ptr nonnull @.str.26, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.27, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_fail45:                                    ; preds = %if_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.17, ptr nonnull @.str.28, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.29), !dbg !15
  br label %common.ret, !dbg !15

assert_end46:                                     ; preds = %if_end
  %.not120 = icmp eq ptr %fused_conv2d_add_relu.p_p_conv_weight_strides, null, !dbg !15
  br i1 %.not120, label %if_end48, label %if_then47, !dbg !15, !prof !17

if_then47:                                        ; preds = %assert_end46
  %108 = load <4 x i64>, ptr %fused_conv2d_add_relu.p_p_conv_weight_strides, align 8, !dbg !15
  %109 = icmp ne <4 x i64> %108, <i64 27, i64 9, i64 3, i64 1>, !dbg !15
  %110 = bitcast <4 x i1> %109 to i4, !dbg !15
  %111 = icmp eq i4 %110, 0, !dbg !15
  br i1 %111, label %if_end48, label %assert_fail49, !dbg !15, !prof !16

if_end48:                                         ; preds = %if_then47, %assert_end46
  %112 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 12, !dbg !15
  %113 = load i32, ptr %112, align 4, !dbg !15
  %114 = icmp eq i32 %dev_id, %113, !dbg !15
  br i1 %114, label %assert_end52, label %assert_fail51, !dbg !15, !prof !16

assert_fail49:                                    ; preds = %if_then47
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.23, ptr nonnull @.str.26, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.27, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_fail51:                                    ; preds = %if_end48
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.30, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.32, ptr nonnull @.str.33), !dbg !15
  br label %common.ret, !dbg !15

assert_end52:                                     ; preds = %if_end48
  %.not121 = icmp eq ptr %p_conv_weight, null, !dbg !15
  br i1 %.not121, label %assert_fail53, label %assert_end54, !dbg !15, !prof !17

assert_fail53:                                    ; preds = %assert_end52
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.23, ptr nonnull @.str.28, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.29), !dbg !15
  br label %common.ret, !dbg !15

assert_end54:                                     ; preds = %assert_end52
  %.not122 = icmp eq ptr %fused_conv2d_add_relu.p_lv1_strides, null, !dbg !15
  br i1 %.not122, label %if_end56, label %if_then55, !dbg !15, !prof !17

if_then55:                                        ; preds = %assert_end54
  %115 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_lv1_strides, i64 8, !dbg !15
  %116 = load i64, ptr %115, align 8, !dbg !15
  %117 = icmp eq i64 %116, 1, !dbg !15
  br i1 %117, label %if_end56, label %assert_fail57, !dbg !15, !prof !16

if_end56:                                         ; preds = %if_then55, %assert_end54
  %118 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 12, !dbg !15
  %119 = load i32, ptr %118, align 4, !dbg !15
  %120 = icmp eq i32 %dev_id, %119, !dbg !15
  br i1 %120, label %assert_end60, label %assert_fail59, !dbg !15, !prof !16

assert_fail57:                                    ; preds = %if_then55
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.24, ptr nonnull @.str.26, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.27, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_fail59:                                    ; preds = %if_end56
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.34, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.32, ptr nonnull @.str.33), !dbg !15
  br label %common.ret, !dbg !15

assert_end60:                                     ; preds = %if_end56
  %.not123 = icmp eq ptr %lv1, null, !dbg !15
  br i1 %.not123, label %assert_fail61, label %assert_end62, !dbg !15, !prof !17

assert_fail61:                                    ; preds = %assert_end60
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.24, ptr nonnull @.str.28, ptr nonnull @.str.13, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.29), !dbg !15
  br label %common.ret, !dbg !15

assert_end62:                                     ; preds = %assert_end60
  %.not124 = icmp eq ptr %fused_conv2d_add_relu.p_output0_strides, null, !dbg !15
  br i1 %.not124, label %if_end64, label %if_then63, !dbg !15, !prof !17

if_then63:                                        ; preds = %assert_end62
  %121 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_strides, i64 8, !dbg !15
  %122 = load i64, ptr %121, align 8, !dbg !15
  %123 = icmp eq i64 %122, 256, !dbg !15
  %124 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_strides, i64 16, !dbg !15
  %125 = load i64, ptr %124, align 8, !dbg !15
  %126 = icmp eq i64 %125, 16, !dbg !15
  %127 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_strides, i64 24, !dbg !15
  %128 = load i64, ptr %127, align 8, !dbg !15
  %129 = icmp eq i64 %128, 1, !dbg !15
  %130 = and i1 %126, %129, !dbg !15
  %131 = and i1 %123, %130, !dbg !15
  br i1 %131, label %if_end64, label %assert_fail65, !dbg !15, !prof !16

if_end64:                                         ; preds = %if_then63, %assert_end62
  %132 = getelementptr inbounds nuw i8, ptr %p_output0, i64 12, !dbg !15
  %133 = load i32, ptr %132, align 4, !dbg !15
  %134 = icmp eq i32 %dev_id, %133, !dbg !15
  br i1 %134, label %assert_end68, label %assert_fail67, !dbg !15, !prof !16

assert_fail65:                                    ; preds = %if_then63
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.25, ptr nonnull @.str.26, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.27, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_fail67:                                    ; preds = %if_end64
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.35, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.32, ptr nonnull @.str.33), !dbg !15
  br label %common.ret, !dbg !15

assert_end68:                                     ; preds = %if_end64
  %.not125 = icmp eq ptr %compute, null, !dbg !15
  br i1 %.not125, label %assert_fail69, label %assert_end70, !dbg !15, !prof !17

assert_fail69:                                    ; preds = %assert_end68
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.25, ptr nonnull @.str.28, ptr nonnull @.str.14, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.29), !dbg !15
  br label %common.ret, !dbg !15

assert_end70:                                     ; preds = %assert_end68
  %135 = load i64, ptr %fused_conv2d_add_relu.p_x_shape, align 8, !dbg !15
  %136 = icmp eq i64 %135, 1, !dbg !15
  br i1 %136, label %assert_end72, label %assert_fail71, !dbg !15, !prof !16

assert_fail71:                                    ; preds = %assert_end70
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.37, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end72:                                     ; preds = %assert_end70
  %137 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_x_shape, i64 8, !dbg !15
  %138 = load i64, ptr %137, align 8, !dbg !15
  %139 = icmp eq i64 %138, 3, !dbg !15
  br i1 %139, label %assert_end74, label %assert_fail73, !dbg !15, !prof !16

assert_fail73:                                    ; preds = %assert_end72
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.38, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end74:                                     ; preds = %assert_end72
  %140 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_x_shape, i64 16, !dbg !15
  %141 = load i64, ptr %140, align 8, !dbg !15
  %142 = icmp eq i64 %141, 16, !dbg !15
  br i1 %142, label %assert_end76, label %assert_fail75, !dbg !15, !prof !16

assert_fail75:                                    ; preds = %assert_end74
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.39, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !15
  br label %common.ret, !dbg !15

assert_end76:                                     ; preds = %assert_end74
  %143 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_x_shape, i64 24, !dbg !15
  %144 = load i64, ptr %143, align 8, !dbg !15
  %145 = icmp eq i64 %144, 16, !dbg !15
  br i1 %145, label %assert_end78, label %assert_fail77, !dbg !15, !prof !16

assert_fail77:                                    ; preds = %assert_end76
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.41, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !15
  br label %common.ret, !dbg !15

assert_end78:                                     ; preds = %assert_end76
  %146 = getelementptr inbounds nuw i8, ptr %p_x, i64 40, !dbg !15
  %147 = load i64, ptr %146, align 8, !dbg !15
  %148 = icmp eq i64 %147, 0, !dbg !15
  br i1 %148, label %assert_end80, label %assert_fail79, !dbg !15, !prof !16

assert_fail79:                                    ; preds = %assert_end78
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.42, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end80:                                     ; preds = %assert_end78
  %149 = load i64, ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, align 8, !dbg !15
  %150 = icmp eq i64 %149, 8, !dbg !15
  br i1 %150, label %assert_end82, label %assert_fail81, !dbg !15, !prof !16

assert_fail81:                                    ; preds = %assert_end80
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.43, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !15
  br label %common.ret, !dbg !15

assert_end82:                                     ; preds = %assert_end80
  %151 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, i64 8, !dbg !15
  %152 = load i64, ptr %151, align 8, !dbg !15
  %153 = icmp eq i64 %152, 3, !dbg !15
  br i1 %153, label %assert_end84, label %assert_fail83, !dbg !15, !prof !16

assert_fail83:                                    ; preds = %assert_end82
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.45, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end84:                                     ; preds = %assert_end82
  %154 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, i64 16, !dbg !15
  %155 = load i64, ptr %154, align 8, !dbg !15
  %156 = icmp eq i64 %155, 3, !dbg !15
  br i1 %156, label %assert_end86, label %assert_fail85, !dbg !15, !prof !16

assert_fail85:                                    ; preds = %assert_end84
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.46, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end86:                                     ; preds = %assert_end84
  %157 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, i64 24, !dbg !15
  %158 = load i64, ptr %157, align 8, !dbg !15
  %159 = icmp eq i64 %158, 3, !dbg !15
  br i1 %159, label %assert_end88, label %assert_fail87, !dbg !15, !prof !16

assert_fail87:                                    ; preds = %assert_end86
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.47, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end88:                                     ; preds = %assert_end86
  %160 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 40, !dbg !15
  %161 = load i64, ptr %160, align 8, !dbg !15
  %162 = icmp eq i64 %161, 0, !dbg !15
  br i1 %162, label %assert_end90, label %assert_fail89, !dbg !15, !prof !16

assert_fail89:                                    ; preds = %assert_end88
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.48, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end90:                                     ; preds = %assert_end88
  %163 = load i64, ptr %fused_conv2d_add_relu.p_lv1_shape, align 8, !dbg !15
  %164 = icmp eq i64 %163, 1, !dbg !15
  br i1 %164, label %assert_end92, label %assert_fail91, !dbg !15, !prof !16

assert_fail91:                                    ; preds = %assert_end90
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.49, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end92:                                     ; preds = %assert_end90
  %165 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_lv1_shape, i64 8, !dbg !15
  %166 = load i64, ptr %165, align 8, !dbg !15
  %167 = icmp eq i64 %166, 8, !dbg !15
  br i1 %167, label %assert_end94, label %assert_fail93, !dbg !15, !prof !16

assert_fail93:                                    ; preds = %assert_end92
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.50, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !15
  br label %common.ret, !dbg !15

assert_end94:                                     ; preds = %assert_end92
  %168 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_lv1_shape, i64 16, !dbg !15
  %169 = load i64, ptr %168, align 8, !dbg !15
  %170 = icmp eq i64 %169, 1, !dbg !15
  br i1 %170, label %assert_end96, label %assert_fail95, !dbg !15, !prof !16

assert_fail95:                                    ; preds = %assert_end94
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.51, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end96:                                     ; preds = %assert_end94
  %171 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_lv1_shape, i64 24, !dbg !15
  %172 = load i64, ptr %171, align 8, !dbg !15
  %173 = icmp eq i64 %172, 1, !dbg !15
  br i1 %173, label %assert_end98, label %assert_fail97, !dbg !15, !prof !16

assert_fail97:                                    ; preds = %assert_end96
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.52, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end98:                                     ; preds = %assert_end96
  %174 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 40, !dbg !15
  %175 = load i64, ptr %174, align 8, !dbg !15
  %176 = icmp eq i64 %175, 0, !dbg !15
  br i1 %176, label %assert_end100, label %assert_fail99, !dbg !15, !prof !16

assert_fail99:                                    ; preds = %assert_end98
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.53, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end100:                                    ; preds = %assert_end98
  %177 = load i64, ptr %fused_conv2d_add_relu.p_output0_shape, align 8, !dbg !15
  %178 = icmp eq i64 %177, 1, !dbg !15
  br i1 %178, label %assert_end102, label %assert_fail101, !dbg !15, !prof !16

assert_fail101:                                   ; preds = %assert_end100
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.54, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end102:                                    ; preds = %assert_end100
  %179 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_shape, i64 8, !dbg !15
  %180 = load i64, ptr %179, align 8, !dbg !15
  %181 = icmp eq i64 %180, 8, !dbg !15
  br i1 %181, label %assert_end104, label %assert_fail103, !dbg !15, !prof !16

assert_fail103:                                   ; preds = %assert_end102
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.55, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !15
  br label %common.ret, !dbg !15

assert_end104:                                    ; preds = %assert_end102
  %182 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_shape, i64 16, !dbg !15
  %183 = load i64, ptr %182, align 8, !dbg !15
  %184 = icmp eq i64 %183, 16, !dbg !15
  br i1 %184, label %assert_end106, label %assert_fail105, !dbg !15, !prof !16

assert_fail105:                                   ; preds = %assert_end104
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.56, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !15
  br label %common.ret, !dbg !15

assert_end106:                                    ; preds = %assert_end104
  %185 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_shape, i64 24, !dbg !15
  %186 = load i64, ptr %185, align 8, !dbg !15
  %187 = icmp eq i64 %186, 16, !dbg !15
  br i1 %187, label %assert_end108, label %assert_fail107, !dbg !15, !prof !16

assert_fail107:                                   ; preds = %assert_end106
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.57, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !15
  br label %common.ret, !dbg !15

assert_end108:                                    ; preds = %assert_end106
  %188 = getelementptr inbounds nuw i8, ptr %p_output0, i64 40, !dbg !15
  %189 = load i64, ptr %188, align 8, !dbg !15
  %190 = icmp eq i64 %189, 0, !dbg !15
  br i1 %190, label %assert_end110, label %assert_fail109, !dbg !15, !prof !16

assert_fail109:                                   ; preds = %assert_end108
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.58, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end110:                                    ; preds = %assert_end108
  %191 = tail call fastcc i32 @fused_conv2d_add_relu_compute_(i32 %dev_id, ptr nonnull %x, ptr nonnull %p_conv_weight, ptr nonnull %lv1, ptr nonnull %compute), !dbg !15
  br label %common.ret, !dbg !15
}

define dllexport range(i32 -1, 1) i32 @__tvm_ffi_fused_matmul_add1_gelu(ptr noalias readnone captures(none) %self_handle, ptr noalias readonly captures(address_is_null) %args, i32 %num_args, ptr noalias readnone captures(none) %result) local_unnamed_addr #0 !dbg !42 {
entry:
    #dbg_value(ptr %self_handle, !44, !DIExpression(), !48)
    #dbg_value(ptr %args, !45, !DIExpression(), !48)
    #dbg_value(i32 %num_args, !46, !DIExpression(), !48)
    #dbg_value(ptr %result, !47, !DIExpression(), !48)
  %0 = icmp eq i32 %num_args, 4, !dbg !48
  br i1 %0, label %assert_end, label %assert_fail, !dbg !48, !prof !16

common.ret:                                       ; preds = %assert_end92, %assert_fail91, %assert_fail89, %assert_fail87, %assert_fail85, %assert_fail83, %assert_fail81, %assert_fail79, %assert_fail77, %assert_fail75, %assert_fail73, %assert_fail71, %assert_fail69, %assert_fail67, %assert_fail65, %assert_fail61, %assert_fail59, %assert_fail57, %assert_fail53, %assert_fail51, %assert_fail49, %assert_fail45, %assert_fail43, %assert_fail41, %assert_fail39, %assert_fail37, %assert_fail35, %assert_fail33, %assert_fail31, %assert_fail29, %assert_fail27, %assert_fail25, %assert_fail23, %assert_fail21, %assert_fail19, %assert_fail17, %assert_fail15, %assert_fail13, %assert_fail11, %assert_fail9, %assert_fail7, %assert_fail5, %assert_fail3, %assert_fail1, %assert_fail
  %common.ret.op = phi i32 [ -1, %assert_fail ], [ -1, %assert_fail1 ], [ -1, %assert_fail3 ], [ -1, %assert_fail5 ], [ -1, %assert_fail7 ], [ -1, %assert_fail9 ], [ -1, %assert_fail11 ], [ -1, %assert_fail13 ], [ -1, %assert_fail15 ], [ -1, %assert_fail17 ], [ -1, %assert_fail19 ], [ -1, %assert_fail21 ], [ -1, %assert_fail23 ], [ -1, %assert_fail25 ], [ -1, %assert_fail27 ], [ -1, %assert_fail29 ], [ -1, %assert_fail31 ], [ -1, %assert_fail33 ], [ -1, %assert_fail35 ], [ -1, %assert_fail37 ], [ -1, %assert_fail39 ], [ -1, %assert_fail41 ], [ -1, %assert_fail43 ], [ -1, %assert_fail45 ], [ -1, %assert_fail49 ], [ -1, %assert_fail51 ], [ -1, %assert_fail53 ], [ -1, %assert_fail57 ], [ -1, %assert_fail59 ], [ -1, %assert_fail61 ], [ -1, %assert_fail65 ], [ -1, %assert_fail67 ], [ -1, %assert_fail69 ], [ -1, %assert_fail71 ], [ -1, %assert_fail73 ], [ -1, %assert_fail75 ], [ -1, %assert_fail77 ], [ -1, %assert_fail79 ], [ -1, %assert_fail81 ], [ -1, %assert_fail83 ], [ -1, %assert_fail85 ], [ -1, %assert_fail87 ], [ -1, %assert_fail89 ], [ -1, %assert_fail91 ], [ 0, %assert_end92 ]
  ret i32 %common.ret.op, !dbg !48

assert_fail:                                      ; preds = %entry
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.1, ptr nonnull @.str.2, ptr nonnull @.str.3, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.6), !dbg !48
  br label %common.ret, !dbg !48

assert_end:                                       ; preds = %entry
  %.not = icmp eq ptr %args, null, !dbg !48
  br i1 %.not, label %assert_fail1, label %assert_end2, !dbg !48, !prof !17

assert_fail1:                                     ; preds = %assert_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 4, ptr nonnull @.str.7, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.6, ptr null, ptr null), !dbg !48
  br label %common.ret, !dbg !48

assert_end2:                                      ; preds = %assert_end
  %p_lv4.type_index = load i32, ptr %args, align 4, !dbg !48
    #dbg_value(i32 %p_lv4.type_index, !49, !DIExpression(), !48)
    #dbg_value(i32 %p_lv4.type_index, !49, !DIExpression(), !48)
  %p_lv4.type_index.fr = freeze i32 %p_lv4.type_index, !dbg !48
  %1 = icmp sgt i32 %p_lv4.type_index.fr, 63, !dbg !48
  br i1 %1, label %assert_end4, label %switch.early.test, !dbg !48

switch.early.test:                                ; preds = %assert_end2
  switch i32 %p_lv4.type_index.fr, label %assert_fail3 [
    i32 7, label %assert_end4
    i32 4, label %assert_end4
    i32 0, label %assert_end4
  ], !dbg !48, !prof !19

assert_fail3:                                     ; preds = %switch.early.test
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !48
  br label %common.ret, !dbg !48

assert_end4:                                      ; preds = %switch.early.test, %switch.early.test, %switch.early.test, %assert_end2
  %2 = getelementptr inbounds nuw i8, ptr %args, i64 8, !dbg !48
  %3 = load ptr, ptr %2, align 8, !dbg !48
  %4 = icmp eq i32 %p_lv4.type_index.fr, 70, !dbg !48
  %p_lv4.idx = select i1 %4, i64 24, i64 0, !dbg !48
  %p_lv4 = getelementptr inbounds nuw i8, ptr %3, i64 %p_lv4.idx, !dbg !48
    #dbg_declare(ptr %p_lv4, !50, !DIExpression(), !48)
    #dbg_declare(ptr %p_lv4, !50, !DIExpression(), !48)
  %5 = getelementptr inbounds nuw i8, ptr %args, i64 16, !dbg !48
  %p_lv5.type_index = load i32, ptr %5, align 8, !dbg !48
    #dbg_value(i32 %p_lv5.type_index, !51, !DIExpression(), !48)
    #dbg_value(i32 %p_lv5.type_index, !51, !DIExpression(), !48)
  %p_lv5.type_index.fr = freeze i32 %p_lv5.type_index, !dbg !48
  %6 = icmp sgt i32 %p_lv5.type_index.fr, 63, !dbg !48
  br i1 %6, label %assert_end6, label %switch.early.test93, !dbg !48

switch.early.test93:                              ; preds = %assert_end4
  switch i32 %p_lv5.type_index.fr, label %assert_fail5 [
    i32 7, label %assert_end6
    i32 4, label %assert_end6
    i32 0, label %assert_end6
  ], !dbg !48, !prof !19

assert_fail5:                                     ; preds = %switch.early.test93
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !48
  br label %common.ret, !dbg !48

assert_end6:                                      ; preds = %switch.early.test93, %switch.early.test93, %switch.early.test93, %assert_end4
  %7 = getelementptr inbounds nuw i8, ptr %args, i64 24, !dbg !48
  %8 = load ptr, ptr %7, align 8, !dbg !48
  %9 = icmp eq i32 %p_lv5.type_index.fr, 70, !dbg !48
  %p_lv5.idx = select i1 %9, i64 24, i64 0, !dbg !48
  %p_lv5 = getelementptr inbounds nuw i8, ptr %8, i64 %p_lv5.idx, !dbg !48
    #dbg_declare(ptr %p_lv5, !52, !DIExpression(), !48)
    #dbg_declare(ptr %p_lv5, !52, !DIExpression(), !48)
  %10 = getelementptr inbounds nuw i8, ptr %args, i64 32, !dbg !48
  %p_p_fc_bias.type_index = load i32, ptr %10, align 8, !dbg !48
    #dbg_value(i32 %p_p_fc_bias.type_index, !53, !DIExpression(), !48)
    #dbg_value(i32 %p_p_fc_bias.type_index, !53, !DIExpression(), !48)
  %p_p_fc_bias.type_index.fr = freeze i32 %p_p_fc_bias.type_index, !dbg !48
  %11 = icmp sgt i32 %p_p_fc_bias.type_index.fr, 63, !dbg !48
  br i1 %11, label %assert_end8, label %switch.early.test94, !dbg !48

switch.early.test94:                              ; preds = %assert_end6
  switch i32 %p_p_fc_bias.type_index.fr, label %assert_fail7 [
    i32 7, label %assert_end8
    i32 4, label %assert_end8
    i32 0, label %assert_end8
  ], !dbg !48, !prof !19

assert_fail7:                                     ; preds = %switch.early.test94
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.13, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !48
  br label %common.ret, !dbg !48

assert_end8:                                      ; preds = %switch.early.test94, %switch.early.test94, %switch.early.test94, %assert_end6
  %12 = getelementptr inbounds nuw i8, ptr %args, i64 40, !dbg !48
  %13 = load ptr, ptr %12, align 8, !dbg !48
  %14 = icmp eq i32 %p_p_fc_bias.type_index.fr, 70, !dbg !48
  %p_p_fc_bias.idx = select i1 %14, i64 24, i64 0, !dbg !48
  %p_p_fc_bias = getelementptr inbounds nuw i8, ptr %13, i64 %p_p_fc_bias.idx, !dbg !48
    #dbg_declare(ptr %p_p_fc_bias, !54, !DIExpression(), !48)
    #dbg_declare(ptr %p_p_fc_bias, !54, !DIExpression(), !48)
  %15 = getelementptr inbounds nuw i8, ptr %args, i64 48, !dbg !48
  %p_output0.type_index = load i32, ptr %15, align 8, !dbg !48
    #dbg_value(i32 %p_output0.type_index, !55, !DIExpression(), !48)
    #dbg_value(i32 %p_output0.type_index, !55, !DIExpression(), !48)
  %p_output0.type_index.fr = freeze i32 %p_output0.type_index, !dbg !48
  %16 = icmp sgt i32 %p_output0.type_index.fr, 63, !dbg !48
  br i1 %16, label %assert_end10, label %switch.early.test95, !dbg !48

switch.early.test95:                              ; preds = %assert_end8
  switch i32 %p_output0.type_index.fr, label %assert_fail9 [
    i32 7, label %assert_end10
    i32 4, label %assert_end10
    i32 0, label %assert_end10
  ], !dbg !48, !prof !19

assert_fail9:                                     ; preds = %switch.early.test95
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.14, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !48
  br label %common.ret, !dbg !48

assert_end10:                                     ; preds = %switch.early.test95, %switch.early.test95, %switch.early.test95, %assert_end8
  %17 = getelementptr inbounds nuw i8, ptr %args, i64 56, !dbg !48
  %18 = load ptr, ptr %17, align 8, !dbg !48
  %19 = icmp eq i32 %p_output0.type_index.fr, 70, !dbg !48
  %p_output0.idx = select i1 %19, i64 24, i64 0, !dbg !48
  %p_output0 = getelementptr inbounds nuw i8, ptr %18, i64 %p_output0.idx, !dbg !48
    #dbg_declare(ptr %p_output0, !56, !DIExpression(), !48)
    #dbg_declare(ptr %p_output0, !56, !DIExpression(), !48)
  %.not96 = icmp eq ptr %3, null, !dbg !48
  br i1 %.not96, label %assert_fail11, label %assert_end12, !dbg !48, !prof !17

assert_fail11:                                    ; preds = %assert_end10
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !48
  br label %common.ret, !dbg !48

assert_end12:                                     ; preds = %assert_end10
  %20 = getelementptr inbounds nuw i8, ptr %p_lv4, i64 16, !dbg !48
  %21 = load i32, ptr %20, align 4, !dbg !48
  %22 = icmp eq i32 %21, 2, !dbg !48
  br i1 %22, label %assert_end14, label %assert_fail13, !dbg !48, !prof !16

assert_fail13:                                    ; preds = %assert_end12
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.60, ptr nonnull @.str.18, ptr nonnull @.str.9, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !48
  br label %common.ret, !dbg !48

assert_end14:                                     ; preds = %assert_end12
  %23 = getelementptr inbounds nuw i8, ptr %p_lv4, i64 22, !dbg !48
  %24 = load i16, ptr %23, align 2, !dbg !48
  %25 = icmp eq i16 %24, 1, !dbg !48
  %26 = getelementptr inbounds nuw i8, ptr %p_lv4, i64 21, !dbg !48
  %27 = load i8, ptr %26, align 1, !dbg !48
  %28 = icmp eq i8 %27, 32, !dbg !48
  %29 = getelementptr inbounds nuw i8, ptr %p_lv4, i64 20, !dbg !48
  %30 = load i8, ptr %29, align 2, !dbg !48
  %31 = icmp eq i8 %30, 2, !dbg !48
  %32 = and i1 %28, %31, !dbg !48
  %33 = and i1 %25, %32, !dbg !48
  br i1 %33, label %assert_end16, label %assert_fail15, !dbg !48, !prof !16

assert_fail15:                                    ; preds = %assert_end14
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.60, ptr nonnull @.str.19, ptr nonnull @.str.9, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !48
  br label %common.ret, !dbg !48

assert_end16:                                     ; preds = %assert_end14
  %34 = getelementptr inbounds nuw i8, ptr %p_lv4, i64 24, !dbg !48
  %fused_matmul_add1_gelu.p_lv4_shape = load ptr, ptr %34, align 8, !dbg !48
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_lv4_shape, !57, !DIExpression(), !48)
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_lv4_shape, !57, !DIExpression(), !48)
  %35 = getelementptr inbounds nuw i8, ptr %p_lv4, i64 32, !dbg !48
  %fused_matmul_add1_gelu.p_lv4_strides = load ptr, ptr %35, align 8, !dbg !48
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_lv4_strides, !58, !DIExpression(), !48)
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_lv4_strides, !58, !DIExpression(), !48)
  %36 = getelementptr inbounds nuw i8, ptr %p_lv4, i64 8, !dbg !48
  %37 = load i32, ptr %36, align 8, !dbg !48
  %38 = icmp eq i32 %37, 1, !dbg !48
  br i1 %38, label %assert_end18, label %assert_fail17, !dbg !48, !prof !16

assert_fail17:                                    ; preds = %assert_end16
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.60, ptr nonnull @.str.21, ptr nonnull @.str.9, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !48
  br label %common.ret, !dbg !48

assert_end18:                                     ; preds = %assert_end16
  %39 = getelementptr inbounds nuw i8, ptr %p_lv4, i64 12, !dbg !48
  %dev_id = load i32, ptr %39, align 4, !dbg !48
    #dbg_value(i32 %dev_id, !59, !DIExpression(), !48)
    #dbg_value(i32 %dev_id, !59, !DIExpression(), !48)
  %lv4 = load ptr, ptr %p_lv4, align 8, !dbg !48
    #dbg_declare(ptr %lv4, !60, !DIExpression(), !48)
    #dbg_declare(ptr %lv4, !60, !DIExpression(), !48)
  call void @llvm.assume(i1 true) [ "align"(ptr %lv4, i64 64) ], !dbg !48
  %.not97 = icmp eq ptr %8, null, !dbg !48
  br i1 %.not97, label %assert_fail19, label %assert_end20, !dbg !48, !prof !17

assert_fail19:                                    ; preds = %assert_end18
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !48
  br label %common.ret, !dbg !48

assert_end20:                                     ; preds = %assert_end18
  %40 = getelementptr inbounds nuw i8, ptr %p_lv5, i64 16, !dbg !48
  %41 = load i32, ptr %40, align 4, !dbg !48
  %42 = icmp eq i32 %41, 2, !dbg !48
  br i1 %42, label %assert_end22, label %assert_fail21, !dbg !48, !prof !16

assert_fail21:                                    ; preds = %assert_end20
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.61, ptr nonnull @.str.18, ptr nonnull @.str.12, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !48
  br label %common.ret, !dbg !48

assert_end22:                                     ; preds = %assert_end20
  %43 = getelementptr inbounds nuw i8, ptr %p_lv5, i64 22, !dbg !48
  %44 = load i16, ptr %43, align 2, !dbg !48
  %45 = icmp eq i16 %44, 1, !dbg !48
  %46 = getelementptr inbounds nuw i8, ptr %p_lv5, i64 21, !dbg !48
  %47 = load i8, ptr %46, align 1, !dbg !48
  %48 = icmp eq i8 %47, 32, !dbg !48
  %49 = getelementptr inbounds nuw i8, ptr %p_lv5, i64 20, !dbg !48
  %50 = load i8, ptr %49, align 2, !dbg !48
  %51 = icmp eq i8 %50, 2, !dbg !48
  %52 = and i1 %48, %51, !dbg !48
  %53 = and i1 %45, %52, !dbg !48
  br i1 %53, label %assert_end24, label %assert_fail23, !dbg !48, !prof !16

assert_fail23:                                    ; preds = %assert_end22
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.61, ptr nonnull @.str.19, ptr nonnull @.str.12, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !48
  br label %common.ret, !dbg !48

assert_end24:                                     ; preds = %assert_end22
  %54 = getelementptr inbounds nuw i8, ptr %p_lv5, i64 24, !dbg !48
  %fused_matmul_add1_gelu.p_lv5_shape = load ptr, ptr %54, align 8, !dbg !48
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_lv5_shape, !61, !DIExpression(), !48)
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_lv5_shape, !61, !DIExpression(), !48)
  %55 = getelementptr inbounds nuw i8, ptr %p_lv5, i64 32, !dbg !48
  %fused_matmul_add1_gelu.p_lv5_strides = load ptr, ptr %55, align 8, !dbg !48
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_lv5_strides, !62, !DIExpression(), !48)
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_lv5_strides, !62, !DIExpression(), !48)
  %56 = getelementptr inbounds nuw i8, ptr %p_lv5, i64 8, !dbg !48
  %57 = load i32, ptr %56, align 8, !dbg !48
  %58 = icmp eq i32 %57, 1, !dbg !48
  br i1 %58, label %assert_end26, label %assert_fail25, !dbg !48, !prof !16

assert_fail25:                                    ; preds = %assert_end24
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.61, ptr nonnull @.str.21, ptr nonnull @.str.12, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !48
  br label %common.ret, !dbg !48

assert_end26:                                     ; preds = %assert_end24
  %lv5 = load ptr, ptr %p_lv5, align 8, !dbg !48
    #dbg_declare(ptr %lv5, !63, !DIExpression(), !48)
    #dbg_declare(ptr %lv5, !63, !DIExpression(), !48)
  call void @llvm.assume(i1 true) [ "align"(ptr %lv5, i64 64) ], !dbg !48
  %.not98 = icmp eq ptr %13, null, !dbg !48
  br i1 %.not98, label %assert_fail27, label %assert_end28, !dbg !48, !prof !17

assert_fail27:                                    ; preds = %assert_end26
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.13, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !48
  br label %common.ret, !dbg !48

assert_end28:                                     ; preds = %assert_end26
  %59 = getelementptr inbounds nuw i8, ptr %p_p_fc_bias, i64 16, !dbg !48
  %60 = load i32, ptr %59, align 4, !dbg !48
  %61 = icmp eq i32 %60, 1, !dbg !48
  br i1 %61, label %assert_end30, label %assert_fail29, !dbg !48, !prof !16

assert_fail29:                                    ; preds = %assert_end28
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.62, ptr nonnull @.str.18, ptr nonnull @.str.13, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !48
  br label %common.ret, !dbg !48

assert_end30:                                     ; preds = %assert_end28
  %62 = getelementptr inbounds nuw i8, ptr %p_p_fc_bias, i64 22, !dbg !48
  %63 = load i16, ptr %62, align 2, !dbg !48
  %64 = icmp eq i16 %63, 1, !dbg !48
  %65 = getelementptr inbounds nuw i8, ptr %p_p_fc_bias, i64 21, !dbg !48
  %66 = load i8, ptr %65, align 1, !dbg !48
  %67 = icmp eq i8 %66, 32, !dbg !48
  %68 = getelementptr inbounds nuw i8, ptr %p_p_fc_bias, i64 20, !dbg !48
  %69 = load i8, ptr %68, align 2, !dbg !48
  %70 = icmp eq i8 %69, 2, !dbg !48
  %71 = and i1 %67, %70, !dbg !48
  %72 = and i1 %64, %71, !dbg !48
  br i1 %72, label %assert_end32, label %assert_fail31, !dbg !48, !prof !16

assert_fail31:                                    ; preds = %assert_end30
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.62, ptr nonnull @.str.19, ptr nonnull @.str.13, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !48
  br label %common.ret, !dbg !48

assert_end32:                                     ; preds = %assert_end30
  %73 = getelementptr inbounds nuw i8, ptr %p_p_fc_bias, i64 24, !dbg !48
  %fused_matmul_add1_gelu.p_p_fc_bias_shape = load ptr, ptr %73, align 8, !dbg !48
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_p_fc_bias_shape, !64, !DIExpression(), !48)
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_p_fc_bias_shape, !64, !DIExpression(), !48)
  %74 = getelementptr inbounds nuw i8, ptr %p_p_fc_bias, i64 32, !dbg !48
  %fused_matmul_add1_gelu.p_p_fc_bias_strides = load ptr, ptr %74, align 8, !dbg !48
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_p_fc_bias_strides, !65, !DIExpression(), !48)
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_p_fc_bias_strides, !65, !DIExpression(), !48)
  %75 = getelementptr inbounds nuw i8, ptr %p_p_fc_bias, i64 8, !dbg !48
  %76 = load i32, ptr %75, align 8, !dbg !48
  %77 = icmp eq i32 %76, 1, !dbg !48
  br i1 %77, label %assert_end34, label %assert_fail33, !dbg !48, !prof !16

assert_fail33:                                    ; preds = %assert_end32
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.62, ptr nonnull @.str.21, ptr nonnull @.str.13, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !48
  br label %common.ret, !dbg !48

assert_end34:                                     ; preds = %assert_end32
  %p_fc_bias = load ptr, ptr %p_p_fc_bias, align 8, !dbg !48
    #dbg_declare(ptr %p_fc_bias, !66, !DIExpression(), !48)
    #dbg_declare(ptr %p_fc_bias, !66, !DIExpression(), !48)
  call void @llvm.assume(i1 true) [ "align"(ptr %p_fc_bias, i64 64) ], !dbg !48
  %.not99 = icmp eq ptr %18, null, !dbg !48
  br i1 %.not99, label %assert_fail35, label %assert_end36, !dbg !48, !prof !17

assert_fail35:                                    ; preds = %assert_end34
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.14, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !48
  br label %common.ret, !dbg !48

assert_end36:                                     ; preds = %assert_end34
  %78 = getelementptr inbounds nuw i8, ptr %p_output0, i64 16, !dbg !48
  %79 = load i32, ptr %78, align 4, !dbg !48
  %80 = icmp eq i32 %79, 2, !dbg !48
  br i1 %80, label %assert_end38, label %assert_fail37, !dbg !48, !prof !16

assert_fail37:                                    ; preds = %assert_end36
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.63, ptr nonnull @.str.18, ptr nonnull @.str.14, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !48
  br label %common.ret, !dbg !48

assert_end38:                                     ; preds = %assert_end36
  %81 = getelementptr inbounds nuw i8, ptr %p_output0, i64 22, !dbg !48
  %82 = load i16, ptr %81, align 2, !dbg !48
  %83 = icmp eq i16 %82, 1, !dbg !48
  %84 = getelementptr inbounds nuw i8, ptr %p_output0, i64 21, !dbg !48
  %85 = load i8, ptr %84, align 1, !dbg !48
  %86 = icmp eq i8 %85, 32, !dbg !48
  %87 = getelementptr inbounds nuw i8, ptr %p_output0, i64 20, !dbg !48
  %88 = load i8, ptr %87, align 2, !dbg !48
  %89 = icmp eq i8 %88, 2, !dbg !48
  %90 = and i1 %86, %89, !dbg !48
  %91 = and i1 %83, %90, !dbg !48
  br i1 %91, label %assert_end40, label %assert_fail39, !dbg !48, !prof !16

assert_fail39:                                    ; preds = %assert_end38
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.63, ptr nonnull @.str.19, ptr nonnull @.str.14, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !48
  br label %common.ret, !dbg !48

assert_end40:                                     ; preds = %assert_end38
  %92 = getelementptr inbounds nuw i8, ptr %p_output0, i64 24, !dbg !48
  %fused_matmul_add1_gelu.p_output0_shape = load ptr, ptr %92, align 8, !dbg !48
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_output0_shape, !67, !DIExpression(), !48)
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_output0_shape, !67, !DIExpression(), !48)
  %93 = getelementptr inbounds nuw i8, ptr %p_output0, i64 32, !dbg !48
  %fused_matmul_add1_gelu.p_output0_strides = load ptr, ptr %93, align 8, !dbg !48
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_output0_strides, !68, !DIExpression(), !48)
    #dbg_declare(ptr %fused_matmul_add1_gelu.p_output0_strides, !68, !DIExpression(), !48)
  %94 = getelementptr inbounds nuw i8, ptr %p_output0, i64 8, !dbg !48
  %95 = load i32, ptr %94, align 8, !dbg !48
  %96 = icmp eq i32 %95, 1, !dbg !48
  br i1 %96, label %assert_end42, label %assert_fail41, !dbg !48, !prof !16

assert_fail41:                                    ; preds = %assert_end40
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.63, ptr nonnull @.str.21, ptr nonnull @.str.14, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !48
  br label %common.ret, !dbg !48

assert_end42:                                     ; preds = %assert_end40
  %T_multiply = load ptr, ptr %p_output0, align 8, !dbg !48
    #dbg_declare(ptr %T_multiply, !69, !DIExpression(), !48)
    #dbg_declare(ptr %T_multiply, !69, !DIExpression(), !48)
  call void @llvm.assume(i1 true) [ "align"(ptr %T_multiply, i64 64) ], !dbg !48
  %.not100 = icmp eq ptr %fused_matmul_add1_gelu.p_lv4_strides, null, !dbg !48
  br i1 %.not100, label %if_end, label %if_then, !dbg !48, !prof !17

if_then:                                          ; preds = %assert_end42
  %97 = getelementptr inbounds nuw i8, ptr %fused_matmul_add1_gelu.p_lv4_strides, i64 8, !dbg !48
  %98 = load i64, ptr %97, align 8, !dbg !48
  %99 = icmp eq i64 %98, 1, !dbg !48
  br i1 %99, label %if_end, label %assert_fail43, !dbg !48, !prof !16

if_end:                                           ; preds = %if_then, %assert_end42
  %.not101 = icmp eq ptr %lv4, null, !dbg !48
  br i1 %.not101, label %assert_fail45, label %assert_end46, !dbg !48, !prof !17

assert_fail43:                                    ; preds = %if_then
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.60, ptr nonnull @.str.26, ptr nonnull @.str.9, ptr nonnull @.str.59, ptr nonnull @.str.27, ptr null), !dbg !48
  br label %common.ret, !dbg !48

assert_fail45:                                    ; preds = %if_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.60, ptr nonnull @.str.28, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.29), !dbg !48
  br label %common.ret, !dbg !48

assert_end46:                                     ; preds = %if_end
  %.not102 = icmp eq ptr %fused_matmul_add1_gelu.p_lv5_strides, null, !dbg !48
  br i1 %.not102, label %if_end48, label %if_then47, !dbg !48, !prof !17

if_then47:                                        ; preds = %assert_end46
  %100 = load i64, ptr %fused_matmul_add1_gelu.p_lv5_strides, align 8, !dbg !48
  %101 = icmp eq i64 %100, 4, !dbg !48
  %102 = getelementptr inbounds nuw i8, ptr %fused_matmul_add1_gelu.p_lv5_strides, i64 8, !dbg !48
  %103 = load i64, ptr %102, align 8, !dbg !48
  %104 = icmp eq i64 %103, 1, !dbg !48
  %105 = and i1 %101, %104, !dbg !48
  br i1 %105, label %if_end48, label %assert_fail49, !dbg !48, !prof !16

if_end48:                                         ; preds = %if_then47, %assert_end46
  %106 = getelementptr inbounds nuw i8, ptr %p_lv5, i64 12, !dbg !48
  %107 = load i32, ptr %106, align 4, !dbg !48
  %108 = icmp eq i32 %dev_id, %107, !dbg !48
  br i1 %108, label %assert_end52, label %assert_fail51, !dbg !48, !prof !16

assert_fail49:                                    ; preds = %if_then47
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.61, ptr nonnull @.str.26, ptr nonnull @.str.12, ptr nonnull @.str.59, ptr nonnull @.str.27, ptr null), !dbg !48
  br label %common.ret, !dbg !48

assert_fail51:                                    ; preds = %if_end48
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.64, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.59, ptr nonnull @.str.32, ptr nonnull @.str.65), !dbg !48
  br label %common.ret, !dbg !48

assert_end52:                                     ; preds = %if_end48
  %.not103 = icmp eq ptr %lv5, null, !dbg !48
  br i1 %.not103, label %assert_fail53, label %assert_end54, !dbg !48, !prof !17

assert_fail53:                                    ; preds = %assert_end52
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.61, ptr nonnull @.str.28, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.29), !dbg !48
  br label %common.ret, !dbg !48

assert_end54:                                     ; preds = %assert_end52
  %.not104 = icmp eq ptr %fused_matmul_add1_gelu.p_p_fc_bias_strides, null, !dbg !48
  br i1 %.not104, label %if_end56, label %if_then55, !dbg !48, !prof !17

if_then55:                                        ; preds = %assert_end54
  %109 = load i64, ptr %fused_matmul_add1_gelu.p_p_fc_bias_strides, align 8, !dbg !48
  %110 = icmp eq i64 %109, 1, !dbg !48
  br i1 %110, label %if_end56, label %assert_fail57, !dbg !48, !prof !16

if_end56:                                         ; preds = %if_then55, %assert_end54
  %111 = getelementptr inbounds nuw i8, ptr %p_p_fc_bias, i64 12, !dbg !48
  %112 = load i32, ptr %111, align 4, !dbg !48
  %113 = icmp eq i32 %dev_id, %112, !dbg !48
  br i1 %113, label %assert_end60, label %assert_fail59, !dbg !48, !prof !16

assert_fail57:                                    ; preds = %if_then55
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.62, ptr nonnull @.str.26, ptr nonnull @.str.13, ptr nonnull @.str.59, ptr nonnull @.str.27, ptr null), !dbg !48
  br label %common.ret, !dbg !48

assert_fail59:                                    ; preds = %if_end56
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.66, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.59, ptr nonnull @.str.32, ptr nonnull @.str.65), !dbg !48
  br label %common.ret, !dbg !48

assert_end60:                                     ; preds = %if_end56
  %.not105 = icmp eq ptr %p_fc_bias, null, !dbg !48
  br i1 %.not105, label %assert_fail61, label %assert_end62, !dbg !48, !prof !17

assert_fail61:                                    ; preds = %assert_end60
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.62, ptr nonnull @.str.28, ptr nonnull @.str.13, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.29), !dbg !48
  br label %common.ret, !dbg !48

assert_end62:                                     ; preds = %assert_end60
  %.not106 = icmp eq ptr %fused_matmul_add1_gelu.p_output0_strides, null, !dbg !48
  br i1 %.not106, label %if_end64, label %if_then63, !dbg !48, !prof !17

if_then63:                                        ; preds = %assert_end62
  %114 = getelementptr inbounds nuw i8, ptr %fused_matmul_add1_gelu.p_output0_strides, i64 8, !dbg !48
  %115 = load i64, ptr %114, align 8, !dbg !48
  %116 = icmp eq i64 %115, 1, !dbg !48
  br i1 %116, label %if_end64, label %assert_fail65, !dbg !48, !prof !16

if_end64:                                         ; preds = %if_then63, %assert_end62
  %117 = getelementptr inbounds nuw i8, ptr %p_output0, i64 12, !dbg !48
  %118 = load i32, ptr %117, align 4, !dbg !48
  %119 = icmp eq i32 %dev_id, %118, !dbg !48
  br i1 %119, label %assert_end68, label %assert_fail67, !dbg !48, !prof !16

assert_fail65:                                    ; preds = %if_then63
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.63, ptr nonnull @.str.26, ptr nonnull @.str.14, ptr nonnull @.str.59, ptr nonnull @.str.27, ptr null), !dbg !48
  br label %common.ret, !dbg !48

assert_fail67:                                    ; preds = %if_end64
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.67, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.59, ptr nonnull @.str.32, ptr nonnull @.str.65), !dbg !48
  br label %common.ret, !dbg !48

assert_end68:                                     ; preds = %if_end64
  %.not107 = icmp eq ptr %T_multiply, null, !dbg !48
  br i1 %.not107, label %assert_fail69, label %assert_end70, !dbg !48, !prof !17

assert_fail69:                                    ; preds = %assert_end68
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.63, ptr nonnull @.str.28, ptr nonnull @.str.14, ptr nonnull @.str.4, ptr nonnull @.str.59, ptr nonnull @.str.29), !dbg !48
  br label %common.ret, !dbg !48

assert_end70:                                     ; preds = %assert_end68
  %120 = load i64, ptr %fused_matmul_add1_gelu.p_lv4_shape, align 8, !dbg !48
  %121 = icmp eq i64 %120, 1, !dbg !48
  br i1 %121, label %assert_end72, label %assert_fail71, !dbg !48, !prof !16

assert_fail71:                                    ; preds = %assert_end70
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.68, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !48
  br label %common.ret, !dbg !48

assert_end72:                                     ; preds = %assert_end70
  %122 = getelementptr inbounds nuw i8, ptr %fused_matmul_add1_gelu.p_lv4_shape, i64 8, !dbg !48
  %123 = load i64, ptr %122, align 8, !dbg !48
  %124 = icmp eq i64 %123, 8, !dbg !48
  br i1 %124, label %assert_end74, label %assert_fail73, !dbg !48, !prof !16

assert_fail73:                                    ; preds = %assert_end72
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.69, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !48
  br label %common.ret, !dbg !48

assert_end74:                                     ; preds = %assert_end72
  %125 = getelementptr inbounds nuw i8, ptr %p_lv4, i64 40, !dbg !48
  %126 = load i64, ptr %125, align 8, !dbg !48
  %127 = icmp eq i64 %126, 0, !dbg !48
  br i1 %127, label %assert_end76, label %assert_fail75, !dbg !48, !prof !16

assert_fail75:                                    ; preds = %assert_end74
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.70, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !48
  br label %common.ret, !dbg !48

assert_end76:                                     ; preds = %assert_end74
  %128 = load i64, ptr %fused_matmul_add1_gelu.p_lv5_shape, align 8, !dbg !48
  %129 = icmp eq i64 %128, 8, !dbg !48
  br i1 %129, label %assert_end78, label %assert_fail77, !dbg !48, !prof !16

assert_fail77:                                    ; preds = %assert_end76
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.71, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !48
  br label %common.ret, !dbg !48

assert_end78:                                     ; preds = %assert_end76
  %130 = getelementptr inbounds nuw i8, ptr %fused_matmul_add1_gelu.p_lv5_shape, i64 8, !dbg !48
  %131 = load i64, ptr %130, align 8, !dbg !48
  %132 = icmp eq i64 %131, 4, !dbg !48
  br i1 %132, label %assert_end80, label %assert_fail79, !dbg !48, !prof !16

assert_fail79:                                    ; preds = %assert_end78
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.72, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !48
  br label %common.ret, !dbg !48

assert_end80:                                     ; preds = %assert_end78
  %133 = getelementptr inbounds nuw i8, ptr %p_lv5, i64 40, !dbg !48
  %134 = load i64, ptr %133, align 8, !dbg !48
  %135 = icmp eq i64 %134, 0, !dbg !48
  br i1 %135, label %assert_end82, label %assert_fail81, !dbg !48, !prof !16

assert_fail81:                                    ; preds = %assert_end80
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.73, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !48
  br label %common.ret, !dbg !48

assert_end82:                                     ; preds = %assert_end80
  %136 = load i64, ptr %fused_matmul_add1_gelu.p_p_fc_bias_shape, align 8, !dbg !48
  %137 = icmp eq i64 %136, 4, !dbg !48
  br i1 %137, label %assert_end84, label %assert_fail83, !dbg !48, !prof !16

assert_fail83:                                    ; preds = %assert_end82
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.74, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !48
  br label %common.ret, !dbg !48

assert_end84:                                     ; preds = %assert_end82
  %138 = getelementptr inbounds nuw i8, ptr %p_p_fc_bias, i64 40, !dbg !48
  %139 = load i64, ptr %138, align 8, !dbg !48
  %140 = icmp eq i64 %139, 0, !dbg !48
  br i1 %140, label %assert_end86, label %assert_fail85, !dbg !48, !prof !16

assert_fail85:                                    ; preds = %assert_end84
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.75, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !48
  br label %common.ret, !dbg !48

assert_end86:                                     ; preds = %assert_end84
  %141 = load i64, ptr %fused_matmul_add1_gelu.p_output0_shape, align 8, !dbg !48
  %142 = icmp eq i64 %141, 1, !dbg !48
  br i1 %142, label %assert_end88, label %assert_fail87, !dbg !48, !prof !16

assert_fail87:                                    ; preds = %assert_end86
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.76, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !48
  br label %common.ret, !dbg !48

assert_end88:                                     ; preds = %assert_end86
  %143 = getelementptr inbounds nuw i8, ptr %fused_matmul_add1_gelu.p_output0_shape, i64 8, !dbg !48
  %144 = load i64, ptr %143, align 8, !dbg !48
  %145 = icmp eq i64 %144, 4, !dbg !48
  br i1 %145, label %assert_end90, label %assert_fail89, !dbg !48, !prof !16

assert_fail89:                                    ; preds = %assert_end88
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.77, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !48
  br label %common.ret, !dbg !48

assert_end90:                                     ; preds = %assert_end88
  %146 = getelementptr inbounds nuw i8, ptr %p_output0, i64 40, !dbg !48
  %147 = load i64, ptr %146, align 8, !dbg !48
  %148 = icmp eq i64 %147, 0, !dbg !48
  br i1 %148, label %assert_end92, label %assert_fail91, !dbg !48, !prof !16

assert_fail91:                                    ; preds = %assert_end90
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.78, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.59, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !48
  br label %common.ret, !dbg !48

assert_end92:                                     ; preds = %assert_end90
  tail call fastcc void @fused_matmul_add1_gelu_compute_(ptr nonnull %lv4, ptr nonnull %lv5, ptr nonnull %p_fc_bias, ptr nonnull %T_multiply), !dbg !48
  br label %common.ret, !dbg !48
}

define dllexport range(i32 -1, 1) i32 @__tvm_ffi_mean(ptr noalias readnone captures(none) %self_handle, ptr noalias readonly captures(address_is_null) %args, i32 %num_args, ptr noalias readnone captures(none) %result) local_unnamed_addr #0 !dbg !70 {
entry:
    #dbg_value(ptr %self_handle, !72, !DIExpression(), !76)
    #dbg_value(ptr %args, !73, !DIExpression(), !76)
    #dbg_value(i32 %num_args, !74, !DIExpression(), !76)
    #dbg_value(ptr %result, !75, !DIExpression(), !76)
  %0 = icmp eq i32 %num_args, 2, !dbg !76
  br i1 %0, label %assert_end, label %assert_fail, !dbg !76, !prof !16

common.ret:                                       ; preds = %assert_end50, %assert_fail49, %assert_fail47, %assert_fail45, %assert_fail43, %assert_fail41, %assert_fail39, %assert_fail37, %assert_fail35, %assert_fail33, %assert_fail31, %assert_fail29, %assert_fail25, %assert_fail23, %assert_fail21, %assert_fail19, %assert_fail17, %assert_fail15, %assert_fail13, %assert_fail11, %assert_fail9, %assert_fail7, %assert_fail5, %assert_fail3, %assert_fail1, %assert_fail
  %common.ret.op = phi i32 [ -1, %assert_fail ], [ -1, %assert_fail1 ], [ -1, %assert_fail3 ], [ -1, %assert_fail5 ], [ -1, %assert_fail7 ], [ -1, %assert_fail9 ], [ -1, %assert_fail11 ], [ -1, %assert_fail13 ], [ -1, %assert_fail15 ], [ -1, %assert_fail17 ], [ -1, %assert_fail19 ], [ -1, %assert_fail21 ], [ -1, %assert_fail23 ], [ -1, %assert_fail25 ], [ -1, %assert_fail29 ], [ -1, %assert_fail31 ], [ -1, %assert_fail33 ], [ -1, %assert_fail35 ], [ -1, %assert_fail37 ], [ -1, %assert_fail39 ], [ -1, %assert_fail41 ], [ -1, %assert_fail43 ], [ -1, %assert_fail45 ], [ -1, %assert_fail47 ], [ -1, %assert_fail49 ], [ 0, %assert_end50 ]
  ret i32 %common.ret.op, !dbg !76

assert_fail:                                      ; preds = %entry
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.1, ptr nonnull @.str.13, ptr nonnull @.str.3, ptr nonnull @.str.4, ptr nonnull @.str.79, ptr nonnull @.str.6), !dbg !76
  br label %common.ret, !dbg !76

assert_end:                                       ; preds = %entry
  %.not = icmp eq ptr %args, null, !dbg !76
  br i1 %.not, label %assert_fail1, label %assert_end2, !dbg !76, !prof !17

assert_fail1:                                     ; preds = %assert_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 4, ptr nonnull @.str.7, ptr nonnull @.str.4, ptr nonnull @.str.79, ptr nonnull @.str.6, ptr null, ptr null), !dbg !76
  br label %common.ret, !dbg !76

assert_end2:                                      ; preds = %assert_end
  %var_lv3.type_index = load i32, ptr %args, align 4, !dbg !76
    #dbg_value(i32 %var_lv3.type_index, !77, !DIExpression(), !76)
    #dbg_value(i32 %var_lv3.type_index, !77, !DIExpression(), !76)
  %var_lv3.type_index.fr = freeze i32 %var_lv3.type_index, !dbg !76
  %1 = icmp sgt i32 %var_lv3.type_index.fr, 63, !dbg !76
  br i1 %1, label %assert_end4, label %switch.early.test, !dbg !76

switch.early.test:                                ; preds = %assert_end2
  switch i32 %var_lv3.type_index.fr, label %assert_fail3 [
    i32 7, label %assert_end4
    i32 4, label %assert_end4
    i32 0, label %assert_end4
  ], !dbg !76, !prof !19

assert_fail3:                                     ; preds = %switch.early.test
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !76
  br label %common.ret, !dbg !76

assert_end4:                                      ; preds = %switch.early.test, %switch.early.test, %switch.early.test, %assert_end2
  %2 = getelementptr inbounds nuw i8, ptr %args, i64 8, !dbg !76
  %3 = load ptr, ptr %2, align 8, !dbg !76
  %4 = icmp eq i32 %var_lv3.type_index.fr, 70, !dbg !76
  %var_lv3.idx = select i1 %4, i64 24, i64 0, !dbg !76
  %var_lv3 = getelementptr inbounds nuw i8, ptr %3, i64 %var_lv3.idx, !dbg !76
    #dbg_declare(ptr %var_lv3, !78, !DIExpression(), !76)
    #dbg_declare(ptr %var_lv3, !78, !DIExpression(), !76)
  %5 = getelementptr inbounds nuw i8, ptr %args, i64 16, !dbg !76
  %var_T_divide.type_index = load i32, ptr %5, align 8, !dbg !76
    #dbg_value(i32 %var_T_divide.type_index, !79, !DIExpression(), !76)
    #dbg_value(i32 %var_T_divide.type_index, !79, !DIExpression(), !76)
  %var_T_divide.type_index.fr = freeze i32 %var_T_divide.type_index, !dbg !76
  %6 = icmp sgt i32 %var_T_divide.type_index.fr, 63, !dbg !76
  br i1 %6, label %assert_end6, label %switch.early.test51, !dbg !76

switch.early.test51:                              ; preds = %assert_end4
  switch i32 %var_T_divide.type_index.fr, label %assert_fail5 [
    i32 7, label %assert_end6
    i32 4, label %assert_end6
    i32 0, label %assert_end6
  ], !dbg !76, !prof !19

assert_fail5:                                     ; preds = %switch.early.test51
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !76
  br label %common.ret, !dbg !76

assert_end6:                                      ; preds = %switch.early.test51, %switch.early.test51, %switch.early.test51, %assert_end4
  %7 = getelementptr inbounds nuw i8, ptr %args, i64 24, !dbg !76
  %8 = load ptr, ptr %7, align 8, !dbg !76
  %9 = icmp eq i32 %var_T_divide.type_index.fr, 70, !dbg !76
  %var_T_divide.idx = select i1 %9, i64 24, i64 0, !dbg !76
  %var_T_divide = getelementptr inbounds nuw i8, ptr %8, i64 %var_T_divide.idx, !dbg !76
    #dbg_declare(ptr %var_T_divide, !80, !DIExpression(), !76)
    #dbg_declare(ptr %var_T_divide, !80, !DIExpression(), !76)
  %.not52 = icmp eq ptr %3, null, !dbg !76
  br i1 %.not52, label %assert_fail7, label %assert_end8, !dbg !76, !prof !17

assert_fail7:                                     ; preds = %assert_end6
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !76
  br label %common.ret, !dbg !76

assert_end8:                                      ; preds = %assert_end6
  %10 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 16, !dbg !76
  %11 = load i32, ptr %10, align 4, !dbg !76
  %12 = icmp eq i32 %11, 4, !dbg !76
  br i1 %12, label %assert_end10, label %assert_fail9, !dbg !76, !prof !16

assert_fail9:                                     ; preds = %assert_end8
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.80, ptr nonnull @.str.18, ptr nonnull @.str.9, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !76
  br label %common.ret, !dbg !76

assert_end10:                                     ; preds = %assert_end8
  %13 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 22, !dbg !76
  %14 = load i16, ptr %13, align 2, !dbg !76
  %15 = icmp eq i16 %14, 1, !dbg !76
  %16 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 21, !dbg !76
  %17 = load i8, ptr %16, align 1, !dbg !76
  %18 = icmp eq i8 %17, 32, !dbg !76
  %19 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 20, !dbg !76
  %20 = load i8, ptr %19, align 2, !dbg !76
  %21 = icmp eq i8 %20, 2, !dbg !76
  %22 = and i1 %18, %21, !dbg !76
  %23 = and i1 %15, %22, !dbg !76
  br i1 %23, label %assert_end12, label %assert_fail11, !dbg !76, !prof !16

assert_fail11:                                    ; preds = %assert_end10
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.80, ptr nonnull @.str.19, ptr nonnull @.str.9, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !76
  br label %common.ret, !dbg !76

assert_end12:                                     ; preds = %assert_end10
  %24 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 24, !dbg !76
  %mean.var_lv3_shape = load ptr, ptr %24, align 8, !dbg !76
    #dbg_declare(ptr %mean.var_lv3_shape, !81, !DIExpression(), !76)
    #dbg_declare(ptr %mean.var_lv3_shape, !81, !DIExpression(), !76)
  %25 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 32, !dbg !76
  %mean.var_lv3_strides = load ptr, ptr %25, align 8, !dbg !76
    #dbg_declare(ptr %mean.var_lv3_strides, !82, !DIExpression(), !76)
    #dbg_declare(ptr %mean.var_lv3_strides, !82, !DIExpression(), !76)
  %26 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 8, !dbg !76
  %27 = load i32, ptr %26, align 8, !dbg !76
  %28 = icmp eq i32 %27, 1, !dbg !76
  br i1 %28, label %assert_end14, label %assert_fail13, !dbg !76, !prof !16

assert_fail13:                                    ; preds = %assert_end12
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.80, ptr nonnull @.str.21, ptr nonnull @.str.9, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !76
  br label %common.ret, !dbg !76

assert_end14:                                     ; preds = %assert_end12
  %29 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 12, !dbg !76
  %dev_id = load i32, ptr %29, align 4, !dbg !76
    #dbg_value(i32 %dev_id, !83, !DIExpression(), !76)
    #dbg_value(i32 %dev_id, !83, !DIExpression(), !76)
  %lv3 = load ptr, ptr %var_lv3, align 8, !dbg !76
    #dbg_declare(ptr %lv3, !84, !DIExpression(), !76)
    #dbg_declare(ptr %lv3, !84, !DIExpression(), !76)
  call void @llvm.assume(i1 true) [ "align"(ptr %lv3, i64 64) ], !dbg !76
  %.not53 = icmp eq ptr %8, null, !dbg !76
  br i1 %.not53, label %assert_fail15, label %assert_end16, !dbg !76, !prof !17

assert_fail15:                                    ; preds = %assert_end14
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !76
  br label %common.ret, !dbg !76

assert_end16:                                     ; preds = %assert_end14
  %30 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 16, !dbg !76
  %31 = load i32, ptr %30, align 4, !dbg !76
  %32 = icmp eq i32 %31, 2, !dbg !76
  br i1 %32, label %assert_end18, label %assert_fail17, !dbg !76, !prof !16

assert_fail17:                                    ; preds = %assert_end16
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.81, ptr nonnull @.str.18, ptr nonnull @.str.12, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !76
  br label %common.ret, !dbg !76

assert_end18:                                     ; preds = %assert_end16
  %33 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 22, !dbg !76
  %34 = load i16, ptr %33, align 2, !dbg !76
  %35 = icmp eq i16 %34, 1, !dbg !76
  %36 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 21, !dbg !76
  %37 = load i8, ptr %36, align 1, !dbg !76
  %38 = icmp eq i8 %37, 32, !dbg !76
  %39 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 20, !dbg !76
  %40 = load i8, ptr %39, align 2, !dbg !76
  %41 = icmp eq i8 %40, 2, !dbg !76
  %42 = and i1 %38, %41, !dbg !76
  %43 = and i1 %35, %42, !dbg !76
  br i1 %43, label %assert_end20, label %assert_fail19, !dbg !76, !prof !16

assert_fail19:                                    ; preds = %assert_end18
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.81, ptr nonnull @.str.19, ptr nonnull @.str.12, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !76
  br label %common.ret, !dbg !76

assert_end20:                                     ; preds = %assert_end18
  %44 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 24, !dbg !76
  %mean.var_T_divide_shape = load ptr, ptr %44, align 8, !dbg !76
    #dbg_declare(ptr %mean.var_T_divide_shape, !85, !DIExpression(), !76)
    #dbg_declare(ptr %mean.var_T_divide_shape, !85, !DIExpression(), !76)
  %45 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 32, !dbg !76
  %mean.var_T_divide_strides = load ptr, ptr %45, align 8, !dbg !76
    #dbg_declare(ptr %mean.var_T_divide_strides, !86, !DIExpression(), !76)
    #dbg_declare(ptr %mean.var_T_divide_strides, !86, !DIExpression(), !76)
  %46 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 8, !dbg !76
  %47 = load i32, ptr %46, align 8, !dbg !76
  %48 = icmp eq i32 %47, 1, !dbg !76
  br i1 %48, label %assert_end22, label %assert_fail21, !dbg !76, !prof !16

assert_fail21:                                    ; preds = %assert_end20
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.81, ptr nonnull @.str.21, ptr nonnull @.str.12, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !76
  br label %common.ret, !dbg !76

assert_end22:                                     ; preds = %assert_end20
  %T_divide = load ptr, ptr %var_T_divide, align 8, !dbg !76
    #dbg_declare(ptr %T_divide, !87, !DIExpression(), !76)
    #dbg_declare(ptr %T_divide, !87, !DIExpression(), !76)
  call void @llvm.assume(i1 true) [ "align"(ptr %T_divide, i64 64) ], !dbg !76
  %.not54 = icmp eq ptr %mean.var_lv3_strides, null, !dbg !76
  br i1 %.not54, label %if_end, label %if_then, !dbg !76, !prof !17

if_then:                                          ; preds = %assert_end22
  %49 = getelementptr inbounds nuw i8, ptr %mean.var_lv3_strides, i64 8, !dbg !76
  %50 = load i64, ptr %49, align 8, !dbg !76
  %51 = icmp eq i64 %50, 256, !dbg !76
  %52 = getelementptr inbounds nuw i8, ptr %mean.var_lv3_strides, i64 16, !dbg !76
  %53 = load i64, ptr %52, align 8, !dbg !76
  %54 = icmp eq i64 %53, 16, !dbg !76
  %55 = getelementptr inbounds nuw i8, ptr %mean.var_lv3_strides, i64 24, !dbg !76
  %56 = load i64, ptr %55, align 8, !dbg !76
  %57 = icmp eq i64 %56, 1, !dbg !76
  %58 = and i1 %54, %57, !dbg !76
  %59 = and i1 %51, %58, !dbg !76
  br i1 %59, label %if_end, label %assert_fail23, !dbg !76, !prof !16

if_end:                                           ; preds = %if_then, %assert_end22
  %.not55 = icmp eq ptr %lv3, null, !dbg !76
  br i1 %.not55, label %assert_fail25, label %assert_end26, !dbg !76, !prof !17

assert_fail23:                                    ; preds = %if_then
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.80, ptr nonnull @.str.26, ptr nonnull @.str.9, ptr nonnull @.str.79, ptr nonnull @.str.27, ptr null), !dbg !76
  br label %common.ret, !dbg !76

assert_fail25:                                    ; preds = %if_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.80, ptr nonnull @.str.28, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.79, ptr nonnull @.str.29), !dbg !76
  br label %common.ret, !dbg !76

assert_end26:                                     ; preds = %if_end
  %.not56 = icmp eq ptr %mean.var_T_divide_strides, null, !dbg !76
  br i1 %.not56, label %if_end28, label %if_then27, !dbg !76, !prof !17

if_then27:                                        ; preds = %assert_end26
  %60 = getelementptr inbounds nuw i8, ptr %mean.var_T_divide_strides, i64 8, !dbg !76
  %61 = load i64, ptr %60, align 8, !dbg !76
  %62 = icmp eq i64 %61, 1, !dbg !76
  br i1 %62, label %if_end28, label %assert_fail29, !dbg !76, !prof !16

if_end28:                                         ; preds = %if_then27, %assert_end26
  %63 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 12, !dbg !76
  %64 = load i32, ptr %63, align 4, !dbg !76
  %65 = icmp eq i32 %dev_id, %64, !dbg !76
  br i1 %65, label %assert_end32, label %assert_fail31, !dbg !76, !prof !16

assert_fail29:                                    ; preds = %if_then27
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.81, ptr nonnull @.str.26, ptr nonnull @.str.12, ptr nonnull @.str.79, ptr nonnull @.str.27, ptr null), !dbg !76
  br label %common.ret, !dbg !76

assert_fail31:                                    ; preds = %if_end28
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.82, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.79, ptr nonnull @.str.32, ptr nonnull @.str.83), !dbg !76
  br label %common.ret, !dbg !76

assert_end32:                                     ; preds = %if_end28
  %.not57 = icmp eq ptr %T_divide, null, !dbg !76
  br i1 %.not57, label %assert_fail33, label %assert_end34, !dbg !76, !prof !17

assert_fail33:                                    ; preds = %assert_end32
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.81, ptr nonnull @.str.28, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.79, ptr nonnull @.str.29), !dbg !76
  br label %common.ret, !dbg !76

assert_end34:                                     ; preds = %assert_end32
  %66 = load i64, ptr %mean.var_lv3_shape, align 8, !dbg !76
  %67 = icmp eq i64 %66, 1, !dbg !76
  br i1 %67, label %assert_end36, label %assert_fail35, !dbg !76, !prof !16

assert_fail35:                                    ; preds = %assert_end34
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.84, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !76
  br label %common.ret, !dbg !76

assert_end36:                                     ; preds = %assert_end34
  %68 = getelementptr inbounds nuw i8, ptr %mean.var_lv3_shape, i64 8, !dbg !76
  %69 = load i64, ptr %68, align 8, !dbg !76
  %70 = icmp eq i64 %69, 8, !dbg !76
  br i1 %70, label %assert_end38, label %assert_fail37, !dbg !76, !prof !16

assert_fail37:                                    ; preds = %assert_end36
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.85, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !76
  br label %common.ret, !dbg !76

assert_end38:                                     ; preds = %assert_end36
  %71 = getelementptr inbounds nuw i8, ptr %mean.var_lv3_shape, i64 16, !dbg !76
  %72 = load i64, ptr %71, align 8, !dbg !76
  %73 = icmp eq i64 %72, 16, !dbg !76
  br i1 %73, label %assert_end40, label %assert_fail39, !dbg !76, !prof !16

assert_fail39:                                    ; preds = %assert_end38
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.86, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !76
  br label %common.ret, !dbg !76

assert_end40:                                     ; preds = %assert_end38
  %74 = getelementptr inbounds nuw i8, ptr %mean.var_lv3_shape, i64 24, !dbg !76
  %75 = load i64, ptr %74, align 8, !dbg !76
  %76 = icmp eq i64 %75, 16, !dbg !76
  br i1 %76, label %assert_end42, label %assert_fail41, !dbg !76, !prof !16

assert_fail41:                                    ; preds = %assert_end40
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.87, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !76
  br label %common.ret, !dbg !76

assert_end42:                                     ; preds = %assert_end40
  %77 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 40, !dbg !76
  %78 = load i64, ptr %77, align 8, !dbg !76
  %79 = icmp eq i64 %78, 0, !dbg !76
  br i1 %79, label %assert_end44, label %assert_fail43, !dbg !76, !prof !16

assert_fail43:                                    ; preds = %assert_end42
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.88, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !76
  br label %common.ret, !dbg !76

assert_end44:                                     ; preds = %assert_end42
  %80 = load i64, ptr %mean.var_T_divide_shape, align 8, !dbg !76
  %81 = icmp eq i64 %80, 1, !dbg !76
  br i1 %81, label %assert_end46, label %assert_fail45, !dbg !76, !prof !16

assert_fail45:                                    ; preds = %assert_end44
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.89, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !76
  br label %common.ret, !dbg !76

assert_end46:                                     ; preds = %assert_end44
  %82 = getelementptr inbounds nuw i8, ptr %mean.var_T_divide_shape, i64 8, !dbg !76
  %83 = load i64, ptr %82, align 8, !dbg !76
  %84 = icmp eq i64 %83, 8, !dbg !76
  br i1 %84, label %assert_end48, label %assert_fail47, !dbg !76, !prof !16

assert_fail47:                                    ; preds = %assert_end46
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.90, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !76
  br label %common.ret, !dbg !76

assert_end48:                                     ; preds = %assert_end46
  %85 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 40, !dbg !76
  %86 = load i64, ptr %85, align 8, !dbg !76
  %87 = icmp eq i64 %86, 0, !dbg !76
  br i1 %87, label %assert_end50, label %assert_fail49, !dbg !76, !prof !16

assert_fail49:                                    ; preds = %assert_end48
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.91, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.79, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !76
  br label %common.ret, !dbg !76

assert_end50:                                     ; preds = %assert_end48
  tail call fastcc void @mean_compute_(ptr nonnull %lv3, ptr nonnull %T_divide), !dbg !76
  br label %common.ret, !dbg !76
}

define dllexport range(i32 -1, 1) i32 @__tvm_ffi_reshape(ptr noalias readnone captures(none) %self_handle, ptr noalias readonly captures(address_is_null) %args, i32 %num_args, ptr noalias readnone captures(none) %result) local_unnamed_addr #0 !dbg !88 {
entry:
    #dbg_value(ptr %self_handle, !90, !DIExpression(), !94)
    #dbg_value(ptr %args, !91, !DIExpression(), !94)
    #dbg_value(i32 %num_args, !92, !DIExpression(), !94)
    #dbg_value(ptr %result, !93, !DIExpression(), !94)
  %0 = icmp eq i32 %num_args, 2, !dbg !94
  br i1 %0, label %assert_end, label %assert_fail, !dbg !94, !prof !16

common.ret:                                       ; preds = %assert_end48, %assert_fail47, %assert_fail45, %assert_fail43, %assert_fail41, %assert_fail39, %assert_fail37, %assert_fail35, %assert_fail33, %assert_fail31, %assert_fail29, %assert_fail25, %assert_fail23, %assert_fail21, %assert_fail19, %assert_fail17, %assert_fail15, %assert_fail13, %assert_fail11, %assert_fail9, %assert_fail7, %assert_fail5, %assert_fail3, %assert_fail1, %assert_fail
  %common.ret.op = phi i32 [ -1, %assert_fail ], [ -1, %assert_fail1 ], [ -1, %assert_fail3 ], [ -1, %assert_fail5 ], [ -1, %assert_fail7 ], [ -1, %assert_fail9 ], [ -1, %assert_fail11 ], [ -1, %assert_fail13 ], [ -1, %assert_fail15 ], [ -1, %assert_fail17 ], [ -1, %assert_fail19 ], [ -1, %assert_fail21 ], [ -1, %assert_fail23 ], [ -1, %assert_fail25 ], [ -1, %assert_fail29 ], [ -1, %assert_fail31 ], [ -1, %assert_fail33 ], [ -1, %assert_fail35 ], [ -1, %assert_fail37 ], [ -1, %assert_fail39 ], [ -1, %assert_fail41 ], [ -1, %assert_fail43 ], [ -1, %assert_fail45 ], [ -1, %assert_fail47 ], [ 0, %assert_end48 ]
  ret i32 %common.ret.op, !dbg !94

assert_fail:                                      ; preds = %entry
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.1, ptr nonnull @.str.13, ptr nonnull @.str.3, ptr nonnull @.str.4, ptr nonnull @.str.92, ptr nonnull @.str.6), !dbg !94
  br label %common.ret, !dbg !94

assert_end:                                       ; preds = %entry
  %.not = icmp eq ptr %args, null, !dbg !94
  br i1 %.not, label %assert_fail1, label %assert_end2, !dbg !94, !prof !17

assert_fail1:                                     ; preds = %assert_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 4, ptr nonnull @.str.7, ptr nonnull @.str.4, ptr nonnull @.str.92, ptr nonnull @.str.6, ptr null, ptr null), !dbg !94
  br label %common.ret, !dbg !94

assert_end2:                                      ; preds = %assert_end
  %var_p_conv_bias.type_index = load i32, ptr %args, align 4, !dbg !94
    #dbg_value(i32 %var_p_conv_bias.type_index, !95, !DIExpression(), !94)
    #dbg_value(i32 %var_p_conv_bias.type_index, !95, !DIExpression(), !94)
  %var_p_conv_bias.type_index.fr = freeze i32 %var_p_conv_bias.type_index, !dbg !94
  %1 = icmp sgt i32 %var_p_conv_bias.type_index.fr, 63, !dbg !94
  br i1 %1, label %assert_end4, label %switch.early.test, !dbg !94

switch.early.test:                                ; preds = %assert_end2
  switch i32 %var_p_conv_bias.type_index.fr, label %assert_fail3 [
    i32 7, label %assert_end4
    i32 4, label %assert_end4
    i32 0, label %assert_end4
  ], !dbg !94, !prof !19

assert_fail3:                                     ; preds = %switch.early.test
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !94
  br label %common.ret, !dbg !94

assert_end4:                                      ; preds = %switch.early.test, %switch.early.test, %switch.early.test, %assert_end2
  %2 = getelementptr inbounds nuw i8, ptr %args, i64 8, !dbg !94
  %3 = load ptr, ptr %2, align 8, !dbg !94
  %4 = icmp eq i32 %var_p_conv_bias.type_index.fr, 70, !dbg !94
  %var_p_conv_bias.idx = select i1 %4, i64 24, i64 0, !dbg !94
  %var_p_conv_bias = getelementptr inbounds nuw i8, ptr %3, i64 %var_p_conv_bias.idx, !dbg !94
    #dbg_declare(ptr %var_p_conv_bias, !96, !DIExpression(), !94)
    #dbg_declare(ptr %var_p_conv_bias, !96, !DIExpression(), !94)
  %5 = getelementptr inbounds nuw i8, ptr %args, i64 16, !dbg !94
  %var_T_reshape.type_index = load i32, ptr %5, align 8, !dbg !94
    #dbg_value(i32 %var_T_reshape.type_index, !97, !DIExpression(), !94)
    #dbg_value(i32 %var_T_reshape.type_index, !97, !DIExpression(), !94)
  %var_T_reshape.type_index.fr = freeze i32 %var_T_reshape.type_index, !dbg !94
  %6 = icmp sgt i32 %var_T_reshape.type_index.fr, 63, !dbg !94
  br i1 %6, label %assert_end6, label %switch.early.test49, !dbg !94

switch.early.test49:                              ; preds = %assert_end4
  switch i32 %var_T_reshape.type_index.fr, label %assert_fail5 [
    i32 7, label %assert_end6
    i32 4, label %assert_end6
    i32 0, label %assert_end6
  ], !dbg !94, !prof !19

assert_fail5:                                     ; preds = %switch.early.test49
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !94
  br label %common.ret, !dbg !94

assert_end6:                                      ; preds = %switch.early.test49, %switch.early.test49, %switch.early.test49, %assert_end4
  %7 = getelementptr inbounds nuw i8, ptr %args, i64 24, !dbg !94
  %8 = load ptr, ptr %7, align 8, !dbg !94
  %9 = icmp eq i32 %var_T_reshape.type_index.fr, 70, !dbg !94
  %var_T_reshape.idx = select i1 %9, i64 24, i64 0, !dbg !94
  %var_T_reshape = getelementptr inbounds nuw i8, ptr %8, i64 %var_T_reshape.idx, !dbg !94
    #dbg_declare(ptr %var_T_reshape, !98, !DIExpression(), !94)
    #dbg_declare(ptr %var_T_reshape, !98, !DIExpression(), !94)
  %.not50 = icmp eq ptr %3, null, !dbg !94
  br i1 %.not50, label %assert_fail7, label %assert_end8, !dbg !94, !prof !17

assert_fail7:                                     ; preds = %assert_end6
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !94
  br label %common.ret, !dbg !94

assert_end8:                                      ; preds = %assert_end6
  %10 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 16, !dbg !94
  %11 = load i32, ptr %10, align 4, !dbg !94
  %12 = icmp eq i32 %11, 1, !dbg !94
  br i1 %12, label %assert_end10, label %assert_fail9, !dbg !94, !prof !16

assert_fail9:                                     ; preds = %assert_end8
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.93, ptr nonnull @.str.18, ptr nonnull @.str.9, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !94
  br label %common.ret, !dbg !94

assert_end10:                                     ; preds = %assert_end8
  %13 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 22, !dbg !94
  %14 = load i16, ptr %13, align 2, !dbg !94
  %15 = icmp eq i16 %14, 1, !dbg !94
  %16 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 21, !dbg !94
  %17 = load i8, ptr %16, align 1, !dbg !94
  %18 = icmp eq i8 %17, 32, !dbg !94
  %19 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 20, !dbg !94
  %20 = load i8, ptr %19, align 2, !dbg !94
  %21 = icmp eq i8 %20, 2, !dbg !94
  %22 = and i1 %18, %21, !dbg !94
  %23 = and i1 %15, %22, !dbg !94
  br i1 %23, label %assert_end12, label %assert_fail11, !dbg !94, !prof !16

assert_fail11:                                    ; preds = %assert_end10
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.93, ptr nonnull @.str.19, ptr nonnull @.str.9, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !94
  br label %common.ret, !dbg !94

assert_end12:                                     ; preds = %assert_end10
  %24 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 24, !dbg !94
  %reshape.var_p_conv_bias_shape = load ptr, ptr %24, align 8, !dbg !94
    #dbg_declare(ptr %reshape.var_p_conv_bias_shape, !99, !DIExpression(), !94)
    #dbg_declare(ptr %reshape.var_p_conv_bias_shape, !99, !DIExpression(), !94)
  %25 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 32, !dbg !94
  %reshape.var_p_conv_bias_strides = load ptr, ptr %25, align 8, !dbg !94
    #dbg_declare(ptr %reshape.var_p_conv_bias_strides, !100, !DIExpression(), !94)
    #dbg_declare(ptr %reshape.var_p_conv_bias_strides, !100, !DIExpression(), !94)
  %26 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 8, !dbg !94
  %27 = load i32, ptr %26, align 8, !dbg !94
  %28 = icmp eq i32 %27, 1, !dbg !94
  br i1 %28, label %assert_end14, label %assert_fail13, !dbg !94, !prof !16

assert_fail13:                                    ; preds = %assert_end12
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.93, ptr nonnull @.str.21, ptr nonnull @.str.9, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !94
  br label %common.ret, !dbg !94

assert_end14:                                     ; preds = %assert_end12
  %29 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 12, !dbg !94
  %dev_id = load i32, ptr %29, align 4, !dbg !94
    #dbg_value(i32 %dev_id, !101, !DIExpression(), !94)
    #dbg_value(i32 %dev_id, !101, !DIExpression(), !94)
  %p_conv_bias = load ptr, ptr %var_p_conv_bias, align 8, !dbg !94
    #dbg_declare(ptr %p_conv_bias, !102, !DIExpression(), !94)
    #dbg_declare(ptr %p_conv_bias, !102, !DIExpression(), !94)
  call void @llvm.assume(i1 true) [ "align"(ptr %p_conv_bias, i64 64) ], !dbg !94
  %.not51 = icmp eq ptr %8, null, !dbg !94
  br i1 %.not51, label %assert_fail15, label %assert_end16, !dbg !94, !prof !17

assert_fail15:                                    ; preds = %assert_end14
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !94
  br label %common.ret, !dbg !94

assert_end16:                                     ; preds = %assert_end14
  %30 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 16, !dbg !94
  %31 = load i32, ptr %30, align 4, !dbg !94
  %32 = icmp eq i32 %31, 4, !dbg !94
  br i1 %32, label %assert_end18, label %assert_fail17, !dbg !94, !prof !16

assert_fail17:                                    ; preds = %assert_end16
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.94, ptr nonnull @.str.18, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !94
  br label %common.ret, !dbg !94

assert_end18:                                     ; preds = %assert_end16
  %33 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 22, !dbg !94
  %34 = load i16, ptr %33, align 2, !dbg !94
  %35 = icmp eq i16 %34, 1, !dbg !94
  %36 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 21, !dbg !94
  %37 = load i8, ptr %36, align 1, !dbg !94
  %38 = icmp eq i8 %37, 32, !dbg !94
  %39 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 20, !dbg !94
  %40 = load i8, ptr %39, align 2, !dbg !94
  %41 = icmp eq i8 %40, 2, !dbg !94
  %42 = and i1 %38, %41, !dbg !94
  %43 = and i1 %35, %42, !dbg !94
  br i1 %43, label %assert_end20, label %assert_fail19, !dbg !94, !prof !16

assert_fail19:                                    ; preds = %assert_end18
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.94, ptr nonnull @.str.19, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !94
  br label %common.ret, !dbg !94

assert_end20:                                     ; preds = %assert_end18
  %44 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 24, !dbg !94
  %reshape.var_T_reshape_shape = load ptr, ptr %44, align 8, !dbg !94
    #dbg_declare(ptr %reshape.var_T_reshape_shape, !103, !DIExpression(), !94)
    #dbg_declare(ptr %reshape.var_T_reshape_shape, !103, !DIExpression(), !94)
  %45 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 32, !dbg !94
  %reshape.var_T_reshape_strides = load ptr, ptr %45, align 8, !dbg !94
    #dbg_declare(ptr %reshape.var_T_reshape_strides, !104, !DIExpression(), !94)
    #dbg_declare(ptr %reshape.var_T_reshape_strides, !104, !DIExpression(), !94)
  %46 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 8, !dbg !94
  %47 = load i32, ptr %46, align 8, !dbg !94
  %48 = icmp eq i32 %47, 1, !dbg !94
  br i1 %48, label %assert_end22, label %assert_fail21, !dbg !94, !prof !16

assert_fail21:                                    ; preds = %assert_end20
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.94, ptr nonnull @.str.21, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !94
  br label %common.ret, !dbg !94

assert_end22:                                     ; preds = %assert_end20
  %T_reshape = load ptr, ptr %var_T_reshape, align 8, !dbg !94
    #dbg_declare(ptr %T_reshape, !105, !DIExpression(), !94)
    #dbg_declare(ptr %T_reshape, !105, !DIExpression(), !94)
  call void @llvm.assume(i1 true) [ "align"(ptr %T_reshape, i64 64) ], !dbg !94
  %.not52 = icmp eq ptr %reshape.var_p_conv_bias_strides, null, !dbg !94
  br i1 %.not52, label %if_end, label %if_then, !dbg !94, !prof !17

if_then:                                          ; preds = %assert_end22
  %49 = load i64, ptr %reshape.var_p_conv_bias_strides, align 8, !dbg !94
  %50 = icmp eq i64 %49, 1, !dbg !94
  br i1 %50, label %if_end, label %assert_fail23, !dbg !94, !prof !16

if_end:                                           ; preds = %if_then, %assert_end22
  %.not53 = icmp eq ptr %p_conv_bias, null, !dbg !94
  br i1 %.not53, label %assert_fail25, label %assert_end26, !dbg !94, !prof !17

assert_fail23:                                    ; preds = %if_then
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.93, ptr nonnull @.str.26, ptr nonnull @.str.9, ptr nonnull @.str.92, ptr nonnull @.str.27, ptr null), !dbg !94
  br label %common.ret, !dbg !94

assert_fail25:                                    ; preds = %if_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.93, ptr nonnull @.str.28, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.92, ptr nonnull @.str.29), !dbg !94
  br label %common.ret, !dbg !94

assert_end26:                                     ; preds = %if_end
  %.not54 = icmp eq ptr %reshape.var_T_reshape_strides, null, !dbg !94
  br i1 %.not54, label %if_end28, label %if_then27, !dbg !94, !prof !17

if_then27:                                        ; preds = %assert_end26
  %51 = getelementptr inbounds nuw i8, ptr %reshape.var_T_reshape_strides, i64 8, !dbg !94
  %52 = load i64, ptr %51, align 8, !dbg !94
  %53 = icmp eq i64 %52, 1, !dbg !94
  br i1 %53, label %if_end28, label %assert_fail29, !dbg !94, !prof !16

if_end28:                                         ; preds = %if_then27, %assert_end26
  %54 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 12, !dbg !94
  %55 = load i32, ptr %54, align 4, !dbg !94
  %56 = icmp eq i32 %dev_id, %55, !dbg !94
  br i1 %56, label %assert_end32, label %assert_fail31, !dbg !94, !prof !16

assert_fail29:                                    ; preds = %if_then27
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.94, ptr nonnull @.str.26, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.27, ptr null), !dbg !94
  br label %common.ret, !dbg !94

assert_fail31:                                    ; preds = %if_end28
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.95, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.32, ptr nonnull @.str.96), !dbg !94
  br label %common.ret, !dbg !94

assert_end32:                                     ; preds = %if_end28
  %.not55 = icmp eq ptr %T_reshape, null, !dbg !94
  br i1 %.not55, label %assert_fail33, label %assert_end34, !dbg !94, !prof !17

assert_fail33:                                    ; preds = %assert_end32
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.94, ptr nonnull @.str.28, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.92, ptr nonnull @.str.29), !dbg !94
  br label %common.ret, !dbg !94

assert_end34:                                     ; preds = %assert_end32
  %57 = load i64, ptr %reshape.var_p_conv_bias_shape, align 8, !dbg !94
  %58 = icmp eq i64 %57, 8, !dbg !94
  br i1 %58, label %assert_end36, label %assert_fail35, !dbg !94, !prof !16

assert_fail35:                                    ; preds = %assert_end34
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.97, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !94
  br label %common.ret, !dbg !94

assert_end36:                                     ; preds = %assert_end34
  %59 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 40, !dbg !94
  %60 = load i64, ptr %59, align 8, !dbg !94
  %61 = icmp eq i64 %60, 0, !dbg !94
  br i1 %61, label %assert_end38, label %assert_fail37, !dbg !94, !prof !16

assert_fail37:                                    ; preds = %assert_end36
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.98, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !94
  br label %common.ret, !dbg !94

assert_end38:                                     ; preds = %assert_end36
  %62 = load i64, ptr %reshape.var_T_reshape_shape, align 8, !dbg !94
  %63 = icmp eq i64 %62, 1, !dbg !94
  br i1 %63, label %assert_end40, label %assert_fail39, !dbg !94, !prof !16

assert_fail39:                                    ; preds = %assert_end38
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.99, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !94
  br label %common.ret, !dbg !94

assert_end40:                                     ; preds = %assert_end38
  %64 = getelementptr inbounds nuw i8, ptr %reshape.var_T_reshape_shape, i64 8, !dbg !94
  %65 = load i64, ptr %64, align 8, !dbg !94
  %66 = icmp eq i64 %65, 8, !dbg !94
  br i1 %66, label %assert_end42, label %assert_fail41, !dbg !94, !prof !16

assert_fail41:                                    ; preds = %assert_end40
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.100, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !94
  br label %common.ret, !dbg !94

assert_end42:                                     ; preds = %assert_end40
  %67 = getelementptr inbounds nuw i8, ptr %reshape.var_T_reshape_shape, i64 16, !dbg !94
  %68 = load i64, ptr %67, align 8, !dbg !94
  %69 = icmp eq i64 %68, 1, !dbg !94
  br i1 %69, label %assert_end44, label %assert_fail43, !dbg !94, !prof !16

assert_fail43:                                    ; preds = %assert_end42
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.101, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !94
  br label %common.ret, !dbg !94

assert_end44:                                     ; preds = %assert_end42
  %70 = getelementptr inbounds nuw i8, ptr %reshape.var_T_reshape_shape, i64 24, !dbg !94
  %71 = load i64, ptr %70, align 8, !dbg !94
  %72 = icmp eq i64 %71, 1, !dbg !94
  br i1 %72, label %assert_end46, label %assert_fail45, !dbg !94, !prof !16

assert_fail45:                                    ; preds = %assert_end44
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.102, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !94
  br label %common.ret, !dbg !94

assert_end46:                                     ; preds = %assert_end44
  %73 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 40, !dbg !94
  %74 = load i64, ptr %73, align 8, !dbg !94
  %75 = icmp eq i64 %74, 0, !dbg !94
  br i1 %75, label %assert_end48, label %assert_fail47, !dbg !94, !prof !16

assert_fail47:                                    ; preds = %assert_end46
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.103, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.92, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !94
  br label %common.ret, !dbg !94

assert_end48:                                     ; preds = %assert_end46
  tail call fastcc void @reshape_compute_(ptr nonnull %p_conv_bias, ptr nonnull %T_reshape), !dbg !94
  br label %common.ret, !dbg !94
}

define dllexport range(i32 -1, 1) i32 @__tvm_ffi_transpose(ptr noalias readnone captures(none) %self_handle, ptr noalias readonly captures(address_is_null) %args, i32 %num_args, ptr noalias readnone captures(none) %result) local_unnamed_addr #0 !dbg !106 {
entry:
    #dbg_value(ptr %self_handle, !108, !DIExpression(), !112)
    #dbg_value(ptr %args, !109, !DIExpression(), !112)
    #dbg_value(i32 %num_args, !110, !DIExpression(), !112)
    #dbg_value(ptr %result, !111, !DIExpression(), !112)
  %0 = icmp eq i32 %num_args, 2, !dbg !112
  br i1 %0, label %assert_end, label %assert_fail, !dbg !112, !prof !16

common.ret:                                       ; preds = %assert_end46, %assert_fail45, %assert_fail43, %assert_fail41, %assert_fail39, %assert_fail37, %assert_fail35, %assert_fail33, %assert_fail31, %assert_fail29, %assert_fail25, %assert_fail23, %assert_fail21, %assert_fail19, %assert_fail17, %assert_fail15, %assert_fail13, %assert_fail11, %assert_fail9, %assert_fail7, %assert_fail5, %assert_fail3, %assert_fail1, %assert_fail
  %common.ret.op = phi i32 [ -1, %assert_fail ], [ -1, %assert_fail1 ], [ -1, %assert_fail3 ], [ -1, %assert_fail5 ], [ -1, %assert_fail7 ], [ -1, %assert_fail9 ], [ -1, %assert_fail11 ], [ -1, %assert_fail13 ], [ -1, %assert_fail15 ], [ -1, %assert_fail17 ], [ -1, %assert_fail19 ], [ -1, %assert_fail21 ], [ -1, %assert_fail23 ], [ -1, %assert_fail25 ], [ -1, %assert_fail29 ], [ -1, %assert_fail31 ], [ -1, %assert_fail33 ], [ -1, %assert_fail35 ], [ -1, %assert_fail37 ], [ -1, %assert_fail39 ], [ -1, %assert_fail41 ], [ -1, %assert_fail43 ], [ -1, %assert_fail45 ], [ 0, %assert_end46 ]
  ret i32 %common.ret.op, !dbg !112

assert_fail:                                      ; preds = %entry
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.1, ptr nonnull @.str.13, ptr nonnull @.str.3, ptr nonnull @.str.4, ptr nonnull @.str.104, ptr nonnull @.str.6), !dbg !112
  br label %common.ret, !dbg !112

assert_end:                                       ; preds = %entry
  %.not = icmp eq ptr %args, null, !dbg !112
  br i1 %.not, label %assert_fail1, label %assert_end2, !dbg !112, !prof !17

assert_fail1:                                     ; preds = %assert_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 4, ptr nonnull @.str.7, ptr nonnull @.str.4, ptr nonnull @.str.104, ptr nonnull @.str.6, ptr null, ptr null), !dbg !112
  br label %common.ret, !dbg !112

assert_end2:                                      ; preds = %assert_end
  %var_p_fc_weight.type_index = load i32, ptr %args, align 4, !dbg !112
    #dbg_value(i32 %var_p_fc_weight.type_index, !113, !DIExpression(), !112)
    #dbg_value(i32 %var_p_fc_weight.type_index, !113, !DIExpression(), !112)
  %var_p_fc_weight.type_index.fr = freeze i32 %var_p_fc_weight.type_index, !dbg !112
  %1 = icmp sgt i32 %var_p_fc_weight.type_index.fr, 63, !dbg !112
  br i1 %1, label %assert_end4, label %switch.early.test, !dbg !112

switch.early.test:                                ; preds = %assert_end2
  switch i32 %var_p_fc_weight.type_index.fr, label %assert_fail3 [
    i32 7, label %assert_end4
    i32 4, label %assert_end4
    i32 0, label %assert_end4
  ], !dbg !112, !prof !19

assert_fail3:                                     ; preds = %switch.early.test
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !112
  br label %common.ret, !dbg !112

assert_end4:                                      ; preds = %switch.early.test, %switch.early.test, %switch.early.test, %assert_end2
  %2 = getelementptr inbounds nuw i8, ptr %args, i64 8, !dbg !112
  %3 = load ptr, ptr %2, align 8, !dbg !112
  %4 = icmp eq i32 %var_p_fc_weight.type_index.fr, 70, !dbg !112
  %var_p_fc_weight.idx = select i1 %4, i64 24, i64 0, !dbg !112
  %var_p_fc_weight = getelementptr inbounds nuw i8, ptr %3, i64 %var_p_fc_weight.idx, !dbg !112
    #dbg_declare(ptr %var_p_fc_weight, !114, !DIExpression(), !112)
    #dbg_declare(ptr %var_p_fc_weight, !114, !DIExpression(), !112)
  %5 = getelementptr inbounds nuw i8, ptr %args, i64 16, !dbg !112
  %var_T_transpose.type_index = load i32, ptr %5, align 8, !dbg !112
    #dbg_value(i32 %var_T_transpose.type_index, !115, !DIExpression(), !112)
    #dbg_value(i32 %var_T_transpose.type_index, !115, !DIExpression(), !112)
  %var_T_transpose.type_index.fr = freeze i32 %var_T_transpose.type_index, !dbg !112
  %6 = icmp sgt i32 %var_T_transpose.type_index.fr, 63, !dbg !112
  br i1 %6, label %assert_end6, label %switch.early.test47, !dbg !112

switch.early.test47:                              ; preds = %assert_end4
  switch i32 %var_T_transpose.type_index.fr, label %assert_fail5 [
    i32 7, label %assert_end6
    i32 4, label %assert_end6
    i32 0, label %assert_end6
  ], !dbg !112, !prof !19

assert_fail5:                                     ; preds = %switch.early.test47
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !112
  br label %common.ret, !dbg !112

assert_end6:                                      ; preds = %switch.early.test47, %switch.early.test47, %switch.early.test47, %assert_end4
  %7 = getelementptr inbounds nuw i8, ptr %args, i64 24, !dbg !112
  %8 = load ptr, ptr %7, align 8, !dbg !112
  %9 = icmp eq i32 %var_T_transpose.type_index.fr, 70, !dbg !112
  %var_T_transpose.idx = select i1 %9, i64 24, i64 0, !dbg !112
  %var_T_transpose = getelementptr inbounds nuw i8, ptr %8, i64 %var_T_transpose.idx, !dbg !112
    #dbg_declare(ptr %var_T_transpose, !116, !DIExpression(), !112)
    #dbg_declare(ptr %var_T_transpose, !116, !DIExpression(), !112)
  %.not48 = icmp eq ptr %3, null, !dbg !112
  br i1 %.not48, label %assert_fail7, label %assert_end8, !dbg !112, !prof !17

assert_fail7:                                     ; preds = %assert_end6
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !112
  br label %common.ret, !dbg !112

assert_end8:                                      ; preds = %assert_end6
  %10 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 16, !dbg !112
  %11 = load i32, ptr %10, align 4, !dbg !112
  %12 = icmp eq i32 %11, 2, !dbg !112
  br i1 %12, label %assert_end10, label %assert_fail9, !dbg !112, !prof !16

assert_fail9:                                     ; preds = %assert_end8
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.105, ptr nonnull @.str.18, ptr nonnull @.str.9, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !112
  br label %common.ret, !dbg !112

assert_end10:                                     ; preds = %assert_end8
  %13 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 22, !dbg !112
  %14 = load i16, ptr %13, align 2, !dbg !112
  %15 = icmp eq i16 %14, 1, !dbg !112
  %16 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 21, !dbg !112
  %17 = load i8, ptr %16, align 1, !dbg !112
  %18 = icmp eq i8 %17, 32, !dbg !112
  %19 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 20, !dbg !112
  %20 = load i8, ptr %19, align 2, !dbg !112
  %21 = icmp eq i8 %20, 2, !dbg !112
  %22 = and i1 %18, %21, !dbg !112
  %23 = and i1 %15, %22, !dbg !112
  br i1 %23, label %assert_end12, label %assert_fail11, !dbg !112, !prof !16

assert_fail11:                                    ; preds = %assert_end10
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.105, ptr nonnull @.str.19, ptr nonnull @.str.9, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !112
  br label %common.ret, !dbg !112

assert_end12:                                     ; preds = %assert_end10
  %24 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 24, !dbg !112
  %transpose.var_p_fc_weight_shape = load ptr, ptr %24, align 8, !dbg !112
    #dbg_declare(ptr %transpose.var_p_fc_weight_shape, !117, !DIExpression(), !112)
    #dbg_declare(ptr %transpose.var_p_fc_weight_shape, !117, !DIExpression(), !112)
  %25 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 32, !dbg !112
  %transpose.var_p_fc_weight_strides = load ptr, ptr %25, align 8, !dbg !112
    #dbg_declare(ptr %transpose.var_p_fc_weight_strides, !118, !DIExpression(), !112)
    #dbg_declare(ptr %transpose.var_p_fc_weight_strides, !118, !DIExpression(), !112)
  %26 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 8, !dbg !112
  %27 = load i32, ptr %26, align 8, !dbg !112
  %28 = icmp eq i32 %27, 1, !dbg !112
  br i1 %28, label %assert_end14, label %assert_fail13, !dbg !112, !prof !16

assert_fail13:                                    ; preds = %assert_end12
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.105, ptr nonnull @.str.21, ptr nonnull @.str.9, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !112
  br label %common.ret, !dbg !112

assert_end14:                                     ; preds = %assert_end12
  %29 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 12, !dbg !112
  %dev_id = load i32, ptr %29, align 4, !dbg !112
    #dbg_value(i32 %dev_id, !119, !DIExpression(), !112)
    #dbg_value(i32 %dev_id, !119, !DIExpression(), !112)
  %p_fc_weight = load ptr, ptr %var_p_fc_weight, align 8, !dbg !112
    #dbg_declare(ptr %p_fc_weight, !120, !DIExpression(), !112)
    #dbg_declare(ptr %p_fc_weight, !120, !DIExpression(), !112)
  call void @llvm.assume(i1 true) [ "align"(ptr %p_fc_weight, i64 64) ], !dbg !112
  %.not49 = icmp eq ptr %8, null, !dbg !112
  br i1 %.not49, label %assert_fail15, label %assert_end16, !dbg !112, !prof !17

assert_fail15:                                    ; preds = %assert_end14
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !112
  br label %common.ret, !dbg !112

assert_end16:                                     ; preds = %assert_end14
  %30 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 16, !dbg !112
  %31 = load i32, ptr %30, align 4, !dbg !112
  %32 = icmp eq i32 %31, 2, !dbg !112
  br i1 %32, label %assert_end18, label %assert_fail17, !dbg !112, !prof !16

assert_fail17:                                    ; preds = %assert_end16
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.106, ptr nonnull @.str.18, ptr nonnull @.str.12, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !112
  br label %common.ret, !dbg !112

assert_end18:                                     ; preds = %assert_end16
  %33 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 22, !dbg !112
  %34 = load i16, ptr %33, align 2, !dbg !112
  %35 = icmp eq i16 %34, 1, !dbg !112
  %36 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 21, !dbg !112
  %37 = load i8, ptr %36, align 1, !dbg !112
  %38 = icmp eq i8 %37, 32, !dbg !112
  %39 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 20, !dbg !112
  %40 = load i8, ptr %39, align 2, !dbg !112
  %41 = icmp eq i8 %40, 2, !dbg !112
  %42 = and i1 %38, %41, !dbg !112
  %43 = and i1 %35, %42, !dbg !112
  br i1 %43, label %assert_end20, label %assert_fail19, !dbg !112, !prof !16

assert_fail19:                                    ; preds = %assert_end18
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.106, ptr nonnull @.str.19, ptr nonnull @.str.12, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !112
  br label %common.ret, !dbg !112

assert_end20:                                     ; preds = %assert_end18
  %44 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 24, !dbg !112
  %transpose.var_T_transpose_shape = load ptr, ptr %44, align 8, !dbg !112
    #dbg_declare(ptr %transpose.var_T_transpose_shape, !121, !DIExpression(), !112)
    #dbg_declare(ptr %transpose.var_T_transpose_shape, !121, !DIExpression(), !112)
  %45 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 32, !dbg !112
  %transpose.var_T_transpose_strides = load ptr, ptr %45, align 8, !dbg !112
    #dbg_declare(ptr %transpose.var_T_transpose_strides, !122, !DIExpression(), !112)
    #dbg_declare(ptr %transpose.var_T_transpose_strides, !122, !DIExpression(), !112)
  %46 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 8, !dbg !112
  %47 = load i32, ptr %46, align 8, !dbg !112
  %48 = icmp eq i32 %47, 1, !dbg !112
  br i1 %48, label %assert_end22, label %assert_fail21, !dbg !112, !prof !16

assert_fail21:                                    ; preds = %assert_end20
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.106, ptr nonnull @.str.21, ptr nonnull @.str.12, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !112
  br label %common.ret, !dbg !112

assert_end22:                                     ; preds = %assert_end20
  %T_transpose = load ptr, ptr %var_T_transpose, align 8, !dbg !112
    #dbg_declare(ptr %T_transpose, !123, !DIExpression(), !112)
    #dbg_declare(ptr %T_transpose, !123, !DIExpression(), !112)
  call void @llvm.assume(i1 true) [ "align"(ptr %T_transpose, i64 64) ], !dbg !112
  %.not50 = icmp eq ptr %transpose.var_p_fc_weight_strides, null, !dbg !112
  br i1 %.not50, label %if_end, label %if_then, !dbg !112, !prof !17

if_then:                                          ; preds = %assert_end22
  %49 = load i64, ptr %transpose.var_p_fc_weight_strides, align 8, !dbg !112
  %50 = icmp eq i64 %49, 8, !dbg !112
  %51 = getelementptr inbounds nuw i8, ptr %transpose.var_p_fc_weight_strides, i64 8, !dbg !112
  %52 = load i64, ptr %51, align 8, !dbg !112
  %53 = icmp eq i64 %52, 1, !dbg !112
  %54 = and i1 %50, %53, !dbg !112
  br i1 %54, label %if_end, label %assert_fail23, !dbg !112, !prof !16

if_end:                                           ; preds = %if_then, %assert_end22
  %.not51 = icmp eq ptr %p_fc_weight, null, !dbg !112
  br i1 %.not51, label %assert_fail25, label %assert_end26, !dbg !112, !prof !17

assert_fail23:                                    ; preds = %if_then
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.105, ptr nonnull @.str.26, ptr nonnull @.str.9, ptr nonnull @.str.104, ptr nonnull @.str.27, ptr null), !dbg !112
  br label %common.ret, !dbg !112

assert_fail25:                                    ; preds = %if_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.105, ptr nonnull @.str.28, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.104, ptr nonnull @.str.29), !dbg !112
  br label %common.ret, !dbg !112

assert_end26:                                     ; preds = %if_end
  %.not52 = icmp eq ptr %transpose.var_T_transpose_strides, null, !dbg !112
  br i1 %.not52, label %if_end28, label %if_then27, !dbg !112, !prof !17

if_then27:                                        ; preds = %assert_end26
  %55 = load i64, ptr %transpose.var_T_transpose_strides, align 8, !dbg !112
  %56 = icmp eq i64 %55, 4, !dbg !112
  %57 = getelementptr inbounds nuw i8, ptr %transpose.var_T_transpose_strides, i64 8, !dbg !112
  %58 = load i64, ptr %57, align 8, !dbg !112
  %59 = icmp eq i64 %58, 1, !dbg !112
  %60 = and i1 %56, %59, !dbg !112
  br i1 %60, label %if_end28, label %assert_fail29, !dbg !112, !prof !16

if_end28:                                         ; preds = %if_then27, %assert_end26
  %61 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 12, !dbg !112
  %62 = load i32, ptr %61, align 4, !dbg !112
  %63 = icmp eq i32 %dev_id, %62, !dbg !112
  br i1 %63, label %assert_end32, label %assert_fail31, !dbg !112, !prof !16

assert_fail29:                                    ; preds = %if_then27
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.106, ptr nonnull @.str.26, ptr nonnull @.str.12, ptr nonnull @.str.104, ptr nonnull @.str.27, ptr null), !dbg !112
  br label %common.ret, !dbg !112

assert_fail31:                                    ; preds = %if_end28
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.107, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.104, ptr nonnull @.str.32, ptr nonnull @.str.108), !dbg !112
  br label %common.ret, !dbg !112

assert_end32:                                     ; preds = %if_end28
  %.not53 = icmp eq ptr %T_transpose, null, !dbg !112
  br i1 %.not53, label %assert_fail33, label %assert_end34, !dbg !112, !prof !17

assert_fail33:                                    ; preds = %assert_end32
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.106, ptr nonnull @.str.28, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.104, ptr nonnull @.str.29), !dbg !112
  br label %common.ret, !dbg !112

assert_end34:                                     ; preds = %assert_end32
  %64 = load i64, ptr %transpose.var_p_fc_weight_shape, align 8, !dbg !112
  %65 = icmp eq i64 %64, 4, !dbg !112
  br i1 %65, label %assert_end36, label %assert_fail35, !dbg !112, !prof !16

assert_fail35:                                    ; preds = %assert_end34
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.109, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !112
  br label %common.ret, !dbg !112

assert_end36:                                     ; preds = %assert_end34
  %66 = getelementptr inbounds nuw i8, ptr %transpose.var_p_fc_weight_shape, i64 8, !dbg !112
  %67 = load i64, ptr %66, align 8, !dbg !112
  %68 = icmp eq i64 %67, 8, !dbg !112
  br i1 %68, label %assert_end38, label %assert_fail37, !dbg !112, !prof !16

assert_fail37:                                    ; preds = %assert_end36
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.110, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !112
  br label %common.ret, !dbg !112

assert_end38:                                     ; preds = %assert_end36
  %69 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 40, !dbg !112
  %70 = load i64, ptr %69, align 8, !dbg !112
  %71 = icmp eq i64 %70, 0, !dbg !112
  br i1 %71, label %assert_end40, label %assert_fail39, !dbg !112, !prof !16

assert_fail39:                                    ; preds = %assert_end38
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.111, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !112
  br label %common.ret, !dbg !112

assert_end40:                                     ; preds = %assert_end38
  %72 = load i64, ptr %transpose.var_T_transpose_shape, align 8, !dbg !112
  %73 = icmp eq i64 %72, 8, !dbg !112
  br i1 %73, label %assert_end42, label %assert_fail41, !dbg !112, !prof !16

assert_fail41:                                    ; preds = %assert_end40
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.112, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !112
  br label %common.ret, !dbg !112

assert_end42:                                     ; preds = %assert_end40
  %74 = getelementptr inbounds nuw i8, ptr %transpose.var_T_transpose_shape, i64 8, !dbg !112
  %75 = load i64, ptr %74, align 8, !dbg !112
  %76 = icmp eq i64 %75, 4, !dbg !112
  br i1 %76, label %assert_end44, label %assert_fail43, !dbg !112, !prof !16

assert_fail43:                                    ; preds = %assert_end42
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.113, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !112
  br label %common.ret, !dbg !112

assert_end44:                                     ; preds = %assert_end42
  %77 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 40, !dbg !112
  %78 = load i64, ptr %77, align 8, !dbg !112
  %79 = icmp eq i64 %78, 0, !dbg !112
  br i1 %79, label %assert_end46, label %assert_fail45, !dbg !112, !prof !16

assert_fail45:                                    ; preds = %assert_end44
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.114, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.104, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !112
  br label %common.ret, !dbg !112

assert_end46:                                     ; preds = %assert_end44
  tail call fastcc void @transpose_compute_(ptr nonnull %p_fc_weight, ptr nonnull %T_transpose), !dbg !112
  br label %common.ret, !dbg !112
}

; Function Attrs: noinline
define internal fastcc void @__tvm_set_raised_6(ptr %0, i32 range(i32 4, 7) %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7) unnamed_addr #1 {
entry:
  %8 = alloca [6 x ptr], align 8
  store ptr %2, ptr %8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr %3, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %4, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store ptr %5, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store ptr %6, ptr %12, align 8
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store ptr %7, ptr %13, align 8
  call void @TVMFFIErrorSetRaisedFromCStrParts(ptr %0, ptr nonnull %8, i32 %1)
  ret void
}

declare void @TVMFFIErrorSetRaisedFromCStrParts(ptr, ptr, i32) local_unnamed_addr

; Function Attrs: noinline
define internal fastcc void @__tvm_set_raised_12(ptr %0, i32 range(i32 7, 9) %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7, ptr %8) unnamed_addr #1 {
entry:
  %9 = alloca [12 x ptr], align 8
  store ptr %2, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store ptr %3, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store ptr %4, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store ptr %5, ptr %12, align 8
  %13 = getelementptr inbounds nuw i8, ptr %9, i64 32
  store ptr @.str.4, ptr %13, align 8
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 40
  store ptr %6, ptr %14, align 8
  %15 = getelementptr inbounds nuw i8, ptr %9, i64 48
  store ptr %7, ptr %15, align 8
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 56
  store ptr %8, ptr %16, align 8
  %17 = getelementptr inbounds nuw i8, ptr %9, i64 64
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %17, i8 0, i64 32, i1 false)
  call void @TVMFFIErrorSetRaisedFromCStrParts(ptr %0, ptr nonnull %9, i32 %1)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #2

; Function Attrs: noinline
define internal fastcc range(i32 -1, 1) i32 @fused_conv2d_add_relu_compute_(i32 %dev_id, ptr noalias readonly align 64 captures(none) %x, ptr noalias readonly align 64 captures(none) %p_conv_weight, ptr noalias readonly align 64 captures(none) %lv1, ptr noalias writeonly align 64 captures(none) %compute) unnamed_addr #3 !dbg !124 {
entry:
    #dbg_value(i32 %dev_id, !128, !DIExpression(), !133)
    #dbg_value(ptr %x, !129, !DIExpression(), !133)
    #dbg_value(ptr %p_conv_weight, !130, !DIExpression(), !133)
    #dbg_value(ptr %lv1, !131, !DIExpression(), !133)
    #dbg_value(ptr %compute, !132, !DIExpression(), !133)
  %0 = load ptr, ptr @__TVMBackendAllocWorkspace, align 8, !dbg !133, !tbaa !134
  %pad_temp = tail call ptr %0(i32 1, i32 %dev_id, i64 3888, i32 2, i32 32), !dbg !133
    #dbg_declare(ptr %pad_temp, !137, !DIExpression(), !133)
  %1 = icmp eq ptr %pad_temp, null, !dbg !133
  br i1 %1, label %common.ret, label %if_end, !dbg !133, !prof !16

common.ret:                                       ; preds = %if_end24, %for_end_i110, %if_end, %entry
  %common.ret.op = phi i32 [ -1, %for_end_i110 ], [ -1, %entry ], [ -1, %if_end ], [ %., %if_end24 ]
  ret i32 %common.ret.op, !dbg !133

if_end:                                           ; preds = %entry
  %2 = load ptr, ptr @__TVMBackendAllocWorkspace, align 8, !dbg !133, !tbaa !134
  %conv2d_nchw = tail call ptr %2(i32 1, i32 %dev_id, i64 8192, i32 2, i32 32), !dbg !133
    #dbg_declare(ptr %conv2d_nchw, !138, !DIExpression(), !133)
  %3 = icmp eq ptr %conv2d_nchw, null, !dbg !133
  br i1 %3, label %common.ret, label %for_begin_i3.preheader, !dbg !133, !prof !16

for_begin_i3.preheader:                           ; preds = %if_end, %for_end_i3.1
  %indvar51 = phi i64 [ %indvar.next52.1, %for_end_i3.1 ], [ 0, %if_end ]
    #dbg_value(i64 %indvar51, !139, !DIExpression(), !133)
  %.not193 = icmp eq i64 %indvar51, 0
    #dbg_value(i32 0, !140, !DIExpression(), !133)
  br i1 %.not193, label %for_body_i3.us.preheader, label %if_end5.17

for_body_i3.us.preheader:                         ; preds = %for_begin_i3.preheader
  %4 = mul nuw nsw i64 %indvar51, 72
  %scevgep = getelementptr i8, ptr %pad_temp, i64 %4
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(72) %scevgep, i8 0, i64 72, i1 false), !dbg !133, !tbaa !141
    #dbg_value(i64 poison, !140, !DIExpression(), !133)
  br label %for_end_i3, !dbg !133

for_end_i2:                                       ; preds = %for_end_i3.1
    #dbg_value(i64 1, !143, !DIExpression(), !133)
    #dbg_value(i32 0, !139, !DIExpression(), !133)
  %5 = getelementptr i8, ptr %pad_temp, i64 1296
  br label %for_begin_i3.preheader.1, !dbg !133

for_begin_i3.preheader.1:                         ; preds = %for_end_i3.1.1, %for_end_i2
  %indvar51.1 = phi i64 [ 0, %for_end_i2 ], [ %indvar.next52.1.1, %for_end_i3.1.1 ]
    #dbg_value(i64 %indvar51.1, !139, !DIExpression(), !133)
  %.not195 = icmp eq i64 %indvar51.1, 0
    #dbg_value(i32 0, !140, !DIExpression(), !133)
  br i1 %.not195, label %for_body_i3.us.preheader.1189, label %if_end5.17.1190

for_body_i3.us.preheader.1189:                    ; preds = %for_begin_i3.preheader.1
  %6 = mul nuw nsw i64 %indvar51.1, 72
  %scevgep.1188 = getelementptr i8, ptr %5, i64 %6
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(72) %scevgep.1188, i8 0, i64 72, i1 false), !dbg !133, !tbaa !141
    #dbg_value(i64 poison, !140, !DIExpression(), !133)
  br label %for_end_i3.1192, !dbg !133

if_end5.17.1190:                                  ; preds = %for_begin_i3.preheader.1
  %7 = shl nuw nsw i64 %indvar51.1, 4
  %8 = add nuw nsw i64 %7, 256
  %9 = mul nuw nsw i64 %indvar51.1, 18
  %10 = add nuw nsw i64 %9, 324
    #dbg_value(i64 0, !140, !DIExpression(), !133)
  %11 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %10, !dbg !133
  store float 0.000000e+00, ptr %11, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 1, !140, !DIExpression(), !133)
  %12 = getelementptr float, ptr %x, i64 %8, !dbg !133
  %13 = getelementptr i8, ptr %12, i64 -64, !dbg !133
  %14 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %10, !dbg !133
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !133
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %16 = load <8 x float>, ptr %13, align 64, !dbg !133, !tbaa !144
  store <8 x float> %16, ptr %15, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 9, !140, !DIExpression(), !133)
  %17 = getelementptr float, ptr %x, i64 %8, !dbg !133
  %18 = getelementptr i8, ptr %17, i64 -32, !dbg !133
  %19 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %10, !dbg !133
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 36, !dbg !133
    #dbg_value(i64 16, !140, !DIExpression(), !133)
  %21 = load <8 x float>, ptr %18, align 32, !dbg !133, !tbaa !144
  store <8 x float> %21, ptr %20, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 17, !140, !DIExpression(), !133)
  %22 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %10, !dbg !133
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 68, !dbg !133
  store float 0.000000e+00, ptr %23, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 18, !140, !DIExpression(), !133)
  br label %for_end_i3.1192, !dbg !133

for_end_i3.1192:                                  ; preds = %if_end5.17.1190, %for_body_i3.us.preheader.1189
  %indvar.next52.1191 = or disjoint i64 %indvar51.1, 1, !dbg !133
    #dbg_value(i64 %indvar.next52.1191, !139, !DIExpression(), !133)
  %.not196 = icmp eq i64 %indvar51.1, 16
    #dbg_value(i32 0, !140, !DIExpression(), !133)
  br i1 %.not196, label %for_body_i3.us.preheader.1.1, label %if_end5.17.1.1

for_body_i3.us.preheader.1.1:                     ; preds = %for_end_i3.1192
  %24 = mul nuw nsw i64 %indvar.next52.1191, 72
  %scevgep.1.1 = getelementptr i8, ptr %5, i64 %24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(72) %scevgep.1.1, i8 0, i64 72, i1 false), !dbg !133, !tbaa !141
    #dbg_value(i64 poison, !140, !DIExpression(), !133)
  br label %for_end_i3.1.1, !dbg !133

if_end5.17.1.1:                                   ; preds = %for_end_i3.1192
  %25 = shl nuw nsw i64 %indvar.next52.1191, 4
  %26 = add nuw nsw i64 %25, 256
  %27 = mul nuw nsw i64 %indvar.next52.1191, 18
  %28 = add nuw nsw i64 %27, 324
    #dbg_value(i64 0, !140, !DIExpression(), !133)
  %29 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %28, !dbg !133
  store float 0.000000e+00, ptr %29, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 1, !140, !DIExpression(), !133)
  %30 = getelementptr float, ptr %x, i64 %26, !dbg !133
  %31 = getelementptr i8, ptr %30, i64 -64, !dbg !133
  %32 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %28, !dbg !133
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 4, !dbg !133
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %34 = load <8 x float>, ptr %31, align 64, !dbg !133, !tbaa !144
  store <8 x float> %34, ptr %33, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 9, !140, !DIExpression(), !133)
  %35 = getelementptr float, ptr %x, i64 %26, !dbg !133
  %36 = getelementptr i8, ptr %35, i64 -32, !dbg !133
  %37 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %28, !dbg !133
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 36, !dbg !133
    #dbg_value(i64 16, !140, !DIExpression(), !133)
  %39 = load <8 x float>, ptr %36, align 32, !dbg !133, !tbaa !144
  store <8 x float> %39, ptr %38, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 17, !140, !DIExpression(), !133)
  %40 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %28, !dbg !133
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 68, !dbg !133
  store float 0.000000e+00, ptr %41, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 18, !140, !DIExpression(), !133)
  br label %for_end_i3.1.1, !dbg !133

for_end_i3.1.1:                                   ; preds = %if_end5.17.1.1, %for_body_i3.us.preheader.1.1
  %indvar.next52.1.1 = add i64 %indvar51.1, 2, !dbg !133
    #dbg_value(i64 %indvar.next52.1.1, !139, !DIExpression(), !133)
  %exitcond.not.1.1 = icmp eq i64 %indvar.next52.1.1, 18, !dbg !133
  br i1 %exitcond.not.1.1, label %for_end_i2.1, label %for_begin_i3.preheader.1, !dbg !133, !prof !146, !llvm.loop !147

for_end_i2.1:                                     ; preds = %for_end_i3.1.1
    #dbg_value(i64 2, !143, !DIExpression(), !133)
    #dbg_value(i32 0, !139, !DIExpression(), !133)
  %42 = getelementptr i8, ptr %pad_temp, i64 2592
  br label %for_begin_i3.preheader.2, !dbg !133

for_begin_i3.preheader.2:                         ; preds = %for_end_i3.1.2, %for_end_i2.1
  %indvar51.2 = phi i64 [ 0, %for_end_i2.1 ], [ %indvar.next52.1.2, %for_end_i3.1.2 ]
    #dbg_value(i64 %indvar51.2, !139, !DIExpression(), !133)
  %.not197 = icmp eq i64 %indvar51.2, 0
    #dbg_value(i32 0, !140, !DIExpression(), !133)
  br i1 %.not197, label %for_body_i3.us.preheader.2, label %if_end5.17.2

for_body_i3.us.preheader.2:                       ; preds = %for_begin_i3.preheader.2
  %43 = mul nuw nsw i64 %indvar51.2, 72
  %scevgep.2 = getelementptr i8, ptr %42, i64 %43
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(72) %scevgep.2, i8 0, i64 72, i1 false), !dbg !133, !tbaa !141
    #dbg_value(i64 poison, !140, !DIExpression(), !133)
  br label %for_end_i3.2, !dbg !133

if_end5.17.2:                                     ; preds = %for_begin_i3.preheader.2
  %44 = shl nuw nsw i64 %indvar51.2, 4
  %45 = add nuw nsw i64 %44, 512
  %46 = mul nuw nsw i64 %indvar51.2, 18
  %47 = add nuw nsw i64 %46, 648
    #dbg_value(i64 0, !140, !DIExpression(), !133)
  %48 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %47, !dbg !133
  store float 0.000000e+00, ptr %48, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 1, !140, !DIExpression(), !133)
  %49 = getelementptr float, ptr %x, i64 %45, !dbg !133
  %50 = getelementptr i8, ptr %49, i64 -64, !dbg !133
  %51 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %47, !dbg !133
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 4, !dbg !133
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %53 = load <8 x float>, ptr %50, align 64, !dbg !133, !tbaa !144
  store <8 x float> %53, ptr %52, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 9, !140, !DIExpression(), !133)
  %54 = getelementptr float, ptr %x, i64 %45, !dbg !133
  %55 = getelementptr i8, ptr %54, i64 -32, !dbg !133
  %56 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %47, !dbg !133
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 36, !dbg !133
    #dbg_value(i64 16, !140, !DIExpression(), !133)
  %58 = load <8 x float>, ptr %55, align 32, !dbg !133, !tbaa !144
  store <8 x float> %58, ptr %57, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 17, !140, !DIExpression(), !133)
  %59 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %47, !dbg !133
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 68, !dbg !133
  store float 0.000000e+00, ptr %60, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 18, !140, !DIExpression(), !133)
  br label %for_end_i3.2, !dbg !133

for_end_i3.2:                                     ; preds = %if_end5.17.2, %for_body_i3.us.preheader.2
  %indvar.next52.2 = or disjoint i64 %indvar51.2, 1, !dbg !133
    #dbg_value(i64 %indvar.next52.2, !139, !DIExpression(), !133)
  %.not198 = icmp eq i64 %indvar51.2, 16
    #dbg_value(i32 0, !140, !DIExpression(), !133)
  br i1 %.not198, label %for_body_i3.us.preheader.1.2, label %if_end5.17.1.2

for_body_i3.us.preheader.1.2:                     ; preds = %for_end_i3.2
  %61 = mul nuw nsw i64 %indvar.next52.2, 72
  %scevgep.1.2 = getelementptr i8, ptr %42, i64 %61
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(72) %scevgep.1.2, i8 0, i64 72, i1 false), !dbg !133, !tbaa !141
    #dbg_value(i64 poison, !140, !DIExpression(), !133)
  br label %for_end_i3.1.2, !dbg !133

if_end5.17.1.2:                                   ; preds = %for_end_i3.2
  %62 = shl nuw nsw i64 %indvar.next52.2, 4
  %63 = add nuw nsw i64 %62, 512
  %64 = mul nuw nsw i64 %indvar.next52.2, 18
  %65 = add nuw nsw i64 %64, 648
    #dbg_value(i64 0, !140, !DIExpression(), !133)
  %66 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %65, !dbg !133
  store float 0.000000e+00, ptr %66, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 1, !140, !DIExpression(), !133)
  %67 = getelementptr float, ptr %x, i64 %63, !dbg !133
  %68 = getelementptr i8, ptr %67, i64 -64, !dbg !133
  %69 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %65, !dbg !133
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 4, !dbg !133
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %71 = load <8 x float>, ptr %68, align 64, !dbg !133, !tbaa !144
  store <8 x float> %71, ptr %70, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 9, !140, !DIExpression(), !133)
  %72 = getelementptr float, ptr %x, i64 %63, !dbg !133
  %73 = getelementptr i8, ptr %72, i64 -32, !dbg !133
  %74 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %65, !dbg !133
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 36, !dbg !133
    #dbg_value(i64 16, !140, !DIExpression(), !133)
  %76 = load <8 x float>, ptr %73, align 32, !dbg !133, !tbaa !144
  store <8 x float> %76, ptr %75, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 17, !140, !DIExpression(), !133)
  %77 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %65, !dbg !133
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 68, !dbg !133
  store float 0.000000e+00, ptr %78, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 18, !140, !DIExpression(), !133)
  br label %for_end_i3.1.2, !dbg !133

for_end_i3.1.2:                                   ; preds = %if_end5.17.1.2, %for_body_i3.us.preheader.1.2
  %indvar.next52.1.2 = add i64 %indvar51.2, 2, !dbg !133
    #dbg_value(i64 %indvar.next52.1.2, !139, !DIExpression(), !133)
  %exitcond.not.1.2 = icmp eq i64 %indvar.next52.1.2, 18, !dbg !133
  br i1 %exitcond.not.1.2, label %for_end_i2.2, label %for_begin_i3.preheader.2, !dbg !133, !prof !146, !llvm.loop !147

for_end_i2.2:                                     ; preds = %for_end_i3.1.2
    #dbg_value(i64 3, !143, !DIExpression(), !133)
  %79 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 1296
  %80 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 1296
  %81 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 1296
  %82 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 2592
  %83 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 2592
  %84 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 2592
  %85 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 32
  %86 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 32
  %87 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 32
  %88 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 1328
  %89 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 1328
  %90 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 1328
  %91 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 2624
  %92 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 2624
  %93 = getelementptr inbounds nuw i8, ptr %pad_temp, i64 2624
  br label %for_begin_yy.preheader, !dbg !133

for_end_i3:                                       ; preds = %for_body_i3.us.preheader, %if_end5.17
  %indvar.next52 = or disjoint i64 %indvar51, 1, !dbg !133
    #dbg_value(i64 %indvar.next52, !139, !DIExpression(), !133)
  %.not194 = icmp eq i64 %indvar51, 16
    #dbg_value(i32 0, !140, !DIExpression(), !133)
  br i1 %.not194, label %for_body_i3.us.preheader.1, label %if_end5.17.1

for_body_i3.us.preheader.1:                       ; preds = %for_end_i3
  %94 = mul nuw nsw i64 %indvar.next52, 72
  %scevgep.1 = getelementptr i8, ptr %pad_temp, i64 %94
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(72) %scevgep.1, i8 0, i64 72, i1 false), !dbg !133, !tbaa !141
    #dbg_value(i64 poison, !140, !DIExpression(), !133)
  br label %for_end_i3.1, !dbg !133

if_end5.17.1:                                     ; preds = %for_end_i3
  %95 = shl nuw nsw i64 %indvar.next52, 4
  %96 = mul nuw nsw i64 %indvar.next52, 18
    #dbg_value(i64 0, !140, !DIExpression(), !133)
  %97 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %96, !dbg !133
  store float 0.000000e+00, ptr %97, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 1, !140, !DIExpression(), !133)
  %98 = getelementptr float, ptr %x, i64 %95, !dbg !133
  %99 = getelementptr i8, ptr %98, i64 -64, !dbg !133
  %100 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %96, !dbg !133
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 4, !dbg !133
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %102 = load <8 x float>, ptr %99, align 64, !dbg !133, !tbaa !144
  store <8 x float> %102, ptr %101, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 9, !140, !DIExpression(), !133)
  %103 = getelementptr float, ptr %x, i64 %95, !dbg !133
  %104 = getelementptr i8, ptr %103, i64 -32, !dbg !133
  %105 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %96, !dbg !133
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 36, !dbg !133
    #dbg_value(i64 16, !140, !DIExpression(), !133)
  %107 = load <8 x float>, ptr %104, align 32, !dbg !133, !tbaa !144
  store <8 x float> %107, ptr %106, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 17, !140, !DIExpression(), !133)
  %108 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %96, !dbg !133
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 68, !dbg !133
  store float 0.000000e+00, ptr %109, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 18, !140, !DIExpression(), !133)
  br label %for_end_i3.1, !dbg !133

for_end_i3.1:                                     ; preds = %if_end5.17.1, %for_body_i3.us.preheader.1
  %indvar.next52.1 = add i64 %indvar51, 2, !dbg !133
    #dbg_value(i64 %indvar.next52.1, !139, !DIExpression(), !133)
  %exitcond.not.1 = icmp eq i64 %indvar.next52.1, 18, !dbg !133
  br i1 %exitcond.not.1, label %for_end_i2, label %for_begin_i3.preheader, !dbg !133, !prof !146, !llvm.loop !147

if_end5.17:                                       ; preds = %for_begin_i3.preheader
  %110 = shl nuw nsw i64 %indvar51, 4
  %111 = mul nuw nsw i64 %indvar51, 18
    #dbg_value(i64 0, !140, !DIExpression(), !133)
  %112 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %111, !dbg !133
  store float 0.000000e+00, ptr %112, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 1, !140, !DIExpression(), !133)
  %113 = getelementptr float, ptr %x, i64 %110, !dbg !133
  %114 = getelementptr i8, ptr %113, i64 -64, !dbg !133
  %115 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %111, !dbg !133
  %116 = getelementptr inbounds nuw i8, ptr %115, i64 4, !dbg !133
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %117 = load <8 x float>, ptr %114, align 64, !dbg !133, !tbaa !144
  store <8 x float> %117, ptr %116, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 9, !140, !DIExpression(), !133)
  %118 = getelementptr float, ptr %x, i64 %110, !dbg !133
  %119 = getelementptr i8, ptr %118, i64 -32, !dbg !133
  %120 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %111, !dbg !133
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 36, !dbg !133
    #dbg_value(i64 16, !140, !DIExpression(), !133)
  %122 = load <8 x float>, ptr %119, align 32, !dbg !133, !tbaa !144
  store <8 x float> %122, ptr %121, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 17, !140, !DIExpression(), !133)
  %123 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %111, !dbg !133
  %124 = getelementptr inbounds nuw i8, ptr %123, i64 68, !dbg !133
  store float 0.000000e+00, ptr %124, align 4, !dbg !133, !tbaa !141
    #dbg_value(i64 18, !140, !DIExpression(), !133)
  br label %for_end_i3, !dbg !133

for_begin_yy.preheader:                           ; preds = %for_end_i2.2, %for_end_yy
  %indvars.iv75 = phi i64 [ %indvars.iv.next76, %for_end_yy ], [ 0, %for_end_i2.2 ]
    #dbg_value(i64 %indvars.iv75, !149, !DIExpression(), !133)
  %125 = mul nuw nsw i64 %indvars.iv75, 27
    #dbg_value(i32 0, !150, !DIExpression(), !133)
  %.idx105 = shl nuw nsw i64 %indvars.iv75, 10
  %invariant.gep108 = getelementptr inbounds nuw i8, ptr %conv2d_nchw, i64 %.idx105, !dbg !133
  %126 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %127 = load float, ptr %126, align 4, !tbaa !151
  %128 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %129 = getelementptr inbounds nuw i8, ptr %128, i64 4
  %130 = load float, ptr %129, align 4, !tbaa !151
  %131 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %132 = getelementptr inbounds nuw i8, ptr %131, i64 8
  %133 = load float, ptr %132, align 4, !tbaa !151
  %134 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %135 = getelementptr inbounds nuw i8, ptr %134, i64 12
  %136 = load float, ptr %135, align 4, !tbaa !151
  %137 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 16
  %139 = load float, ptr %138, align 4, !tbaa !151
  %140 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 20
  %142 = load float, ptr %141, align 4, !tbaa !151
  %143 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 24
  %145 = load float, ptr %144, align 4, !tbaa !151
  %146 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 28
  %148 = load float, ptr %147, align 4, !tbaa !151
  %149 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 32
  %151 = load float, ptr %150, align 4, !tbaa !151
  %152 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 36
  %154 = load float, ptr %153, align 4, !tbaa !151
  %155 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 40
  %157 = load float, ptr %156, align 4, !tbaa !151
  %158 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 44
  %160 = load float, ptr %159, align 4, !tbaa !151
  %161 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 48
  %163 = load float, ptr %162, align 4, !tbaa !151
  %164 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %165 = getelementptr inbounds nuw i8, ptr %164, i64 52
  %166 = load float, ptr %165, align 4, !tbaa !151
  %167 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 56
  %169 = load float, ptr %168, align 4, !tbaa !151
  %170 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %171 = getelementptr inbounds nuw i8, ptr %170, i64 60
  %172 = load float, ptr %171, align 4, !tbaa !151
  %173 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 64
  %175 = load float, ptr %174, align 4, !tbaa !151
  %176 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %177 = getelementptr inbounds nuw i8, ptr %176, i64 68
  %178 = load float, ptr %177, align 4, !tbaa !151
  %179 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %180 = getelementptr inbounds nuw i8, ptr %179, i64 72
  %181 = load float, ptr %180, align 4, !tbaa !151
  %182 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %183 = getelementptr inbounds nuw i8, ptr %182, i64 76
  %184 = load float, ptr %183, align 4, !tbaa !151
  %185 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %186 = getelementptr inbounds nuw i8, ptr %185, i64 80
  %187 = load float, ptr %186, align 4, !tbaa !151
  %188 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 84
  %190 = load float, ptr %189, align 4, !tbaa !151
  %191 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %192 = getelementptr inbounds nuw i8, ptr %191, i64 88
  %193 = load float, ptr %192, align 4, !tbaa !151
  %194 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %195 = getelementptr inbounds nuw i8, ptr %194, i64 92
  %196 = load float, ptr %195, align 4, !tbaa !151
  %197 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %198 = getelementptr inbounds nuw i8, ptr %197, i64 96
  %199 = load float, ptr %198, align 4, !tbaa !151
  %200 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %201 = getelementptr inbounds nuw i8, ptr %200, i64 100
  %202 = load float, ptr %201, align 4, !tbaa !151
  %203 = getelementptr inbounds nuw float, ptr %p_conv_weight, i64 %125
  %204 = getelementptr inbounds nuw i8, ptr %203, i64 104
  %205 = load float, ptr %204, align 4, !tbaa !151
  %broadcast.splatinsert159 = insertelement <8 x float> poison, float %205, i64 0
  %broadcast.splat160 = shufflevector <8 x float> %broadcast.splatinsert159, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert157 = insertelement <8 x float> poison, float %202, i64 0
  %broadcast.splat158 = shufflevector <8 x float> %broadcast.splatinsert157, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert155 = insertelement <8 x float> poison, float %199, i64 0
  %broadcast.splat156 = shufflevector <8 x float> %broadcast.splatinsert155, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert153 = insertelement <8 x float> poison, float %196, i64 0
  %broadcast.splat154 = shufflevector <8 x float> %broadcast.splatinsert153, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert151 = insertelement <8 x float> poison, float %193, i64 0
  %broadcast.splat152 = shufflevector <8 x float> %broadcast.splatinsert151, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert149 = insertelement <8 x float> poison, float %190, i64 0
  %broadcast.splat150 = shufflevector <8 x float> %broadcast.splatinsert149, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert147 = insertelement <8 x float> poison, float %187, i64 0
  %broadcast.splat148 = shufflevector <8 x float> %broadcast.splatinsert147, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert145 = insertelement <8 x float> poison, float %184, i64 0
  %broadcast.splat146 = shufflevector <8 x float> %broadcast.splatinsert145, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert143 = insertelement <8 x float> poison, float %181, i64 0
  %broadcast.splat144 = shufflevector <8 x float> %broadcast.splatinsert143, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert141 = insertelement <8 x float> poison, float %178, i64 0
  %broadcast.splat142 = shufflevector <8 x float> %broadcast.splatinsert141, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert139 = insertelement <8 x float> poison, float %175, i64 0
  %broadcast.splat140 = shufflevector <8 x float> %broadcast.splatinsert139, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert137 = insertelement <8 x float> poison, float %172, i64 0
  %broadcast.splat138 = shufflevector <8 x float> %broadcast.splatinsert137, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert135 = insertelement <8 x float> poison, float %169, i64 0
  %broadcast.splat136 = shufflevector <8 x float> %broadcast.splatinsert135, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert133 = insertelement <8 x float> poison, float %166, i64 0
  %broadcast.splat134 = shufflevector <8 x float> %broadcast.splatinsert133, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert131 = insertelement <8 x float> poison, float %163, i64 0
  %broadcast.splat132 = shufflevector <8 x float> %broadcast.splatinsert131, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert129 = insertelement <8 x float> poison, float %160, i64 0
  %broadcast.splat130 = shufflevector <8 x float> %broadcast.splatinsert129, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert127 = insertelement <8 x float> poison, float %157, i64 0
  %broadcast.splat128 = shufflevector <8 x float> %broadcast.splatinsert127, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert125 = insertelement <8 x float> poison, float %154, i64 0
  %broadcast.splat126 = shufflevector <8 x float> %broadcast.splatinsert125, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert123 = insertelement <8 x float> poison, float %151, i64 0
  %broadcast.splat124 = shufflevector <8 x float> %broadcast.splatinsert123, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert121 = insertelement <8 x float> poison, float %148, i64 0
  %broadcast.splat122 = shufflevector <8 x float> %broadcast.splatinsert121, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert119 = insertelement <8 x float> poison, float %145, i64 0
  %broadcast.splat120 = shufflevector <8 x float> %broadcast.splatinsert119, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert117 = insertelement <8 x float> poison, float %142, i64 0
  %broadcast.splat118 = shufflevector <8 x float> %broadcast.splatinsert117, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert115 = insertelement <8 x float> poison, float %139, i64 0
  %broadcast.splat116 = shufflevector <8 x float> %broadcast.splatinsert115, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert113 = insertelement <8 x float> poison, float %136, i64 0
  %broadcast.splat114 = shufflevector <8 x float> %broadcast.splatinsert113, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert111 = insertelement <8 x float> poison, float %133, i64 0
  %broadcast.splat112 = shufflevector <8 x float> %broadcast.splatinsert111, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert109 = insertelement <8 x float> poison, float %130, i64 0
  %broadcast.splat110 = shufflevector <8 x float> %broadcast.splatinsert109, <8 x float> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert = insertelement <8 x float> poison, float %127, i64 0
  %broadcast.splat = shufflevector <8 x float> %broadcast.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  br label %for_begin_xx.preheader, !dbg !133

for_begin_xx.preheader:                           ; preds = %for_begin_yy.preheader, %for_begin_xx.preheader
  %indvars.iv71 = phi i64 [ 0, %for_begin_yy.preheader ], [ %208, %for_begin_xx.preheader ]
    #dbg_value(i64 %indvars.iv71, !150, !DIExpression(), !133)
    #dbg_value(i32 0, !153, !DIExpression(), !133)
  %206 = mul nuw i64 %indvars.iv71, 18
  %207 = add nuw i64 %206, 36
  %208 = add nuw nsw i64 %indvars.iv71, 1
  %209 = mul nuw nsw i64 %208, 18
  %210 = mul nuw nsw i64 %indvars.iv71, 18
  %.idx = shl nuw nsw i64 %indvars.iv71, 6
  %gep = getelementptr inbounds nuw i8, ptr %invariant.gep108, i64 %.idx, !dbg !133
  %211 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %210, !dbg !133
  %wide.load = load <8 x float>, ptr %211, align 4, !dbg !133, !tbaa !141
  %212 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load, <8 x float> %broadcast.splat, <8 x float> zeroinitializer), !dbg !133
  %213 = getelementptr inbounds nuw i8, ptr %211, i64 4, !dbg !133
  %wide.load161 = load <8 x float>, ptr %213, align 4, !dbg !133, !tbaa !141
  %214 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load161, <8 x float> %broadcast.splat110, <8 x float> %212), !dbg !133
  %215 = getelementptr inbounds nuw i8, ptr %211, i64 8, !dbg !133
  %wide.load162 = load <8 x float>, ptr %215, align 4, !dbg !133, !tbaa !141
  %216 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load162, <8 x float> %broadcast.splat112, <8 x float> %214), !dbg !133
  %217 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %209, !dbg !133
  %wide.load163 = load <8 x float>, ptr %217, align 4, !dbg !133, !tbaa !141
  %218 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load163, <8 x float> %broadcast.splat114, <8 x float> %216), !dbg !133
  %219 = getelementptr inbounds nuw i8, ptr %217, i64 4, !dbg !133
  %wide.load164 = load <8 x float>, ptr %219, align 4, !dbg !133, !tbaa !141
  %220 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load164, <8 x float> %broadcast.splat116, <8 x float> %218), !dbg !133
  %221 = getelementptr inbounds nuw i8, ptr %217, i64 8, !dbg !133
  %wide.load165 = load <8 x float>, ptr %221, align 4, !dbg !133, !tbaa !141
  %222 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load165, <8 x float> %broadcast.splat118, <8 x float> %220), !dbg !133
  %223 = getelementptr inbounds nuw float, ptr %pad_temp, i64 %207, !dbg !133
  %wide.load166 = load <8 x float>, ptr %223, align 4, !dbg !133, !tbaa !141
  %224 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load166, <8 x float> %broadcast.splat120, <8 x float> %222), !dbg !133
  %225 = getelementptr inbounds nuw i8, ptr %223, i64 4, !dbg !133
  %wide.load167 = load <8 x float>, ptr %225, align 4, !dbg !133, !tbaa !141
  %226 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load167, <8 x float> %broadcast.splat122, <8 x float> %224), !dbg !133
  %227 = getelementptr inbounds nuw i8, ptr %223, i64 8, !dbg !133
  %wide.load168 = load <8 x float>, ptr %227, align 4, !dbg !133, !tbaa !141
  %228 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load168, <8 x float> %broadcast.splat124, <8 x float> %226), !dbg !133
  %229 = getelementptr inbounds nuw float, ptr %79, i64 %210, !dbg !133
  %wide.load169 = load <8 x float>, ptr %229, align 4, !dbg !133, !tbaa !141
  %230 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load169, <8 x float> %broadcast.splat126, <8 x float> %228), !dbg !133
  %231 = getelementptr inbounds nuw i8, ptr %229, i64 4, !dbg !133
  %wide.load170 = load <8 x float>, ptr %231, align 4, !dbg !133, !tbaa !141
  %232 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load170, <8 x float> %broadcast.splat128, <8 x float> %230), !dbg !133
  %233 = getelementptr inbounds nuw i8, ptr %229, i64 8, !dbg !133
  %wide.load171 = load <8 x float>, ptr %233, align 4, !dbg !133, !tbaa !141
  %234 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load171, <8 x float> %broadcast.splat130, <8 x float> %232), !dbg !133
  %235 = getelementptr inbounds nuw float, ptr %80, i64 %209, !dbg !133
  %wide.load172 = load <8 x float>, ptr %235, align 4, !dbg !133, !tbaa !141
  %236 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load172, <8 x float> %broadcast.splat132, <8 x float> %234), !dbg !133
  %237 = getelementptr inbounds nuw i8, ptr %235, i64 4, !dbg !133
  %wide.load173 = load <8 x float>, ptr %237, align 4, !dbg !133, !tbaa !141
  %238 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load173, <8 x float> %broadcast.splat134, <8 x float> %236), !dbg !133
  %239 = getelementptr inbounds nuw i8, ptr %235, i64 8, !dbg !133
  %wide.load174 = load <8 x float>, ptr %239, align 4, !dbg !133, !tbaa !141
  %240 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load174, <8 x float> %broadcast.splat136, <8 x float> %238), !dbg !133
  %241 = getelementptr inbounds nuw float, ptr %81, i64 %207, !dbg !133
  %wide.load175 = load <8 x float>, ptr %241, align 4, !dbg !133, !tbaa !141
  %242 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load175, <8 x float> %broadcast.splat138, <8 x float> %240), !dbg !133
  %243 = getelementptr inbounds nuw i8, ptr %241, i64 4, !dbg !133
  %wide.load176 = load <8 x float>, ptr %243, align 4, !dbg !133, !tbaa !141
  %244 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load176, <8 x float> %broadcast.splat140, <8 x float> %242), !dbg !133
  %245 = getelementptr inbounds nuw i8, ptr %241, i64 8, !dbg !133
  %wide.load177 = load <8 x float>, ptr %245, align 4, !dbg !133, !tbaa !141
  %246 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load177, <8 x float> %broadcast.splat142, <8 x float> %244), !dbg !133
  %247 = getelementptr inbounds nuw float, ptr %82, i64 %210, !dbg !133
  %wide.load178 = load <8 x float>, ptr %247, align 4, !dbg !133, !tbaa !141
  %248 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load178, <8 x float> %broadcast.splat144, <8 x float> %246), !dbg !133
  %249 = getelementptr inbounds nuw i8, ptr %247, i64 4, !dbg !133
  %wide.load179 = load <8 x float>, ptr %249, align 4, !dbg !133, !tbaa !141
  %250 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load179, <8 x float> %broadcast.splat146, <8 x float> %248), !dbg !133
  %251 = getelementptr inbounds nuw i8, ptr %247, i64 8, !dbg !133
  %wide.load180 = load <8 x float>, ptr %251, align 4, !dbg !133, !tbaa !141
  %252 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load180, <8 x float> %broadcast.splat148, <8 x float> %250), !dbg !133
  %253 = getelementptr inbounds nuw float, ptr %83, i64 %209, !dbg !133
  %wide.load181 = load <8 x float>, ptr %253, align 4, !dbg !133, !tbaa !141
  %254 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load181, <8 x float> %broadcast.splat150, <8 x float> %252), !dbg !133
  %255 = getelementptr inbounds nuw i8, ptr %253, i64 4, !dbg !133
  %wide.load182 = load <8 x float>, ptr %255, align 4, !dbg !133, !tbaa !141
  %256 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load182, <8 x float> %broadcast.splat152, <8 x float> %254), !dbg !133
  %257 = getelementptr inbounds nuw i8, ptr %253, i64 8, !dbg !133
  %wide.load183 = load <8 x float>, ptr %257, align 4, !dbg !133, !tbaa !141
  %258 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load183, <8 x float> %broadcast.splat154, <8 x float> %256), !dbg !133
  %259 = getelementptr inbounds nuw float, ptr %84, i64 %207, !dbg !133
  %wide.load184 = load <8 x float>, ptr %259, align 4, !dbg !133, !tbaa !141
  %260 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load184, <8 x float> %broadcast.splat156, <8 x float> %258), !dbg !133
  %261 = getelementptr inbounds nuw i8, ptr %259, i64 4, !dbg !133
  %wide.load185 = load <8 x float>, ptr %261, align 4, !dbg !133, !tbaa !141
  %262 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load185, <8 x float> %broadcast.splat158, <8 x float> %260), !dbg !133
  %263 = getelementptr inbounds nuw i8, ptr %259, i64 8, !dbg !133
  %wide.load186 = load <8 x float>, ptr %263, align 4, !dbg !133, !tbaa !141
  %264 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load186, <8 x float> %broadcast.splat160, <8 x float> %262), !dbg !133
  store <8 x float> %264, ptr %gep, align 4, !tbaa !154
  %265 = getelementptr inbounds nuw i8, ptr %gep, i64 32
  %266 = getelementptr inbounds nuw float, ptr %85, i64 %210, !dbg !133
  %wide.load.1 = load <8 x float>, ptr %266, align 4, !dbg !133, !tbaa !141
  %267 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load.1, <8 x float> %broadcast.splat, <8 x float> zeroinitializer), !dbg !133
  %268 = getelementptr inbounds nuw i8, ptr %266, i64 4, !dbg !133
  %wide.load161.1 = load <8 x float>, ptr %268, align 4, !dbg !133, !tbaa !141
  %269 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load161.1, <8 x float> %broadcast.splat110, <8 x float> %267), !dbg !133
  %270 = getelementptr inbounds nuw i8, ptr %266, i64 8, !dbg !133
  %wide.load162.1 = load <8 x float>, ptr %270, align 4, !dbg !133, !tbaa !141
  %271 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load162.1, <8 x float> %broadcast.splat112, <8 x float> %269), !dbg !133
  %272 = getelementptr inbounds nuw float, ptr %86, i64 %209, !dbg !133
  %wide.load163.1 = load <8 x float>, ptr %272, align 4, !dbg !133, !tbaa !141
  %273 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load163.1, <8 x float> %broadcast.splat114, <8 x float> %271), !dbg !133
  %274 = getelementptr inbounds nuw i8, ptr %272, i64 4, !dbg !133
  %wide.load164.1 = load <8 x float>, ptr %274, align 4, !dbg !133, !tbaa !141
  %275 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load164.1, <8 x float> %broadcast.splat116, <8 x float> %273), !dbg !133
  %276 = getelementptr inbounds nuw i8, ptr %272, i64 8, !dbg !133
  %wide.load165.1 = load <8 x float>, ptr %276, align 4, !dbg !133, !tbaa !141
  %277 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load165.1, <8 x float> %broadcast.splat118, <8 x float> %275), !dbg !133
  %278 = getelementptr inbounds nuw float, ptr %87, i64 %207, !dbg !133
  %wide.load166.1 = load <8 x float>, ptr %278, align 4, !dbg !133, !tbaa !141
  %279 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load166.1, <8 x float> %broadcast.splat120, <8 x float> %277), !dbg !133
  %280 = getelementptr inbounds nuw i8, ptr %278, i64 4, !dbg !133
  %wide.load167.1 = load <8 x float>, ptr %280, align 4, !dbg !133, !tbaa !141
  %281 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load167.1, <8 x float> %broadcast.splat122, <8 x float> %279), !dbg !133
  %282 = getelementptr inbounds nuw i8, ptr %278, i64 8, !dbg !133
  %wide.load168.1 = load <8 x float>, ptr %282, align 4, !dbg !133, !tbaa !141
  %283 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load168.1, <8 x float> %broadcast.splat124, <8 x float> %281), !dbg !133
  %284 = getelementptr inbounds nuw float, ptr %88, i64 %210, !dbg !133
  %wide.load169.1 = load <8 x float>, ptr %284, align 4, !dbg !133, !tbaa !141
  %285 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load169.1, <8 x float> %broadcast.splat126, <8 x float> %283), !dbg !133
  %286 = getelementptr inbounds nuw i8, ptr %284, i64 4, !dbg !133
  %wide.load170.1 = load <8 x float>, ptr %286, align 4, !dbg !133, !tbaa !141
  %287 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load170.1, <8 x float> %broadcast.splat128, <8 x float> %285), !dbg !133
  %288 = getelementptr inbounds nuw i8, ptr %284, i64 8, !dbg !133
  %wide.load171.1 = load <8 x float>, ptr %288, align 4, !dbg !133, !tbaa !141
  %289 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load171.1, <8 x float> %broadcast.splat130, <8 x float> %287), !dbg !133
  %290 = getelementptr inbounds nuw float, ptr %89, i64 %209, !dbg !133
  %wide.load172.1 = load <8 x float>, ptr %290, align 4, !dbg !133, !tbaa !141
  %291 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load172.1, <8 x float> %broadcast.splat132, <8 x float> %289), !dbg !133
  %292 = getelementptr inbounds nuw i8, ptr %290, i64 4, !dbg !133
  %wide.load173.1 = load <8 x float>, ptr %292, align 4, !dbg !133, !tbaa !141
  %293 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load173.1, <8 x float> %broadcast.splat134, <8 x float> %291), !dbg !133
  %294 = getelementptr inbounds nuw i8, ptr %290, i64 8, !dbg !133
  %wide.load174.1 = load <8 x float>, ptr %294, align 4, !dbg !133, !tbaa !141
  %295 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load174.1, <8 x float> %broadcast.splat136, <8 x float> %293), !dbg !133
  %296 = getelementptr inbounds nuw float, ptr %90, i64 %207, !dbg !133
  %wide.load175.1 = load <8 x float>, ptr %296, align 4, !dbg !133, !tbaa !141
  %297 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load175.1, <8 x float> %broadcast.splat138, <8 x float> %295), !dbg !133
  %298 = getelementptr inbounds nuw i8, ptr %296, i64 4, !dbg !133
  %wide.load176.1 = load <8 x float>, ptr %298, align 4, !dbg !133, !tbaa !141
  %299 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load176.1, <8 x float> %broadcast.splat140, <8 x float> %297), !dbg !133
  %300 = getelementptr inbounds nuw i8, ptr %296, i64 8, !dbg !133
  %wide.load177.1 = load <8 x float>, ptr %300, align 4, !dbg !133, !tbaa !141
  %301 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load177.1, <8 x float> %broadcast.splat142, <8 x float> %299), !dbg !133
  %302 = getelementptr inbounds nuw float, ptr %91, i64 %210, !dbg !133
  %wide.load178.1 = load <8 x float>, ptr %302, align 4, !dbg !133, !tbaa !141
  %303 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load178.1, <8 x float> %broadcast.splat144, <8 x float> %301), !dbg !133
  %304 = getelementptr inbounds nuw i8, ptr %302, i64 4, !dbg !133
  %wide.load179.1 = load <8 x float>, ptr %304, align 4, !dbg !133, !tbaa !141
  %305 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load179.1, <8 x float> %broadcast.splat146, <8 x float> %303), !dbg !133
  %306 = getelementptr inbounds nuw i8, ptr %302, i64 8, !dbg !133
  %wide.load180.1 = load <8 x float>, ptr %306, align 4, !dbg !133, !tbaa !141
  %307 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load180.1, <8 x float> %broadcast.splat148, <8 x float> %305), !dbg !133
  %308 = getelementptr inbounds nuw float, ptr %92, i64 %209, !dbg !133
  %wide.load181.1 = load <8 x float>, ptr %308, align 4, !dbg !133, !tbaa !141
  %309 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load181.1, <8 x float> %broadcast.splat150, <8 x float> %307), !dbg !133
  %310 = getelementptr inbounds nuw i8, ptr %308, i64 4, !dbg !133
  %wide.load182.1 = load <8 x float>, ptr %310, align 4, !dbg !133, !tbaa !141
  %311 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load182.1, <8 x float> %broadcast.splat152, <8 x float> %309), !dbg !133
  %312 = getelementptr inbounds nuw i8, ptr %308, i64 8, !dbg !133
  %wide.load183.1 = load <8 x float>, ptr %312, align 4, !dbg !133, !tbaa !141
  %313 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load183.1, <8 x float> %broadcast.splat154, <8 x float> %311), !dbg !133
  %314 = getelementptr inbounds nuw float, ptr %93, i64 %207, !dbg !133
  %wide.load184.1 = load <8 x float>, ptr %314, align 4, !dbg !133, !tbaa !141
  %315 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load184.1, <8 x float> %broadcast.splat156, <8 x float> %313), !dbg !133
  %316 = getelementptr inbounds nuw i8, ptr %314, i64 4, !dbg !133
  %wide.load185.1 = load <8 x float>, ptr %316, align 4, !dbg !133, !tbaa !141
  %317 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load185.1, <8 x float> %broadcast.splat158, <8 x float> %315), !dbg !133
  %318 = getelementptr inbounds nuw i8, ptr %314, i64 8, !dbg !133
  %wide.load186.1 = load <8 x float>, ptr %318, align 4, !dbg !133, !tbaa !141
  %319 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %wide.load186.1, <8 x float> %broadcast.splat160, <8 x float> %317), !dbg !133
  store <8 x float> %319, ptr %265, align 4, !tbaa !154
    #dbg_value(i64 %208, !150, !DIExpression(), !133)
  %exitcond74.not = icmp eq i64 %208, 16, !dbg !133
  br i1 %exitcond74.not, label %for_end_yy, label %for_begin_xx.preheader, !dbg !133, !prof !146

for_end_yy:                                       ; preds = %for_begin_xx.preheader
  %indvars.iv.next76 = add nuw nsw i64 %indvars.iv75, 1, !dbg !133
    #dbg_value(i64 %indvars.iv.next76, !149, !DIExpression(), !133)
  %exitcond78.not = icmp eq i64 %indvars.iv.next76, 8, !dbg !133
  br i1 %exitcond78.not, label %for_begin_ax2.preheader, label %for_begin_yy.preheader, !dbg !133, !prof !146

for_begin_ax2.preheader:                          ; preds = %for_end_yy, %for_begin_ax2.preheader
  %indvars.iv88 = phi i64 [ %indvars.iv.next89, %for_begin_ax2.preheader ], [ 0, %for_end_yy ]
    #dbg_value(i64 %indvars.iv88, !156, !DIExpression(), !133)
    #dbg_value(i32 0, !157, !DIExpression(), !133)
  %320 = getelementptr inbounds nuw float, ptr %lv1, i64 %indvars.iv88
  %321 = load float, ptr %320, align 4, !tbaa !158
  %322 = insertelement <8 x float> poison, float %321, i64 0, !dbg !133
  %323 = shufflevector <8 x float> %322, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !133
  %324 = shl nuw nsw i64 %indvars.iv88, 8
    #dbg_value(i64 0, !157, !DIExpression(), !133)
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %324, !161, !DIExpression(), !133)
  %325 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %324, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %324, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %326 = load <8 x float>, ptr %325, align 4, !dbg !133, !tbaa !154
  %327 = fadd <8 x float> %323, %326, !dbg !133
  store <8 x float> %327, ptr %325, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %324, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %328 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %324, !dbg !133
  %329 = getelementptr inbounds nuw i8, ptr %328, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %324, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %330 = load <8 x float>, ptr %329, align 4, !dbg !133, !tbaa !154
  %331 = fadd <8 x float> %323, %330, !dbg !133
  store <8 x float> %331, ptr %329, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 1, !157, !DIExpression(), !133)
  %332 = or disjoint i64 %324, 16
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %332, !161, !DIExpression(), !133)
  %333 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %332, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %332, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %334 = load <8 x float>, ptr %333, align 4, !dbg !133, !tbaa !154
  %335 = fadd <8 x float> %323, %334, !dbg !133
  store <8 x float> %335, ptr %333, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %332, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %336 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %332, !dbg !133
  %337 = getelementptr inbounds nuw i8, ptr %336, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %332, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %338 = load <8 x float>, ptr %337, align 4, !dbg !133, !tbaa !154
  %339 = fadd <8 x float> %323, %338, !dbg !133
  store <8 x float> %339, ptr %337, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 2, !157, !DIExpression(), !133)
  %340 = or disjoint i64 %324, 32
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %340, !161, !DIExpression(), !133)
  %341 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %340, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %340, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %342 = load <8 x float>, ptr %341, align 4, !dbg !133, !tbaa !154
  %343 = fadd <8 x float> %323, %342, !dbg !133
  store <8 x float> %343, ptr %341, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %340, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %344 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %340, !dbg !133
  %345 = getelementptr inbounds nuw i8, ptr %344, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %340, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %346 = load <8 x float>, ptr %345, align 4, !dbg !133, !tbaa !154
  %347 = fadd <8 x float> %323, %346, !dbg !133
  store <8 x float> %347, ptr %345, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 3, !157, !DIExpression(), !133)
  %348 = or disjoint i64 %324, 48
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %348, !161, !DIExpression(), !133)
  %349 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %348, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %348, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %350 = load <8 x float>, ptr %349, align 4, !dbg !133, !tbaa !154
  %351 = fadd <8 x float> %323, %350, !dbg !133
  store <8 x float> %351, ptr %349, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %348, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %352 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %348, !dbg !133
  %353 = getelementptr inbounds nuw i8, ptr %352, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %348, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %354 = load <8 x float>, ptr %353, align 4, !dbg !133, !tbaa !154
  %355 = fadd <8 x float> %323, %354, !dbg !133
  store <8 x float> %355, ptr %353, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 4, !157, !DIExpression(), !133)
  %356 = or disjoint i64 %324, 64
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %356, !161, !DIExpression(), !133)
  %357 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %356, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %356, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %358 = load <8 x float>, ptr %357, align 4, !dbg !133, !tbaa !154
  %359 = fadd <8 x float> %323, %358, !dbg !133
  store <8 x float> %359, ptr %357, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %356, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %360 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %356, !dbg !133
  %361 = getelementptr inbounds nuw i8, ptr %360, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %356, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %362 = load <8 x float>, ptr %361, align 4, !dbg !133, !tbaa !154
  %363 = fadd <8 x float> %323, %362, !dbg !133
  store <8 x float> %363, ptr %361, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 5, !157, !DIExpression(), !133)
  %364 = or disjoint i64 %324, 80
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %364, !161, !DIExpression(), !133)
  %365 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %364, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %364, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %366 = load <8 x float>, ptr %365, align 4, !dbg !133, !tbaa !154
  %367 = fadd <8 x float> %323, %366, !dbg !133
  store <8 x float> %367, ptr %365, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %364, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %368 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %364, !dbg !133
  %369 = getelementptr inbounds nuw i8, ptr %368, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %364, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %370 = load <8 x float>, ptr %369, align 4, !dbg !133, !tbaa !154
  %371 = fadd <8 x float> %323, %370, !dbg !133
  store <8 x float> %371, ptr %369, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 6, !157, !DIExpression(), !133)
  %372 = or disjoint i64 %324, 96
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %372, !161, !DIExpression(), !133)
  %373 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %372, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %372, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %374 = load <8 x float>, ptr %373, align 4, !dbg !133, !tbaa !154
  %375 = fadd <8 x float> %323, %374, !dbg !133
  store <8 x float> %375, ptr %373, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %372, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %376 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %372, !dbg !133
  %377 = getelementptr inbounds nuw i8, ptr %376, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %372, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %378 = load <8 x float>, ptr %377, align 4, !dbg !133, !tbaa !154
  %379 = fadd <8 x float> %323, %378, !dbg !133
  store <8 x float> %379, ptr %377, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 7, !157, !DIExpression(), !133)
  %380 = or disjoint i64 %324, 112
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %380, !161, !DIExpression(), !133)
  %381 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %380, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %380, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %382 = load <8 x float>, ptr %381, align 4, !dbg !133, !tbaa !154
  %383 = fadd <8 x float> %323, %382, !dbg !133
  store <8 x float> %383, ptr %381, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %380, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %384 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %380, !dbg !133
  %385 = getelementptr inbounds nuw i8, ptr %384, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %380, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %386 = load <8 x float>, ptr %385, align 4, !dbg !133, !tbaa !154
  %387 = fadd <8 x float> %323, %386, !dbg !133
  store <8 x float> %387, ptr %385, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 8, !157, !DIExpression(), !133)
  %388 = or disjoint i64 %324, 128
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %388, !161, !DIExpression(), !133)
  %389 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %388, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %388, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %390 = load <8 x float>, ptr %389, align 4, !dbg !133, !tbaa !154
  %391 = fadd <8 x float> %323, %390, !dbg !133
  store <8 x float> %391, ptr %389, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %388, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %392 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %388, !dbg !133
  %393 = getelementptr inbounds nuw i8, ptr %392, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %388, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %394 = load <8 x float>, ptr %393, align 4, !dbg !133, !tbaa !154
  %395 = fadd <8 x float> %323, %394, !dbg !133
  store <8 x float> %395, ptr %393, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 9, !157, !DIExpression(), !133)
  %396 = or disjoint i64 %324, 144
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %396, !161, !DIExpression(), !133)
  %397 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %396, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %396, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %398 = load <8 x float>, ptr %397, align 4, !dbg !133, !tbaa !154
  %399 = fadd <8 x float> %323, %398, !dbg !133
  store <8 x float> %399, ptr %397, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %396, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %400 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %396, !dbg !133
  %401 = getelementptr inbounds nuw i8, ptr %400, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %396, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %402 = load <8 x float>, ptr %401, align 4, !dbg !133, !tbaa !154
  %403 = fadd <8 x float> %323, %402, !dbg !133
  store <8 x float> %403, ptr %401, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 10, !157, !DIExpression(), !133)
  %404 = or disjoint i64 %324, 160
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %404, !161, !DIExpression(), !133)
  %405 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %404, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %404, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %406 = load <8 x float>, ptr %405, align 4, !dbg !133, !tbaa !154
  %407 = fadd <8 x float> %323, %406, !dbg !133
  store <8 x float> %407, ptr %405, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %404, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %408 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %404, !dbg !133
  %409 = getelementptr inbounds nuw i8, ptr %408, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %404, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %410 = load <8 x float>, ptr %409, align 4, !dbg !133, !tbaa !154
  %411 = fadd <8 x float> %323, %410, !dbg !133
  store <8 x float> %411, ptr %409, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 11, !157, !DIExpression(), !133)
  %412 = or disjoint i64 %324, 176
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %412, !161, !DIExpression(), !133)
  %413 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %412, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %412, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %414 = load <8 x float>, ptr %413, align 4, !dbg !133, !tbaa !154
  %415 = fadd <8 x float> %323, %414, !dbg !133
  store <8 x float> %415, ptr %413, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %412, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %416 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %412, !dbg !133
  %417 = getelementptr inbounds nuw i8, ptr %416, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %412, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %418 = load <8 x float>, ptr %417, align 4, !dbg !133, !tbaa !154
  %419 = fadd <8 x float> %323, %418, !dbg !133
  store <8 x float> %419, ptr %417, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 12, !157, !DIExpression(), !133)
  %420 = or disjoint i64 %324, 192
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %420, !161, !DIExpression(), !133)
  %421 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %420, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %420, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %422 = load <8 x float>, ptr %421, align 4, !dbg !133, !tbaa !154
  %423 = fadd <8 x float> %323, %422, !dbg !133
  store <8 x float> %423, ptr %421, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %420, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %424 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %420, !dbg !133
  %425 = getelementptr inbounds nuw i8, ptr %424, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %420, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %426 = load <8 x float>, ptr %425, align 4, !dbg !133, !tbaa !154
  %427 = fadd <8 x float> %323, %426, !dbg !133
  store <8 x float> %427, ptr %425, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 13, !157, !DIExpression(), !133)
  %428 = or disjoint i64 %324, 208
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %428, !161, !DIExpression(), !133)
  %429 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %428, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %428, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %430 = load <8 x float>, ptr %429, align 4, !dbg !133, !tbaa !154
  %431 = fadd <8 x float> %323, %430, !dbg !133
  store <8 x float> %431, ptr %429, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %428, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %432 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %428, !dbg !133
  %433 = getelementptr inbounds nuw i8, ptr %432, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %428, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %434 = load <8 x float>, ptr %433, align 4, !dbg !133, !tbaa !154
  %435 = fadd <8 x float> %323, %434, !dbg !133
  store <8 x float> %435, ptr %433, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 14, !157, !DIExpression(), !133)
  %436 = or disjoint i64 %324, 224
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %436, !161, !DIExpression(), !133)
  %437 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %436, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %436, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %438 = load <8 x float>, ptr %437, align 4, !dbg !133, !tbaa !154
  %439 = fadd <8 x float> %323, %438, !dbg !133
  store <8 x float> %439, ptr %437, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %436, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %440 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %436, !dbg !133
  %441 = getelementptr inbounds nuw i8, ptr %440, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %436, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %442 = load <8 x float>, ptr %441, align 4, !dbg !133, !tbaa !154
  %443 = fadd <8 x float> %323, %442, !dbg !133
  store <8 x float> %443, ptr %441, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 15, !157, !DIExpression(), !133)
  %444 = or disjoint i64 %324, 240
    #dbg_value(i64 0, !160, !DIExpression(), !133)
    #dbg_value(i64 %444, !161, !DIExpression(), !133)
  %445 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %444, !dbg !133
    #dbg_value(i64 7, !160, !DIExpression(), !133)
    #dbg_value(i64 %444, !161, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %446 = load <8 x float>, ptr %445, align 4, !dbg !133, !tbaa !154
  %447 = fadd <8 x float> %323, %446, !dbg !133
  store <8 x float> %447, ptr %445, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 8, !160, !DIExpression(), !133)
    #dbg_value(i64 %444, !161, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value), !133)
  %448 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %444, !dbg !133
  %449 = getelementptr inbounds nuw i8, ptr %448, i64 32, !dbg !133
    #dbg_value(i64 15, !160, !DIExpression(), !133)
    #dbg_value(i64 %444, !161, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %450 = load <8 x float>, ptr %449, align 4, !dbg !133, !tbaa !154
  %451 = fadd <8 x float> %323, %450, !dbg !133
  store <8 x float> %451, ptr %449, align 4, !dbg !133, !tbaa !154
    #dbg_value(i64 16, !160, !DIExpression(), !133)
    #dbg_value(i64 16, !157, !DIExpression(), !133)
  %indvars.iv.next89 = add nuw nsw i64 %indvars.iv88, 1, !dbg !133
    #dbg_value(i64 %indvars.iv.next89, !156, !DIExpression(), !133)
  %exitcond91.not = icmp eq i64 %indvars.iv.next89, 8, !dbg !133
  br i1 %exitcond91.not, label %for_begin_i213.preheader, label %for_begin_ax2.preheader, !dbg !133, !prof !146

for_begin_i213.preheader:                         ; preds = %for_begin_ax2.preheader, %for_begin_i213.preheader
  %indvars.iv101 = phi i64 [ %indvars.iv.next102, %for_begin_i213.preheader ], [ 0, %for_begin_ax2.preheader ]
    #dbg_value(i64 %indvars.iv101, !143, !DIExpression(), !133)
    #dbg_value(i32 0, !139, !DIExpression(), !133)
  %452 = shl nuw nsw i64 %indvars.iv101, 8
    #dbg_value(i64 0, !139, !DIExpression(), !133)
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %452, !162, !DIExpression(), !133)
  %453 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %452, !dbg !133
  %454 = getelementptr inbounds nuw float, ptr %compute, i64 %452, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %452, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %455 = load <8 x float>, ptr %453, align 4, !dbg !133, !tbaa !154
  %456 = fcmp ogt <8 x float> %455, zeroinitializer, !dbg !133
  %457 = select <8 x i1> %456, <8 x float> %455, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %457, ptr %454, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %458 = or disjoint i64 %452, 8, !dbg !133
    #dbg_value(i64 %458, !162, !DIExpression(), !133)
  %459 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %458, !dbg !133
  %460 = getelementptr inbounds nuw float, ptr %compute, i64 %458, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %452, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %461 = load <8 x float>, ptr %459, align 4, !dbg !133, !tbaa !154
  %462 = fcmp ogt <8 x float> %461, zeroinitializer, !dbg !133
  %463 = select <8 x i1> %462, <8 x float> %461, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %463, ptr %460, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 1, !139, !DIExpression(), !133)
  %464 = or disjoint i64 %452, 16
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %464, !162, !DIExpression(), !133)
  %465 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %464, !dbg !133
  %466 = getelementptr inbounds nuw float, ptr %compute, i64 %464, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %464, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %467 = load <8 x float>, ptr %465, align 4, !dbg !133, !tbaa !154
  %468 = fcmp ogt <8 x float> %467, zeroinitializer, !dbg !133
  %469 = select <8 x i1> %468, <8 x float> %467, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %469, ptr %466, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %470 = or disjoint i64 %452, 24, !dbg !133
    #dbg_value(i64 %470, !162, !DIExpression(), !133)
  %471 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %470, !dbg !133
  %472 = getelementptr inbounds nuw float, ptr %compute, i64 %470, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %464, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %473 = load <8 x float>, ptr %471, align 4, !dbg !133, !tbaa !154
  %474 = fcmp ogt <8 x float> %473, zeroinitializer, !dbg !133
  %475 = select <8 x i1> %474, <8 x float> %473, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %475, ptr %472, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 2, !139, !DIExpression(), !133)
  %476 = or disjoint i64 %452, 32
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %476, !162, !DIExpression(), !133)
  %477 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %476, !dbg !133
  %478 = getelementptr inbounds nuw float, ptr %compute, i64 %476, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %476, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %479 = load <8 x float>, ptr %477, align 4, !dbg !133, !tbaa !154
  %480 = fcmp ogt <8 x float> %479, zeroinitializer, !dbg !133
  %481 = select <8 x i1> %480, <8 x float> %479, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %481, ptr %478, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %482 = or disjoint i64 %452, 40, !dbg !133
    #dbg_value(i64 %482, !162, !DIExpression(), !133)
  %483 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %482, !dbg !133
  %484 = getelementptr inbounds nuw float, ptr %compute, i64 %482, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %476, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %485 = load <8 x float>, ptr %483, align 4, !dbg !133, !tbaa !154
  %486 = fcmp ogt <8 x float> %485, zeroinitializer, !dbg !133
  %487 = select <8 x i1> %486, <8 x float> %485, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %487, ptr %484, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 3, !139, !DIExpression(), !133)
  %488 = or disjoint i64 %452, 48
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %488, !162, !DIExpression(), !133)
  %489 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %488, !dbg !133
  %490 = getelementptr inbounds nuw float, ptr %compute, i64 %488, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %488, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %491 = load <8 x float>, ptr %489, align 4, !dbg !133, !tbaa !154
  %492 = fcmp ogt <8 x float> %491, zeroinitializer, !dbg !133
  %493 = select <8 x i1> %492, <8 x float> %491, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %493, ptr %490, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %494 = or disjoint i64 %452, 56, !dbg !133
    #dbg_value(i64 %494, !162, !DIExpression(), !133)
  %495 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %494, !dbg !133
  %496 = getelementptr inbounds nuw float, ptr %compute, i64 %494, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %488, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %497 = load <8 x float>, ptr %495, align 4, !dbg !133, !tbaa !154
  %498 = fcmp ogt <8 x float> %497, zeroinitializer, !dbg !133
  %499 = select <8 x i1> %498, <8 x float> %497, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %499, ptr %496, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 4, !139, !DIExpression(), !133)
  %500 = or disjoint i64 %452, 64
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %500, !162, !DIExpression(), !133)
  %501 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %500, !dbg !133
  %502 = getelementptr inbounds nuw float, ptr %compute, i64 %500, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %500, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %503 = load <8 x float>, ptr %501, align 4, !dbg !133, !tbaa !154
  %504 = fcmp ogt <8 x float> %503, zeroinitializer, !dbg !133
  %505 = select <8 x i1> %504, <8 x float> %503, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %505, ptr %502, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %506 = or disjoint i64 %452, 72, !dbg !133
    #dbg_value(i64 %506, !162, !DIExpression(), !133)
  %507 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %506, !dbg !133
  %508 = getelementptr inbounds nuw float, ptr %compute, i64 %506, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %500, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %509 = load <8 x float>, ptr %507, align 4, !dbg !133, !tbaa !154
  %510 = fcmp ogt <8 x float> %509, zeroinitializer, !dbg !133
  %511 = select <8 x i1> %510, <8 x float> %509, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %511, ptr %508, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 5, !139, !DIExpression(), !133)
  %512 = or disjoint i64 %452, 80
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %512, !162, !DIExpression(), !133)
  %513 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %512, !dbg !133
  %514 = getelementptr inbounds nuw float, ptr %compute, i64 %512, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %512, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %515 = load <8 x float>, ptr %513, align 4, !dbg !133, !tbaa !154
  %516 = fcmp ogt <8 x float> %515, zeroinitializer, !dbg !133
  %517 = select <8 x i1> %516, <8 x float> %515, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %517, ptr %514, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %518 = or disjoint i64 %452, 88, !dbg !133
    #dbg_value(i64 %518, !162, !DIExpression(), !133)
  %519 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %518, !dbg !133
  %520 = getelementptr inbounds nuw float, ptr %compute, i64 %518, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %512, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %521 = load <8 x float>, ptr %519, align 4, !dbg !133, !tbaa !154
  %522 = fcmp ogt <8 x float> %521, zeroinitializer, !dbg !133
  %523 = select <8 x i1> %522, <8 x float> %521, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %523, ptr %520, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 6, !139, !DIExpression(), !133)
  %524 = or disjoint i64 %452, 96
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %524, !162, !DIExpression(), !133)
  %525 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %524, !dbg !133
  %526 = getelementptr inbounds nuw float, ptr %compute, i64 %524, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %524, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %527 = load <8 x float>, ptr %525, align 4, !dbg !133, !tbaa !154
  %528 = fcmp ogt <8 x float> %527, zeroinitializer, !dbg !133
  %529 = select <8 x i1> %528, <8 x float> %527, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %529, ptr %526, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %530 = or disjoint i64 %452, 104, !dbg !133
    #dbg_value(i64 %530, !162, !DIExpression(), !133)
  %531 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %530, !dbg !133
  %532 = getelementptr inbounds nuw float, ptr %compute, i64 %530, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %524, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %533 = load <8 x float>, ptr %531, align 4, !dbg !133, !tbaa !154
  %534 = fcmp ogt <8 x float> %533, zeroinitializer, !dbg !133
  %535 = select <8 x i1> %534, <8 x float> %533, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %535, ptr %532, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 7, !139, !DIExpression(), !133)
  %536 = or disjoint i64 %452, 112
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %536, !162, !DIExpression(), !133)
  %537 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %536, !dbg !133
  %538 = getelementptr inbounds nuw float, ptr %compute, i64 %536, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %536, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %539 = load <8 x float>, ptr %537, align 4, !dbg !133, !tbaa !154
  %540 = fcmp ogt <8 x float> %539, zeroinitializer, !dbg !133
  %541 = select <8 x i1> %540, <8 x float> %539, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %541, ptr %538, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %542 = or disjoint i64 %452, 120, !dbg !133
    #dbg_value(i64 %542, !162, !DIExpression(), !133)
  %543 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %542, !dbg !133
  %544 = getelementptr inbounds nuw float, ptr %compute, i64 %542, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %536, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %545 = load <8 x float>, ptr %543, align 4, !dbg !133, !tbaa !154
  %546 = fcmp ogt <8 x float> %545, zeroinitializer, !dbg !133
  %547 = select <8 x i1> %546, <8 x float> %545, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %547, ptr %544, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 8, !139, !DIExpression(), !133)
  %548 = or disjoint i64 %452, 128
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %548, !162, !DIExpression(), !133)
  %549 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %548, !dbg !133
  %550 = getelementptr inbounds nuw float, ptr %compute, i64 %548, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %548, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %551 = load <8 x float>, ptr %549, align 4, !dbg !133, !tbaa !154
  %552 = fcmp ogt <8 x float> %551, zeroinitializer, !dbg !133
  %553 = select <8 x i1> %552, <8 x float> %551, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %553, ptr %550, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %554 = or disjoint i64 %452, 136, !dbg !133
    #dbg_value(i64 %554, !162, !DIExpression(), !133)
  %555 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %554, !dbg !133
  %556 = getelementptr inbounds nuw float, ptr %compute, i64 %554, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %548, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %557 = load <8 x float>, ptr %555, align 4, !dbg !133, !tbaa !154
  %558 = fcmp ogt <8 x float> %557, zeroinitializer, !dbg !133
  %559 = select <8 x i1> %558, <8 x float> %557, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %559, ptr %556, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 9, !139, !DIExpression(), !133)
  %560 = or disjoint i64 %452, 144
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %560, !162, !DIExpression(), !133)
  %561 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %560, !dbg !133
  %562 = getelementptr inbounds nuw float, ptr %compute, i64 %560, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %560, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %563 = load <8 x float>, ptr %561, align 4, !dbg !133, !tbaa !154
  %564 = fcmp ogt <8 x float> %563, zeroinitializer, !dbg !133
  %565 = select <8 x i1> %564, <8 x float> %563, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %565, ptr %562, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %566 = or disjoint i64 %452, 152, !dbg !133
    #dbg_value(i64 %566, !162, !DIExpression(), !133)
  %567 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %566, !dbg !133
  %568 = getelementptr inbounds nuw float, ptr %compute, i64 %566, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %560, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %569 = load <8 x float>, ptr %567, align 4, !dbg !133, !tbaa !154
  %570 = fcmp ogt <8 x float> %569, zeroinitializer, !dbg !133
  %571 = select <8 x i1> %570, <8 x float> %569, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %571, ptr %568, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 10, !139, !DIExpression(), !133)
  %572 = or disjoint i64 %452, 160
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %572, !162, !DIExpression(), !133)
  %573 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %572, !dbg !133
  %574 = getelementptr inbounds nuw float, ptr %compute, i64 %572, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %572, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %575 = load <8 x float>, ptr %573, align 4, !dbg !133, !tbaa !154
  %576 = fcmp ogt <8 x float> %575, zeroinitializer, !dbg !133
  %577 = select <8 x i1> %576, <8 x float> %575, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %577, ptr %574, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %578 = or disjoint i64 %452, 168, !dbg !133
    #dbg_value(i64 %578, !162, !DIExpression(), !133)
  %579 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %578, !dbg !133
  %580 = getelementptr inbounds nuw float, ptr %compute, i64 %578, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %572, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %581 = load <8 x float>, ptr %579, align 4, !dbg !133, !tbaa !154
  %582 = fcmp ogt <8 x float> %581, zeroinitializer, !dbg !133
  %583 = select <8 x i1> %582, <8 x float> %581, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %583, ptr %580, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 11, !139, !DIExpression(), !133)
  %584 = or disjoint i64 %452, 176
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %584, !162, !DIExpression(), !133)
  %585 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %584, !dbg !133
  %586 = getelementptr inbounds nuw float, ptr %compute, i64 %584, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %584, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %587 = load <8 x float>, ptr %585, align 4, !dbg !133, !tbaa !154
  %588 = fcmp ogt <8 x float> %587, zeroinitializer, !dbg !133
  %589 = select <8 x i1> %588, <8 x float> %587, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %589, ptr %586, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %590 = or disjoint i64 %452, 184, !dbg !133
    #dbg_value(i64 %590, !162, !DIExpression(), !133)
  %591 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %590, !dbg !133
  %592 = getelementptr inbounds nuw float, ptr %compute, i64 %590, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %584, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %593 = load <8 x float>, ptr %591, align 4, !dbg !133, !tbaa !154
  %594 = fcmp ogt <8 x float> %593, zeroinitializer, !dbg !133
  %595 = select <8 x i1> %594, <8 x float> %593, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %595, ptr %592, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 12, !139, !DIExpression(), !133)
  %596 = or disjoint i64 %452, 192
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %596, !162, !DIExpression(), !133)
  %597 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %596, !dbg !133
  %598 = getelementptr inbounds nuw float, ptr %compute, i64 %596, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %596, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %599 = load <8 x float>, ptr %597, align 4, !dbg !133, !tbaa !154
  %600 = fcmp ogt <8 x float> %599, zeroinitializer, !dbg !133
  %601 = select <8 x i1> %600, <8 x float> %599, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %601, ptr %598, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %602 = or disjoint i64 %452, 200, !dbg !133
    #dbg_value(i64 %602, !162, !DIExpression(), !133)
  %603 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %602, !dbg !133
  %604 = getelementptr inbounds nuw float, ptr %compute, i64 %602, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %596, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %605 = load <8 x float>, ptr %603, align 4, !dbg !133, !tbaa !154
  %606 = fcmp ogt <8 x float> %605, zeroinitializer, !dbg !133
  %607 = select <8 x i1> %606, <8 x float> %605, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %607, ptr %604, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 13, !139, !DIExpression(), !133)
  %608 = or disjoint i64 %452, 208
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %608, !162, !DIExpression(), !133)
  %609 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %608, !dbg !133
  %610 = getelementptr inbounds nuw float, ptr %compute, i64 %608, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %608, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %611 = load <8 x float>, ptr %609, align 4, !dbg !133, !tbaa !154
  %612 = fcmp ogt <8 x float> %611, zeroinitializer, !dbg !133
  %613 = select <8 x i1> %612, <8 x float> %611, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %613, ptr %610, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %614 = or disjoint i64 %452, 216, !dbg !133
    #dbg_value(i64 %614, !162, !DIExpression(), !133)
  %615 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %614, !dbg !133
  %616 = getelementptr inbounds nuw float, ptr %compute, i64 %614, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %608, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %617 = load <8 x float>, ptr %615, align 4, !dbg !133, !tbaa !154
  %618 = fcmp ogt <8 x float> %617, zeroinitializer, !dbg !133
  %619 = select <8 x i1> %618, <8 x float> %617, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %619, ptr %616, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 14, !139, !DIExpression(), !133)
  %620 = or disjoint i64 %452, 224
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %620, !162, !DIExpression(), !133)
  %621 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %620, !dbg !133
  %622 = getelementptr inbounds nuw float, ptr %compute, i64 %620, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %620, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %623 = load <8 x float>, ptr %621, align 4, !dbg !133, !tbaa !154
  %624 = fcmp ogt <8 x float> %623, zeroinitializer, !dbg !133
  %625 = select <8 x i1> %624, <8 x float> %623, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %625, ptr %622, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %626 = or disjoint i64 %452, 232, !dbg !133
    #dbg_value(i64 %626, !162, !DIExpression(), !133)
  %627 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %626, !dbg !133
  %628 = getelementptr inbounds nuw float, ptr %compute, i64 %626, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %620, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %629 = load <8 x float>, ptr %627, align 4, !dbg !133, !tbaa !154
  %630 = fcmp ogt <8 x float> %629, zeroinitializer, !dbg !133
  %631 = select <8 x i1> %630, <8 x float> %629, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %631, ptr %628, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 15, !139, !DIExpression(), !133)
  %632 = or disjoint i64 %452, 240
    #dbg_value(i64 0, !140, !DIExpression(), !133)
    #dbg_value(i64 %632, !162, !DIExpression(), !133)
  %633 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %632, !dbg !133
  %634 = getelementptr inbounds nuw float, ptr %compute, i64 %632, !dbg !133
    #dbg_value(i64 7, !140, !DIExpression(), !133)
    #dbg_value(i64 %632, !162, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !133)
  %635 = load <8 x float>, ptr %633, align 4, !dbg !133, !tbaa !154
  %636 = fcmp ogt <8 x float> %635, zeroinitializer, !dbg !133
  %637 = select <8 x i1> %636, <8 x float> %635, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %637, ptr %634, align 64, !dbg !133, !tbaa !163
    #dbg_value(i64 8, !140, !DIExpression(), !133)
  %638 = or disjoint i64 %452, 248, !dbg !133
    #dbg_value(i64 %638, !162, !DIExpression(), !133)
  %639 = getelementptr inbounds nuw float, ptr %conv2d_nchw, i64 %638, !dbg !133
  %640 = getelementptr inbounds nuw float, ptr %compute, i64 %638, !dbg !133
    #dbg_value(i64 15, !140, !DIExpression(), !133)
    #dbg_value(i64 %632, !162, !DIExpression(DW_OP_constu, 15, DW_OP_or, DW_OP_stack_value), !133)
  %641 = load <8 x float>, ptr %639, align 4, !dbg !133, !tbaa !154
  %642 = fcmp ogt <8 x float> %641, zeroinitializer, !dbg !133
  %643 = select <8 x i1> %642, <8 x float> %641, <8 x float> zeroinitializer, !dbg !133
  store <8 x float> %643, ptr %640, align 32, !dbg !133, !tbaa !163
    #dbg_value(i64 16, !140, !DIExpression(), !133)
    #dbg_value(i64 16, !139, !DIExpression(), !133)
  %indvars.iv.next102 = add nuw nsw i64 %indvars.iv101, 1, !dbg !133
    #dbg_value(i64 %indvars.iv.next102, !143, !DIExpression(), !133)
  %exitcond104.not = icmp eq i64 %indvars.iv.next102, 8, !dbg !133
  br i1 %exitcond104.not, label %for_end_i110, label %for_begin_i213.preheader, !dbg !133, !prof !146

for_end_i110:                                     ; preds = %for_begin_i213.preheader
  %644 = load ptr, ptr @__TVMBackendFreeWorkspace, align 8, !dbg !133, !tbaa !134
  %645 = tail call i32 %644(i32 1, i32 %dev_id, ptr nonnull %conv2d_nchw), !dbg !133
  %.not = icmp eq i32 %645, 0, !dbg !133
  br i1 %.not, label %if_end24, label %common.ret, !dbg !133, !prof !17

if_end24:                                         ; preds = %for_end_i110
  %646 = load ptr, ptr @__TVMBackendFreeWorkspace, align 8, !dbg !133, !tbaa !134
  %647 = tail call i32 %646(i32 1, i32 %dev_id, ptr nonnull %pad_temp), !dbg !133
  %.not29 = icmp ne i32 %647, 0, !dbg !133
  %. = sext i1 %.not29 to i32, !dbg !133
  br label %common.ret, !dbg !133
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite, errnomem: write)
define internal fastcc void @fused_matmul_add1_gelu_compute_(ptr noalias readonly align 64 captures(none) %lv4, ptr noalias readonly align 64 captures(none) %lv5, ptr noalias readonly align 64 captures(none) %p_fc_bias, ptr noalias writeonly align 64 captures(none) initializes((0, 16)) %T_multiply) unnamed_addr #4 !dbg !165 {
entry:
    #dbg_value(ptr %lv4, !169, !DIExpression(), !173)
    #dbg_value(ptr %lv5, !170, !DIExpression(), !173)
    #dbg_value(ptr %p_fc_bias, !171, !DIExpression(), !173)
    #dbg_value(ptr %T_multiply, !172, !DIExpression(), !173)
    #dbg_value(i32 0, !174, !DIExpression(), !173)
    #dbg_value(i64 0, !174, !DIExpression(), !173)
    #dbg_value(i32 0, !175, !DIExpression(), !173)
    #dbg_value(i64 0, !175, !DIExpression(), !173)
  %0 = load float, ptr %lv4, align 64, !dbg !173, !tbaa !176
    #dbg_value(i64 1, !175, !DIExpression(), !173)
  %1 = getelementptr inbounds nuw i8, ptr %lv4, i64 4, !dbg !173
  %2 = load float, ptr %1, align 4, !dbg !173, !tbaa !176
  %3 = getelementptr inbounds nuw i8, ptr %lv5, i64 16, !dbg !173
    #dbg_value(i64 2, !175, !DIExpression(), !173)
  %4 = getelementptr inbounds nuw i8, ptr %lv4, i64 8, !dbg !173
  %5 = load float, ptr %4, align 8, !dbg !173, !tbaa !176
  %6 = getelementptr inbounds nuw i8, ptr %lv5, i64 32, !dbg !173
    #dbg_value(i64 3, !175, !DIExpression(), !173)
  %7 = getelementptr inbounds nuw i8, ptr %lv4, i64 12, !dbg !173
  %8 = load float, ptr %7, align 4, !dbg !173, !tbaa !176
  %9 = getelementptr inbounds nuw i8, ptr %lv5, i64 48, !dbg !173
    #dbg_value(i64 4, !175, !DIExpression(), !173)
  %10 = getelementptr inbounds nuw i8, ptr %lv4, i64 16, !dbg !173
  %11 = load float, ptr %10, align 16, !dbg !173, !tbaa !176
  %12 = getelementptr inbounds nuw i8, ptr %lv5, i64 64, !dbg !173
    #dbg_value(i64 5, !175, !DIExpression(), !173)
  %13 = getelementptr inbounds nuw i8, ptr %lv4, i64 20, !dbg !173
  %14 = load float, ptr %13, align 4, !dbg !173, !tbaa !176
  %15 = getelementptr inbounds nuw i8, ptr %lv5, i64 80, !dbg !173
    #dbg_value(i64 6, !175, !DIExpression(), !173)
  %16 = getelementptr inbounds nuw i8, ptr %lv4, i64 24, !dbg !173
  %17 = load float, ptr %16, align 8, !dbg !173, !tbaa !176
  %18 = getelementptr inbounds nuw i8, ptr %lv5, i64 96, !dbg !173
    #dbg_value(i64 7, !175, !DIExpression(), !173)
  %19 = getelementptr inbounds nuw i8, ptr %lv4, i64 28, !dbg !173
  %20 = load float, ptr %19, align 4, !dbg !173, !tbaa !176
  %21 = getelementptr inbounds nuw i8, ptr %lv5, i64 112, !dbg !173
    #dbg_value(i64 8, !175, !DIExpression(), !173)
    #dbg_value(float poison, !178, !DIExpression(), !173)
    #dbg_value(i64 1, !174, !DIExpression(), !173)
    #dbg_value(i32 0, !175, !DIExpression(), !173)
    #dbg_value(i64 0, !175, !DIExpression(), !173)
    #dbg_value(i64 1, !175, !DIExpression(), !173)
    #dbg_value(i64 2, !175, !DIExpression(), !173)
    #dbg_value(i64 3, !175, !DIExpression(), !173)
    #dbg_value(i64 4, !175, !DIExpression(), !173)
    #dbg_value(i64 5, !175, !DIExpression(), !173)
    #dbg_value(i64 6, !175, !DIExpression(), !173)
    #dbg_value(i64 7, !175, !DIExpression(), !173)
    #dbg_value(i64 8, !175, !DIExpression(), !173)
    #dbg_value(i64 2, !174, !DIExpression(), !173)
    #dbg_value(i32 0, !175, !DIExpression(), !173)
    #dbg_value(i64 0, !175, !DIExpression(), !173)
    #dbg_value(i64 1, !175, !DIExpression(), !173)
    #dbg_value(i64 2, !175, !DIExpression(), !173)
    #dbg_value(i64 3, !175, !DIExpression(), !173)
    #dbg_value(i64 4, !175, !DIExpression(), !173)
    #dbg_value(i64 5, !175, !DIExpression(), !173)
    #dbg_value(i64 6, !175, !DIExpression(), !173)
    #dbg_value(i64 7, !175, !DIExpression(), !173)
    #dbg_value(i64 8, !175, !DIExpression(), !173)
    #dbg_value(i64 3, !174, !DIExpression(), !173)
    #dbg_value(i32 0, !175, !DIExpression(), !173)
    #dbg_value(i64 0, !175, !DIExpression(), !173)
    #dbg_value(i64 1, !175, !DIExpression(), !173)
    #dbg_value(i64 2, !175, !DIExpression(), !173)
    #dbg_value(i64 3, !175, !DIExpression(), !173)
    #dbg_value(i64 4, !175, !DIExpression(), !173)
    #dbg_value(i64 5, !175, !DIExpression(), !173)
    #dbg_value(i64 6, !175, !DIExpression(), !173)
    #dbg_value(i64 7, !175, !DIExpression(), !173)
    #dbg_value(i64 8, !175, !DIExpression(), !173)
    #dbg_value(i64 4, !174, !DIExpression(), !173)
    #dbg_value(i64 0, !179, !DIExpression(), !173)
    #dbg_value(float poison, !178, !DIExpression(), !173)
    #dbg_value(i64 1, !179, !DIExpression(), !173)
    #dbg_value(i64 2, !179, !DIExpression(), !173)
    #dbg_value(i64 3, !179, !DIExpression(), !173)
    #dbg_value(i64 4, !179, !DIExpression(), !173)
    #dbg_value(i64 0, !179, !DIExpression(), !173)
    #dbg_value(float %57, !180, !DIExpression(), !173)
    #dbg_value(i64 1, !179, !DIExpression(), !173)
    #dbg_value(i64 2, !179, !DIExpression(), !173)
    #dbg_value(i64 3, !179, !DIExpression(), !173)
    #dbg_value(i64 4, !179, !DIExpression(), !173)
    #dbg_value(i64 0, !174, !DIExpression(), !173)
    #dbg_value(float %64, !180, !DIExpression(), !173)
    #dbg_value(i64 1, !174, !DIExpression(), !173)
    #dbg_value(i64 2, !174, !DIExpression(), !173)
    #dbg_value(i64 3, !174, !DIExpression(), !173)
    #dbg_value(i64 4, !174, !DIExpression(), !173)
    #dbg_value(i64 0, !179, !DIExpression(), !173)
    #dbg_value(float poison, !180, !DIExpression(), !173)
    #dbg_value(i64 1, !179, !DIExpression(), !173)
    #dbg_value(i64 2, !179, !DIExpression(), !173)
    #dbg_value(i64 3, !179, !DIExpression(), !173)
    #dbg_value(i64 4, !179, !DIExpression(), !173)
    #dbg_value(i64 0, !179, !DIExpression(), !173)
    #dbg_value(float poison, !180, !DIExpression(), !173)
    #dbg_value(i64 1, !179, !DIExpression(), !173)
    #dbg_value(i64 2, !179, !DIExpression(), !173)
    #dbg_value(i64 3, !179, !DIExpression(), !173)
    #dbg_value(i64 4, !179, !DIExpression(), !173)
    #dbg_value(i64 0, !179, !DIExpression(), !173)
    #dbg_value(i64 1, !179, !DIExpression(), !173)
    #dbg_value(i64 2, !179, !DIExpression(), !173)
    #dbg_value(i64 3, !179, !DIExpression(), !173)
  %22 = load <4 x float>, ptr %lv5, align 64, !dbg !173, !tbaa !181
  %23 = insertelement <4 x float> poison, float %0, i64 0, !dbg !173
  %24 = shufflevector <4 x float> %23, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !173
  %25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %24, <4 x float> %22, <4 x float> zeroinitializer), !dbg !173
  %26 = load <4 x float>, ptr %3, align 16, !dbg !173, !tbaa !181
  %27 = insertelement <4 x float> poison, float %2, i64 0, !dbg !173
  %28 = shufflevector <4 x float> %27, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !173
  %29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %28, <4 x float> %26, <4 x float> %25), !dbg !173
  %30 = load <4 x float>, ptr %6, align 32, !dbg !173, !tbaa !181
  %31 = insertelement <4 x float> poison, float %5, i64 0, !dbg !173
  %32 = shufflevector <4 x float> %31, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !173
  %33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %32, <4 x float> %30, <4 x float> %29), !dbg !173
  %34 = load <4 x float>, ptr %9, align 16, !dbg !173, !tbaa !181
  %35 = insertelement <4 x float> poison, float %8, i64 0, !dbg !173
  %36 = shufflevector <4 x float> %35, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !173
  %37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %36, <4 x float> %34, <4 x float> %33), !dbg !173
  %38 = load <4 x float>, ptr %12, align 64, !dbg !173, !tbaa !181
  %39 = insertelement <4 x float> poison, float %11, i64 0, !dbg !173
  %40 = shufflevector <4 x float> %39, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !173
  %41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %40, <4 x float> %38, <4 x float> %37), !dbg !173
  %42 = load <4 x float>, ptr %15, align 16, !dbg !173, !tbaa !181
  %43 = insertelement <4 x float> poison, float %14, i64 0, !dbg !173
  %44 = shufflevector <4 x float> %43, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !173
  %45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %44, <4 x float> %42, <4 x float> %41), !dbg !173
  %46 = load <4 x float>, ptr %18, align 32, !dbg !173, !tbaa !181
  %47 = insertelement <4 x float> poison, float %17, i64 0, !dbg !173
  %48 = shufflevector <4 x float> %47, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !173
  %49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %48, <4 x float> %46, <4 x float> %45), !dbg !173
  %50 = load <4 x float>, ptr %21, align 16, !dbg !173, !tbaa !181
  %51 = insertelement <4 x float> poison, float %20, i64 0, !dbg !173
  %52 = shufflevector <4 x float> %51, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !173
  %53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %52, <4 x float> %50, <4 x float> %49), !dbg !173
  %54 = load <4 x float>, ptr %p_fc_bias, align 64, !dbg !173, !tbaa !183
  %55 = fadd <4 x float> %53, %54, !dbg !173
  %56 = extractelement <4 x float> %55, i64 0, !dbg !173
  %57 = fmul float %56, 0x3FE6A09E60000000, !dbg !173
  %58 = extractelement <4 x float> %55, i64 1, !dbg !173
  %59 = fmul float %58, 0x3FE6A09E60000000, !dbg !173
  %60 = extractelement <4 x float> %55, i64 2, !dbg !173
  %61 = fmul float %60, 0x3FE6A09E60000000, !dbg !173
  %62 = extractelement <4 x float> %55, i64 3, !dbg !173
  %63 = fmul float %62, 0x3FE6A09E60000000, !dbg !173
  %64 = tail call float @erff(float %57), !dbg !173
  %65 = tail call float @erff(float %59), !dbg !173
  %66 = tail call float @erff(float %61), !dbg !173
  %67 = tail call float @erff(float %63), !dbg !173
  %68 = insertelement <4 x float> poison, float %64, i64 0, !dbg !173
  %69 = insertelement <4 x float> %68, float %65, i64 1, !dbg !173
  %70 = insertelement <4 x float> %69, float %66, i64 2, !dbg !173
  %71 = insertelement <4 x float> %70, float %67, i64 3, !dbg !173
  %72 = fmul <4 x float> %71, splat (float 5.000000e-01), !dbg !173
  %73 = fadd <4 x float> %72, splat (float 5.000000e-01), !dbg !173
  %74 = fmul <4 x float> %73, %55, !dbg !173
  store <4 x float> %74, ptr %T_multiply, align 64, !dbg !173, !tbaa !185
    #dbg_value(i64 4, !179, !DIExpression(), !173)
  ret void, !dbg !173
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare float @erff(float) local_unnamed_addr #5

; Function Attrs: nofree noinline norecurse nosync nounwind memory(argmem: readwrite)
define internal fastcc void @mean_compute_(ptr noalias readonly align 64 captures(none) %lv3, ptr noalias writeonly align 64 captures(none) %T_divide) unnamed_addr #6 !dbg !187 {
entry:
    #dbg_value(ptr %lv3, !191, !DIExpression(), !193)
    #dbg_value(ptr %T_divide, !192, !DIExpression(), !193)
  %lv3_red6 = alloca [8 x float], align 16, !dbg !193
    #dbg_declare(ptr %lv3_red6, !194, !DIExpression(), !193)
    #dbg_value(i32 0, !195, !DIExpression(), !193)
  br label %for_begin_k3.preheader.peel.next, !dbg !193

for_begin_k3.preheader.peel.next:                 ; preds = %for_end_k2, %entry
  %indvars.iv17 = phi i64 [ 0, %entry ], [ %indvars.iv.next18, %for_end_k2 ]
    #dbg_value(i64 %indvars.iv17, !195, !DIExpression(), !193)
  %0 = shl nuw nsw i64 %indvars.iv17, 8
  %1 = getelementptr inbounds nuw float, ptr %lv3_red6, i64 %indvars.iv17
    #dbg_value(i64 16, !196, !DIExpression(), !193)
    #dbg_value(i64 1, !197, !DIExpression(), !193)
  %2 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !193
  %4 = load float, ptr %3, align 4, !dbg !193, !tbaa !198
  %5 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !193
  %7 = load float, ptr %6, align 8, !dbg !193, !tbaa !198
  %8 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 52, !dbg !193
  %10 = load float, ptr %9, align 4, !dbg !193, !tbaa !198
  %11 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !193
  %13 = load float, ptr %12, align 16, !dbg !193, !tbaa !198
  %14 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 44, !dbg !193
  %16 = load float, ptr %15, align 4, !dbg !193, !tbaa !198
  %17 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 40, !dbg !193
  %19 = load float, ptr %18, align 8, !dbg !193, !tbaa !198
  %20 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 36, !dbg !193
  %22 = load float, ptr %21, align 4, !dbg !193, !tbaa !198
  %23 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 32, !dbg !193
  %25 = load float, ptr %24, align 32, !dbg !193, !tbaa !198
  %26 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 28, !dbg !193
  %28 = load float, ptr %27, align 4, !dbg !193, !tbaa !198
  %29 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 24, !dbg !193
  %31 = load float, ptr %30, align 8, !dbg !193, !tbaa !198
  %32 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 20, !dbg !193
  %34 = load float, ptr %33, align 4, !dbg !193, !tbaa !198
  %35 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 16, !dbg !193
  %37 = load float, ptr %36, align 16, !dbg !193, !tbaa !198
  %38 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 12, !dbg !193
  %40 = load float, ptr %39, align 4, !dbg !193, !tbaa !198
  %41 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 8, !dbg !193
  %43 = load float, ptr %42, align 8, !dbg !193, !tbaa !198
  %44 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 4, !dbg !193
  %46 = load float, ptr %45, align 4, !dbg !193, !tbaa !198
  %47 = getelementptr inbounds nuw float, ptr %lv3, i64 %0, !dbg !193
  %48 = load float, ptr %47, align 64, !dbg !193, !tbaa !198
  %49 = fadd float %48, 0.000000e+00, !dbg !193
  %50 = fadd float %46, %49, !dbg !193
  %51 = fadd float %43, %50, !dbg !193
  %52 = fadd float %40, %51, !dbg !193
  %53 = fadd float %37, %52, !dbg !193
  %54 = fadd float %34, %53, !dbg !193
  %55 = fadd float %31, %54, !dbg !193
  %56 = fadd float %28, %55, !dbg !193
  %57 = fadd float %25, %56, !dbg !193
  %58 = fadd float %22, %57, !dbg !193
  %59 = fadd float %19, %58, !dbg !193
  %60 = fadd float %16, %59, !dbg !193
  %61 = fadd float %13, %60, !dbg !193
  %62 = fadd float %10, %61, !dbg !193
  %63 = fadd float %7, %62, !dbg !193
  %64 = fadd float %4, %63, !dbg !193
  br label %for_begin_k3.preheader, !dbg !193

for_begin_k3.preheader:                           ; preds = %for_begin_k3.preheader.peel.next, %for_begin_k3.preheader
  %indvars.iv = phi i64 [ 1, %for_begin_k3.preheader.peel.next ], [ %indvars.iv.next, %for_begin_k3.preheader ]
  %.lcssa910 = phi float [ %64, %for_begin_k3.preheader.peel.next ], [ %129, %for_begin_k3.preheader ]
    #dbg_value(i64 %indvars.iv, !197, !DIExpression(), !193)
  %65 = shl nuw nsw i64 %indvars.iv, 4
  %66 = add nuw nsw i64 %65, %0
    #dbg_value(i64 0, !196, !DIExpression(), !193)
  %67 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %68 = load float, ptr %67, align 64, !dbg !193, !tbaa !198
  %69 = fadd float %68, %.lcssa910, !dbg !193
    #dbg_value(i64 1, !196, !DIExpression(), !193)
  %70 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 4, !dbg !193
  %72 = load float, ptr %71, align 4, !dbg !193, !tbaa !198
  %73 = fadd float %72, %69, !dbg !193
    #dbg_value(i64 2, !196, !DIExpression(), !193)
  %74 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 8, !dbg !193
  %76 = load float, ptr %75, align 8, !dbg !193, !tbaa !198
  %77 = fadd float %76, %73, !dbg !193
    #dbg_value(i64 3, !196, !DIExpression(), !193)
  %78 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 12, !dbg !193
  %80 = load float, ptr %79, align 4, !dbg !193, !tbaa !198
  %81 = fadd float %80, %77, !dbg !193
    #dbg_value(i64 4, !196, !DIExpression(), !193)
  %82 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 16, !dbg !193
  %84 = load float, ptr %83, align 16, !dbg !193, !tbaa !198
  %85 = fadd float %84, %81, !dbg !193
    #dbg_value(i64 5, !196, !DIExpression(), !193)
  %86 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 20, !dbg !193
  %88 = load float, ptr %87, align 4, !dbg !193, !tbaa !198
  %89 = fadd float %88, %85, !dbg !193
    #dbg_value(i64 6, !196, !DIExpression(), !193)
  %90 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 24, !dbg !193
  %92 = load float, ptr %91, align 8, !dbg !193, !tbaa !198
  %93 = fadd float %92, %89, !dbg !193
    #dbg_value(i64 7, !196, !DIExpression(), !193)
  %94 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 28, !dbg !193
  %96 = load float, ptr %95, align 4, !dbg !193, !tbaa !198
  %97 = fadd float %96, %93, !dbg !193
    #dbg_value(i64 8, !196, !DIExpression(), !193)
  %98 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 32, !dbg !193
  %100 = load float, ptr %99, align 32, !dbg !193, !tbaa !198
  %101 = fadd float %100, %97, !dbg !193
    #dbg_value(i64 9, !196, !DIExpression(), !193)
  %102 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 36, !dbg !193
  %104 = load float, ptr %103, align 4, !dbg !193, !tbaa !198
  %105 = fadd float %104, %101, !dbg !193
    #dbg_value(i64 10, !196, !DIExpression(), !193)
  %106 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 40, !dbg !193
  %108 = load float, ptr %107, align 8, !dbg !193, !tbaa !198
  %109 = fadd float %108, %105, !dbg !193
    #dbg_value(i64 11, !196, !DIExpression(), !193)
  %110 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 44, !dbg !193
  %112 = load float, ptr %111, align 4, !dbg !193, !tbaa !198
  %113 = fadd float %112, %109, !dbg !193
    #dbg_value(i64 12, !196, !DIExpression(), !193)
  %114 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 48, !dbg !193
  %116 = load float, ptr %115, align 16, !dbg !193, !tbaa !198
  %117 = fadd float %116, %113, !dbg !193
    #dbg_value(i64 13, !196, !DIExpression(), !193)
  %118 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 52, !dbg !193
  %120 = load float, ptr %119, align 4, !dbg !193, !tbaa !198
  %121 = fadd float %120, %117, !dbg !193
    #dbg_value(i64 14, !196, !DIExpression(), !193)
  %122 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 56, !dbg !193
  %124 = load float, ptr %123, align 8, !dbg !193, !tbaa !198
  %125 = fadd float %124, %121, !dbg !193
    #dbg_value(i64 15, !196, !DIExpression(), !193)
  %126 = getelementptr inbounds nuw float, ptr %lv3, i64 %66, !dbg !193
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 60, !dbg !193
  %128 = load float, ptr %127, align 4, !dbg !193, !tbaa !198
  %129 = fadd float %128, %125, !dbg !193
    #dbg_value(i64 16, !196, !DIExpression(), !193)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !193
    #dbg_value(i64 %indvars.iv.next, !197, !DIExpression(), !193)
  %exitcond.not = icmp eq i64 %indvars.iv.next, 16, !dbg !193
  br i1 %exitcond.not, label %for_end_k2, label %for_begin_k3.preheader, !dbg !193, !prof !146, !llvm.loop !200

for_end_k2:                                       ; preds = %for_begin_k3.preheader
  store float %129, ptr %1, align 4, !tbaa !203
  %indvars.iv.next18 = add nuw nsw i64 %indvars.iv17, 1, !dbg !193
    #dbg_value(i64 %indvars.iv.next18, !195, !DIExpression(), !193)
  %exitcond20.not = icmp eq i64 %indvars.iv.next18, 8, !dbg !193
  br i1 %exitcond20.not, label %for_body_ax12.preheader, label %for_begin_k3.preheader.peel.next, !dbg !193, !prof !146

for_body_ax12.preheader:                          ; preds = %for_end_k2
    #dbg_value(i64 0, !195, !DIExpression(), !193)
    #dbg_value(i64 1, !195, !DIExpression(), !193)
    #dbg_value(i64 2, !195, !DIExpression(), !193)
    #dbg_value(i64 3, !195, !DIExpression(), !193)
    #dbg_value(i64 4, !195, !DIExpression(), !193)
    #dbg_value(i64 5, !195, !DIExpression(), !193)
    #dbg_value(i64 6, !195, !DIExpression(), !193)
    #dbg_value(i64 7, !195, !DIExpression(), !193)
  %130 = load <8 x float>, ptr %lv3_red6, align 16, !dbg !193, !tbaa !203
  %131 = fmul <8 x float> %130, splat (float 3.906250e-03), !dbg !193
  store <8 x float> %131, ptr %T_divide, align 64, !dbg !193, !tbaa !205
    #dbg_value(i64 8, !195, !DIExpression(), !193)
  ret void, !dbg !193
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite)
define internal fastcc void @reshape_compute_(ptr noalias readonly align 64 captures(none) %p_conv_bias, ptr noalias writeonly align 64 captures(none) initializes((0, 32)) %T_reshape) unnamed_addr #7 !dbg !207 {
entry:
    #dbg_value(ptr %p_conv_bias, !209, !DIExpression(), !211)
    #dbg_value(ptr %T_reshape, !210, !DIExpression(), !211)
    #dbg_value(i32 0, !212, !DIExpression(), !211)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(32) %T_reshape, ptr noundef nonnull align 64 dereferenceable(32) %p_conv_bias, i64 32, i1 false), !dbg !211
    #dbg_value(i64 poison, !212, !DIExpression(), !211)
  ret void, !dbg !211
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite)
define internal fastcc void @transpose_compute_(ptr noalias readonly align 64 captures(none) %p_fc_weight, ptr noalias writeonly align 64 captures(none) initializes((0, 128)) %T_transpose) unnamed_addr #7 !dbg !213 {
entry:
    #dbg_value(ptr %p_fc_weight, !215, !DIExpression(), !217)
    #dbg_value(ptr %T_transpose, !216, !DIExpression(), !217)
    #dbg_value(i32 0, !218, !DIExpression(), !217)
    #dbg_value(i64 0, !218, !DIExpression(), !217)
    #dbg_value(i32 0, !219, !DIExpression(), !217)
    #dbg_value(i64 0, !219, !DIExpression(), !217)
    #dbg_value(i64 1, !219, !DIExpression(), !217)
  %0 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 32, !dbg !217
    #dbg_value(i64 2, !219, !DIExpression(), !217)
  %1 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 64, !dbg !217
    #dbg_value(i64 3, !219, !DIExpression(), !217)
  %2 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 96, !dbg !217
    #dbg_value(i64 4, !219, !DIExpression(), !217)
    #dbg_value(i64 1, !218, !DIExpression(), !217)
    #dbg_value(i32 0, !219, !DIExpression(), !217)
    #dbg_value(i64 0, !219, !DIExpression(), !217)
    #dbg_value(i64 1, !219, !DIExpression(), !217)
    #dbg_value(i64 2, !219, !DIExpression(), !217)
    #dbg_value(i64 3, !219, !DIExpression(), !217)
  %3 = load <2 x float>, ptr %p_fc_weight, align 64, !dbg !217, !tbaa !220
  %4 = load <2 x float>, ptr %0, align 32, !dbg !217, !tbaa !220
  %5 = load <2 x float>, ptr %1, align 64, !dbg !217, !tbaa !220
  %6 = load <2 x float>, ptr %2, align 32, !dbg !217, !tbaa !220
  %7 = shufflevector <2 x float> %3, <2 x float> %4, <8 x i32> <i32 0, i32 2, i32 poison, i32 poison, i32 1, i32 3, i32 poison, i32 poison>, !dbg !217
  %8 = shufflevector <2 x float> %5, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !217
  %9 = shufflevector <8 x float> %7, <8 x float> %8, <8 x i32> <i32 0, i32 1, i32 8, i32 poison, i32 4, i32 5, i32 9, i32 poison>, !dbg !217
  %10 = shufflevector <2 x float> %6, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !217
  %11 = shufflevector <8 x float> %9, <8 x float> %10, <8 x i32> <i32 0, i32 1, i32 2, i32 8, i32 4, i32 5, i32 6, i32 9>, !dbg !217
  store <8 x float> %11, ptr %T_transpose, align 64, !dbg !217, !tbaa !222
    #dbg_value(i64 4, !219, !DIExpression(), !217)
    #dbg_value(i64 2, !218, !DIExpression(), !217)
    #dbg_value(i32 0, !219, !DIExpression(), !217)
    #dbg_value(i64 0, !219, !DIExpression(), !217)
  %12 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 8, !dbg !217
  %13 = getelementptr inbounds nuw i8, ptr %T_transpose, i64 32, !dbg !217
    #dbg_value(i64 1, !219, !DIExpression(), !217)
  %14 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 40, !dbg !217
    #dbg_value(i64 2, !219, !DIExpression(), !217)
  %15 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 72, !dbg !217
    #dbg_value(i64 3, !219, !DIExpression(), !217)
  %16 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 104, !dbg !217
    #dbg_value(i64 4, !219, !DIExpression(), !217)
    #dbg_value(i64 3, !218, !DIExpression(), !217)
    #dbg_value(i32 0, !219, !DIExpression(), !217)
    #dbg_value(i64 0, !219, !DIExpression(), !217)
    #dbg_value(i64 1, !219, !DIExpression(), !217)
    #dbg_value(i64 2, !219, !DIExpression(), !217)
    #dbg_value(i64 3, !219, !DIExpression(), !217)
  %17 = load <2 x float>, ptr %12, align 8, !dbg !217, !tbaa !220
  %18 = load <2 x float>, ptr %14, align 8, !dbg !217, !tbaa !220
  %19 = load <2 x float>, ptr %15, align 8, !dbg !217, !tbaa !220
  %20 = load <2 x float>, ptr %16, align 8, !dbg !217, !tbaa !220
  %21 = shufflevector <2 x float> %17, <2 x float> %18, <8 x i32> <i32 0, i32 2, i32 poison, i32 poison, i32 1, i32 3, i32 poison, i32 poison>, !dbg !217
  %22 = shufflevector <2 x float> %19, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !217
  %23 = shufflevector <8 x float> %21, <8 x float> %22, <8 x i32> <i32 0, i32 1, i32 8, i32 poison, i32 4, i32 5, i32 9, i32 poison>, !dbg !217
  %24 = shufflevector <2 x float> %20, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !217
  %25 = shufflevector <8 x float> %23, <8 x float> %24, <8 x i32> <i32 0, i32 1, i32 2, i32 8, i32 4, i32 5, i32 6, i32 9>, !dbg !217
  store <8 x float> %25, ptr %13, align 32, !dbg !217, !tbaa !222
    #dbg_value(i64 4, !219, !DIExpression(), !217)
    #dbg_value(i64 4, !218, !DIExpression(), !217)
    #dbg_value(i32 0, !219, !DIExpression(), !217)
    #dbg_value(i64 0, !219, !DIExpression(), !217)
  %26 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 16, !dbg !217
  %27 = getelementptr inbounds nuw i8, ptr %T_transpose, i64 64, !dbg !217
    #dbg_value(i64 1, !219, !DIExpression(), !217)
  %28 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 48, !dbg !217
    #dbg_value(i64 2, !219, !DIExpression(), !217)
  %29 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 80, !dbg !217
    #dbg_value(i64 3, !219, !DIExpression(), !217)
  %30 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 112, !dbg !217
    #dbg_value(i64 4, !219, !DIExpression(), !217)
    #dbg_value(i64 5, !218, !DIExpression(), !217)
    #dbg_value(i32 0, !219, !DIExpression(), !217)
    #dbg_value(i64 0, !219, !DIExpression(), !217)
    #dbg_value(i64 1, !219, !DIExpression(), !217)
    #dbg_value(i64 2, !219, !DIExpression(), !217)
    #dbg_value(i64 3, !219, !DIExpression(), !217)
  %31 = load <2 x float>, ptr %26, align 16, !dbg !217, !tbaa !220
  %32 = load <2 x float>, ptr %28, align 16, !dbg !217, !tbaa !220
  %33 = load <2 x float>, ptr %29, align 16, !dbg !217, !tbaa !220
  %34 = load <2 x float>, ptr %30, align 16, !dbg !217, !tbaa !220
  %35 = shufflevector <2 x float> %31, <2 x float> %32, <8 x i32> <i32 0, i32 2, i32 poison, i32 poison, i32 1, i32 3, i32 poison, i32 poison>, !dbg !217
  %36 = shufflevector <2 x float> %33, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !217
  %37 = shufflevector <8 x float> %35, <8 x float> %36, <8 x i32> <i32 0, i32 1, i32 8, i32 poison, i32 4, i32 5, i32 9, i32 poison>, !dbg !217
  %38 = shufflevector <2 x float> %34, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !217
  %39 = shufflevector <8 x float> %37, <8 x float> %38, <8 x i32> <i32 0, i32 1, i32 2, i32 8, i32 4, i32 5, i32 6, i32 9>, !dbg !217
  store <8 x float> %39, ptr %27, align 64, !dbg !217, !tbaa !222
    #dbg_value(i64 4, !219, !DIExpression(), !217)
    #dbg_value(i64 6, !218, !DIExpression(), !217)
    #dbg_value(i32 0, !219, !DIExpression(), !217)
    #dbg_value(i64 0, !219, !DIExpression(), !217)
  %40 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 24, !dbg !217
  %41 = getelementptr inbounds nuw i8, ptr %T_transpose, i64 96, !dbg !217
    #dbg_value(i64 1, !219, !DIExpression(), !217)
  %42 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 56, !dbg !217
    #dbg_value(i64 2, !219, !DIExpression(), !217)
  %43 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 88, !dbg !217
    #dbg_value(i64 3, !219, !DIExpression(), !217)
  %44 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 120, !dbg !217
    #dbg_value(i64 4, !219, !DIExpression(), !217)
    #dbg_value(i64 7, !218, !DIExpression(), !217)
    #dbg_value(i32 0, !219, !DIExpression(), !217)
    #dbg_value(i64 0, !219, !DIExpression(), !217)
    #dbg_value(i64 1, !219, !DIExpression(), !217)
    #dbg_value(i64 2, !219, !DIExpression(), !217)
    #dbg_value(i64 3, !219, !DIExpression(), !217)
  %45 = load <2 x float>, ptr %40, align 8, !dbg !217, !tbaa !220
  %46 = load <2 x float>, ptr %42, align 8, !dbg !217, !tbaa !220
  %47 = load <2 x float>, ptr %43, align 8, !dbg !217, !tbaa !220
  %48 = load <2 x float>, ptr %44, align 8, !dbg !217, !tbaa !220
  %49 = shufflevector <2 x float> %45, <2 x float> %46, <8 x i32> <i32 0, i32 2, i32 poison, i32 poison, i32 1, i32 3, i32 poison, i32 poison>, !dbg !217
  %50 = shufflevector <2 x float> %47, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !217
  %51 = shufflevector <8 x float> %49, <8 x float> %50, <8 x i32> <i32 0, i32 1, i32 8, i32 poison, i32 4, i32 5, i32 9, i32 poison>, !dbg !217
  %52 = shufflevector <2 x float> %48, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !217
  %53 = shufflevector <8 x float> %51, <8 x float> %52, <8 x i32> <i32 0, i32 1, i32 2, i32 8, i32 4, i32 5, i32 6, i32 9>, !dbg !217
  store <8 x float> %53, ptr %41, align 32, !dbg !217, !tbaa !222
    #dbg_value(i64 4, !219, !DIExpression(), !217)
    #dbg_value(i64 8, !218, !DIExpression(), !217)
  ret void, !dbg !217
}

; Function Attrs: nofree nosync nounwind memory(none)
define weak dso_local half @__truncsfhf2(float %a0) local_unnamed_addr #8 section ".text.tvm.fp16.conv" {
b0:
  %v0 = bitcast float %a0 to i32
  %0 = tail call float @llvm.fabs.f32(float %a0)
  %v1 = bitcast float %0 to i32
  %v2 = add nsw i32 %v1, -947912704
  %v3 = add nsw i32 %v1, -1199570944
  %v4 = icmp ult i32 %v2, %v3
  br i1 %v4, label %b1, label %b5

b1:                                               ; preds = %b0
  %v5 = lshr i32 %v0, 13
  %v7 = add nsw i32 %v5, -114688
  %v8 = and i32 %v0, 8191
  %v9 = icmp samesign ugt i32 %v8, 4096
  br i1 %v9, label %b2, label %b3

b2:                                               ; preds = %b1
  %v10 = add nsw i32 %v5, -114687
  br label %b13

b3:                                               ; preds = %b1
  %v11 = icmp eq i32 %v8, 4096
  br i1 %v11, label %b4, label %b13

b4:                                               ; preds = %b3
  %v13 = and i32 %v5, 1
  %v14 = add nsw i32 %v7, %v13
  br label %b13

b5:                                               ; preds = %b0
  %v15 = icmp samesign ugt i32 %v1, 2139095040
  br i1 %v15, label %b6, label %b7

b6:                                               ; preds = %b5
  %v16 = lshr i32 %v0, 13
  %v17 = and i32 %v16, 511
  %v18 = or disjoint i32 %v17, 32256
  br label %b13

b7:                                               ; preds = %b5
  %v19 = icmp samesign ugt i32 %v1, 1199570943
  br i1 %v19, label %b13, label %b8

b8:                                               ; preds = %b7
  %v20 = icmp samesign ult i32 %v1, 754974720
  br i1 %v20, label %b13, label %b9

b9:                                               ; preds = %b8
  %v21 = lshr i32 %v1, 23
  %v22 = sub nsw i32 113, %v21
  %v23 = and i32 %v0, 8388607
  %v24 = or disjoint i32 %v23, 8388608
  %v25 = add nsw i32 %v21, -81
  %v26 = shl i32 %v24, %v25
  %v27 = icmp ne i32 %v26, 0
  %v28 = lshr i32 %v24, %v22
  %v29 = zext i1 %v27 to i32
  %v30 = lshr i32 %v28, 13
  %v31 = and i32 %v28, 8191
  %v32 = or i32 %v31, %v29
  %v33 = icmp samesign ugt i32 %v32, 4096
  br i1 %v33, label %b10, label %b11

b10:                                              ; preds = %b9
  %v34 = add nuw nsw i32 %v30, 1
  br label %b13

b11:                                              ; preds = %b9
  %v35 = icmp eq i32 %v32, 4096
  br i1 %v35, label %b12, label %b13

b12:                                              ; preds = %b11
  %v36 = and i32 %v30, 1
  %v37 = add nuw nsw i32 %v36, %v30
  br label %b13

b13:                                              ; preds = %b12, %b11, %b10, %b8, %b7, %b6, %b4, %b3, %b2
  %v38 = phi i32 [ %v18, %b6 ], [ %v10, %b2 ], [ %v14, %b4 ], [ %v7, %b3 ], [ 31744, %b7 ], [ 0, %b8 ], [ %v34, %b10 ], [ %v37, %b12 ], [ %v30, %b11 ]
  %v39 = lshr i32 %v0, 16
  %v40 = and i32 %v39, 32768
  %v41 = or i32 %v38, %v40
  %vlast = trunc i32 %v41 to i16
  %vres = bitcast i16 %vlast to half
  ret half %vres
}

; Function Attrs: nofree nosync nounwind memory(none)
define weak dso_local float @__extendhfsf2(half %a0) local_unnamed_addr #8 section ".text.tvm.fp16.conv" {
b0:
  %0 = tail call half @llvm.fabs.f16(half %a0)
  %v1 = bitcast half %0 to i16
  %v2 = zext nneg i16 %v1 to i32
  %v3 = add nsw i16 %v1, -1024
  %v4 = icmp ult i16 %v3, 30720
  br i1 %v4, label %b1, label %b2

b1:                                               ; preds = %b0
  %v5 = shl nuw nsw i32 %v2, 13
  %v6 = add nuw nsw i32 %v5, 939524096
  br label %b6

b2:                                               ; preds = %b0
  %v7 = icmp samesign ugt i16 %v1, 31743
  br i1 %v7, label %b3, label %b4

b3:                                               ; preds = %b2
  %v8 = shl nuw nsw i32 %v2, 13
  %v9 = or i32 %v8, 2139095040
  br label %b6

b4:                                               ; preds = %b2
  %v10 = icmp eq i16 %v1, 0
  br i1 %v10, label %b6, label %b5

b5:                                               ; preds = %b4
  %v11 = icmp samesign ult i16 %v1, 256
  %v12 = lshr i32 %v2, 8
  %v13 = select i1 %v11, i32 %v2, i32 %v12
  %v14 = select i1 %v11, i32 32, i32 24
  %v15 = icmp samesign ult i32 %v13, 16
  %v16 = lshr i32 %v13, 4
  %v17 = add nsw i32 %v14, -4
  %v18 = select i1 %v15, i32 %v13, i32 %v16
  %v19 = select i1 %v15, i32 %v14, i32 %v17
  %v20 = icmp samesign ult i32 %v18, 4
  %v21 = lshr i32 %v18, 2
  %v22 = add nsw i32 %v19, -2
  %v23 = select i1 %v20, i32 %v18, i32 %v21
  %v24 = select i1 %v20, i32 %v19, i32 %v22
  %v25 = icmp samesign ult i32 %v23, 2
  %v26 = sub nsw i32 0, %v23
  %v27 = select i1 %v25, i32 %v26, i32 -2
  %v28 = add nsw i32 %v27, %v24
  %v29 = add nsw i32 %v28, -8
  %v30 = shl i32 %v2, %v29
  %v31 = xor i32 %v30, 8388608
  %v32 = shl i32 %v28, 23
  %v33 = sub i32 1124073472, %v32
  %v34 = or i32 %v31, %v33
  br label %b6

b6:                                               ; preds = %b5, %b4, %b3, %b1
  %v35 = phi i32 [ %v6, %b1 ], [ %v9, %b3 ], [ %v34, %b5 ], [ 0, %b4 ]
  %vinp = bitcast half %a0 to i16
  %v36 = and i16 %vinp, -32768
  %v37 = zext i16 %v36 to i32
  %v38 = shl nuw i32 %v37, 16
  %v39 = or i32 %v35, %v38
  %v40 = bitcast i32 %v39 to float
  ret float %v40
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.fabs.f16(half) #9

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #10

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #9

attributes #0 = { "target-cpu"="broadwell" }
attributes #1 = { noinline }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #3 = { noinline "target-cpu"="broadwell" }
attributes #4 = { mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite, errnomem: write) "target-cpu"="broadwell" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) }
attributes #6 = { nofree noinline norecurse nosync nounwind memory(argmem: readwrite) "target-cpu"="broadwell" }
attributes #7 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) "target-cpu"="broadwell" }
attributes #8 = { nofree nosync nounwind memory(none) "target-cpu"="broadwell" "target-features" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #11 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "TVM", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "IRModule.CodeGenLLVM", directory: ".")
!2 = !{i32 2, !"tvm_target", !"{\22kind\22:\22llvm\22,\22mtriple\22:\22x86_64-conda-linux-gnu\22,\22mcpu\22:\22broadwell\22}"}
!3 = !{i32 4, !"Debug Info Version", i32 3}
!4 = !{i32 4, !"Dwarf Version", i32 4}
!5 = distinct !DISubprogram(name: "__tvm_ffi_fused_conv2d_add_relu", scope: !1, file: !1, type: !6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !10)
!6 = !DISubroutineType(types: !7)
!7 = !{!8, !9, !9, !8, !9}
!8 = !DIBasicType(name: "int32", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null)
!10 = !{!11, !12, !13, !14}
!11 = !DILocalVariable(name: "self_handle", arg: 1, scope: !5, file: !1, type: !9)
!12 = !DILocalVariable(name: "args", arg: 2, scope: !5, file: !1, type: !9)
!13 = !DILocalVariable(name: "num_args", arg: 3, scope: !5, file: !1, type: !8)
!14 = !DILocalVariable(name: "result", arg: 4, scope: !5, file: !1, type: !9)
!15 = !DILocation(line: 0, scope: !5)
!16 = !{!"branch_weights", i32 1048576, i32 1}
!17 = !{!"branch_weights", i32 1, i32 1048576}
!18 = !DILocalVariable(name: "p_x.type_index", scope: !5, file: !1, type: !8)
!19 = !{!"branch_weights", i32 1, i32 349525, i32 349525, i32 349525}
!20 = !DILocalVariable(name: "p_x", scope: !5, file: !1, type: !9)
!21 = !DILocalVariable(name: "p_p_conv_weight.type_index", scope: !5, file: !1, type: !8)
!22 = !DILocalVariable(name: "p_p_conv_weight", scope: !5, file: !1, type: !9)
!23 = !DILocalVariable(name: "p_lv1.type_index", scope: !5, file: !1, type: !8)
!24 = !DILocalVariable(name: "p_lv1", scope: !5, file: !1, type: !9)
!25 = !DILocalVariable(name: "p_output0.type_index", scope: !5, file: !1, type: !8)
!26 = !DILocalVariable(name: "p_output0", scope: !5, file: !1, type: !9)
!27 = !DILocalVariable(name: "fused_conv2d_add_relu.p_x_shape", scope: !5, file: !1, type: !9)
!28 = !DILocalVariable(name: "fused_conv2d_add_relu.p_x_strides", scope: !5, file: !1, type: !9)
!29 = !DILocalVariable(name: "dev_id", scope: !5, file: !1, type: !8)
!30 = !DILocalVariable(name: "x", scope: !5, file: !1, type: !31)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32)
!32 = !DIBasicType(name: "float32", size: 32, encoding: DW_ATE_float)
!33 = !DILocalVariable(name: "fused_conv2d_add_relu.p_p_conv_weight_shape", scope: !5, file: !1, type: !9)
!34 = !DILocalVariable(name: "fused_conv2d_add_relu.p_p_conv_weight_strides", scope: !5, file: !1, type: !9)
!35 = !DILocalVariable(name: "p_conv_weight", scope: !5, file: !1, type: !31)
!36 = !DILocalVariable(name: "fused_conv2d_add_relu.p_lv1_shape", scope: !5, file: !1, type: !9)
!37 = !DILocalVariable(name: "fused_conv2d_add_relu.p_lv1_strides", scope: !5, file: !1, type: !9)
!38 = !DILocalVariable(name: "lv1", scope: !5, file: !1, type: !31)
!39 = !DILocalVariable(name: "fused_conv2d_add_relu.p_output0_shape", scope: !5, file: !1, type: !9)
!40 = !DILocalVariable(name: "fused_conv2d_add_relu.p_output0_strides", scope: !5, file: !1, type: !9)
!41 = !DILocalVariable(name: "compute", scope: !5, file: !1, type: !31)
!42 = distinct !DISubprogram(name: "__tvm_ffi_fused_matmul_add1_gelu", scope: !1, file: !1, type: !6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47}
!44 = !DILocalVariable(name: "self_handle", arg: 1, scope: !42, file: !1, type: !9)
!45 = !DILocalVariable(name: "args", arg: 2, scope: !42, file: !1, type: !9)
!46 = !DILocalVariable(name: "num_args", arg: 3, scope: !42, file: !1, type: !8)
!47 = !DILocalVariable(name: "result", arg: 4, scope: !42, file: !1, type: !9)
!48 = !DILocation(line: 0, scope: !42)
!49 = !DILocalVariable(name: "p_lv4.type_index", scope: !42, file: !1, type: !8)
!50 = !DILocalVariable(name: "p_lv4", scope: !42, file: !1, type: !9)
!51 = !DILocalVariable(name: "p_lv5.type_index", scope: !42, file: !1, type: !8)
!52 = !DILocalVariable(name: "p_lv5", scope: !42, file: !1, type: !9)
!53 = !DILocalVariable(name: "p_p_fc_bias.type_index", scope: !42, file: !1, type: !8)
!54 = !DILocalVariable(name: "p_p_fc_bias", scope: !42, file: !1, type: !9)
!55 = !DILocalVariable(name: "p_output0.type_index", scope: !42, file: !1, type: !8)
!56 = !DILocalVariable(name: "p_output0", scope: !42, file: !1, type: !9)
!57 = !DILocalVariable(name: "fused_matmul_add1_gelu.p_lv4_shape", scope: !42, file: !1, type: !9)
!58 = !DILocalVariable(name: "fused_matmul_add1_gelu.p_lv4_strides", scope: !42, file: !1, type: !9)
!59 = !DILocalVariable(name: "dev_id", scope: !42, file: !1, type: !8)
!60 = !DILocalVariable(name: "lv4", scope: !42, file: !1, type: !31)
!61 = !DILocalVariable(name: "fused_matmul_add1_gelu.p_lv5_shape", scope: !42, file: !1, type: !9)
!62 = !DILocalVariable(name: "fused_matmul_add1_gelu.p_lv5_strides", scope: !42, file: !1, type: !9)
!63 = !DILocalVariable(name: "lv5", scope: !42, file: !1, type: !31)
!64 = !DILocalVariable(name: "fused_matmul_add1_gelu.p_p_fc_bias_shape", scope: !42, file: !1, type: !9)
!65 = !DILocalVariable(name: "fused_matmul_add1_gelu.p_p_fc_bias_strides", scope: !42, file: !1, type: !9)
!66 = !DILocalVariable(name: "p_fc_bias", scope: !42, file: !1, type: !31)
!67 = !DILocalVariable(name: "fused_matmul_add1_gelu.p_output0_shape", scope: !42, file: !1, type: !9)
!68 = !DILocalVariable(name: "fused_matmul_add1_gelu.p_output0_strides", scope: !42, file: !1, type: !9)
!69 = !DILocalVariable(name: "T_multiply", scope: !42, file: !1, type: !31)
!70 = distinct !DISubprogram(name: "__tvm_ffi_mean", scope: !1, file: !1, type: !6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !71)
!71 = !{!72, !73, !74, !75}
!72 = !DILocalVariable(name: "self_handle", arg: 1, scope: !70, file: !1, type: !9)
!73 = !DILocalVariable(name: "args", arg: 2, scope: !70, file: !1, type: !9)
!74 = !DILocalVariable(name: "num_args", arg: 3, scope: !70, file: !1, type: !8)
!75 = !DILocalVariable(name: "result", arg: 4, scope: !70, file: !1, type: !9)
!76 = !DILocation(line: 0, scope: !70)
!77 = !DILocalVariable(name: "var_lv3.type_index", scope: !70, file: !1, type: !8)
!78 = !DILocalVariable(name: "var_lv3", scope: !70, file: !1, type: !9)
!79 = !DILocalVariable(name: "var_T_divide.type_index", scope: !70, file: !1, type: !8)
!80 = !DILocalVariable(name: "var_T_divide", scope: !70, file: !1, type: !9)
!81 = !DILocalVariable(name: "mean.var_lv3_shape", scope: !70, file: !1, type: !9)
!82 = !DILocalVariable(name: "mean.var_lv3_strides", scope: !70, file: !1, type: !9)
!83 = !DILocalVariable(name: "dev_id", scope: !70, file: !1, type: !8)
!84 = !DILocalVariable(name: "lv3", scope: !70, file: !1, type: !31)
!85 = !DILocalVariable(name: "mean.var_T_divide_shape", scope: !70, file: !1, type: !9)
!86 = !DILocalVariable(name: "mean.var_T_divide_strides", scope: !70, file: !1, type: !9)
!87 = !DILocalVariable(name: "T_divide", scope: !70, file: !1, type: !31)
!88 = distinct !DISubprogram(name: "__tvm_ffi_reshape", scope: !1, file: !1, type: !6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93}
!90 = !DILocalVariable(name: "self_handle", arg: 1, scope: !88, file: !1, type: !9)
!91 = !DILocalVariable(name: "args", arg: 2, scope: !88, file: !1, type: !9)
!92 = !DILocalVariable(name: "num_args", arg: 3, scope: !88, file: !1, type: !8)
!93 = !DILocalVariable(name: "result", arg: 4, scope: !88, file: !1, type: !9)
!94 = !DILocation(line: 0, scope: !88)
!95 = !DILocalVariable(name: "var_p_conv_bias.type_index", scope: !88, file: !1, type: !8)
!96 = !DILocalVariable(name: "var_p_conv_bias", scope: !88, file: !1, type: !9)
!97 = !DILocalVariable(name: "var_T_reshape.type_index", scope: !88, file: !1, type: !8)
!98 = !DILocalVariable(name: "var_T_reshape", scope: !88, file: !1, type: !9)
!99 = !DILocalVariable(name: "reshape.var_p_conv_bias_shape", scope: !88, file: !1, type: !9)
!100 = !DILocalVariable(name: "reshape.var_p_conv_bias_strides", scope: !88, file: !1, type: !9)
!101 = !DILocalVariable(name: "dev_id", scope: !88, file: !1, type: !8)
!102 = !DILocalVariable(name: "p_conv_bias", scope: !88, file: !1, type: !31)
!103 = !DILocalVariable(name: "reshape.var_T_reshape_shape", scope: !88, file: !1, type: !9)
!104 = !DILocalVariable(name: "reshape.var_T_reshape_strides", scope: !88, file: !1, type: !9)
!105 = !DILocalVariable(name: "T_reshape", scope: !88, file: !1, type: !31)
!106 = distinct !DISubprogram(name: "__tvm_ffi_transpose", scope: !1, file: !1, type: !6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110, !111}
!108 = !DILocalVariable(name: "self_handle", arg: 1, scope: !106, file: !1, type: !9)
!109 = !DILocalVariable(name: "args", arg: 2, scope: !106, file: !1, type: !9)
!110 = !DILocalVariable(name: "num_args", arg: 3, scope: !106, file: !1, type: !8)
!111 = !DILocalVariable(name: "result", arg: 4, scope: !106, file: !1, type: !9)
!112 = !DILocation(line: 0, scope: !106)
!113 = !DILocalVariable(name: "var_p_fc_weight.type_index", scope: !106, file: !1, type: !8)
!114 = !DILocalVariable(name: "var_p_fc_weight", scope: !106, file: !1, type: !9)
!115 = !DILocalVariable(name: "var_T_transpose.type_index", scope: !106, file: !1, type: !8)
!116 = !DILocalVariable(name: "var_T_transpose", scope: !106, file: !1, type: !9)
!117 = !DILocalVariable(name: "transpose.var_p_fc_weight_shape", scope: !106, file: !1, type: !9)
!118 = !DILocalVariable(name: "transpose.var_p_fc_weight_strides", scope: !106, file: !1, type: !9)
!119 = !DILocalVariable(name: "dev_id", scope: !106, file: !1, type: !8)
!120 = !DILocalVariable(name: "p_fc_weight", scope: !106, file: !1, type: !31)
!121 = !DILocalVariable(name: "transpose.var_T_transpose_shape", scope: !106, file: !1, type: !9)
!122 = !DILocalVariable(name: "transpose.var_T_transpose_strides", scope: !106, file: !1, type: !9)
!123 = !DILocalVariable(name: "T_transpose", scope: !106, file: !1, type: !31)
!124 = distinct !DISubprogram(name: "fused_conv2d_add_relu_compute_", scope: !1, file: !1, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !127)
!125 = !DISubroutineType(types: !126)
!126 = !{!8, !8, !31, !31, !31, !31}
!127 = !{!128, !129, !130, !131, !132}
!128 = !DILocalVariable(name: "dev_id", arg: 1, scope: !124, file: !1, type: !8)
!129 = !DILocalVariable(name: "x", arg: 2, scope: !124, file: !1, type: !31)
!130 = !DILocalVariable(name: "p_conv_weight", arg: 3, scope: !124, file: !1, type: !31)
!131 = !DILocalVariable(name: "lv1", arg: 4, scope: !124, file: !1, type: !31)
!132 = !DILocalVariable(name: "compute", arg: 5, scope: !124, file: !1, type: !31)
!133 = !DILocation(line: 0, scope: !124)
!134 = !{!135, !135, i64 0}
!135 = !{!"ctx_ptr", !136, i64 0}
!136 = !{!"tvm-tbaa"}
!137 = !DILocalVariable(name: "pad_temp", scope: !124, file: !1, type: !31)
!138 = !DILocalVariable(name: "conv2d_nchw", scope: !124, file: !1, type: !31)
!139 = !DILocalVariable(name: "i2", scope: !124, file: !1, type: !8)
!140 = !DILocalVariable(name: "i3", scope: !124, file: !1, type: !8)
!141 = !{!142, !142, i64 0}
!142 = !{!"0x4705d760", !136, i64 0}
!143 = !DILocalVariable(name: "i1", scope: !124, file: !1, type: !8)
!144 = !{!145, !145, i64 0}
!145 = !{!"0x4705d670", !136, i64 0}
!146 = !{!"branch_weights", i32 1, i32 1048575}
!147 = distinct !{!147, !148}
!148 = !{!"llvm.loop.estimated_trip_count", i32 524288}
!149 = !DILocalVariable(name: "ff", scope: !124, file: !1, type: !8)
!150 = !DILocalVariable(name: "yy", scope: !124, file: !1, type: !8)
!151 = !{!152, !152, i64 0}
!152 = !{!"0x4701f9d0", !136, i64 0}
!153 = !DILocalVariable(name: "xx", scope: !124, file: !1, type: !8)
!154 = !{!155, !155, i64 0}
!155 = !{!"0x470460e0", !136, i64 0}
!156 = !DILocalVariable(name: "ax1", scope: !124, file: !1, type: !8)
!157 = !DILocalVariable(name: "ax2", scope: !124, file: !1, type: !8)
!158 = !{!159, !159, i64 0}
!159 = !{!"0x4701f980", !136, i64 0}
!160 = !DILocalVariable(name: "ax3", scope: !124, file: !1, type: !8)
!161 = !DILocalVariable(name: "cse_v2", scope: !124, file: !1, type: !8)
!162 = !DILocalVariable(name: "cse_v3", scope: !124, file: !1, type: !8)
!163 = !{!164, !164, i64 0}
!164 = !{!"0x47020780", !136, i64 0}
!165 = distinct !DISubprogram(name: "fused_matmul_add1_gelu_compute_", scope: !1, file: !1, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !168)
!166 = !DISubroutineType(cc: DW_CC_nocall, types: !167)
!167 = !{!8, !31, !31, !31, !31}
!168 = !{!169, !170, !171, !172}
!169 = !DILocalVariable(name: "lv4", arg: 1, scope: !165, file: !1, type: !31)
!170 = !DILocalVariable(name: "lv5", arg: 2, scope: !165, file: !1, type: !31)
!171 = !DILocalVariable(name: "p_fc_bias", arg: 3, scope: !165, file: !1, type: !31)
!172 = !DILocalVariable(name: "T_multiply", arg: 4, scope: !165, file: !1, type: !31)
!173 = !DILocation(line: 0, scope: !165)
!174 = !DILocalVariable(name: "i1", scope: !165, file: !1, type: !8)
!175 = !DILocalVariable(name: "k", scope: !165, file: !1, type: !8)
!176 = !{!177, !177, i64 0}
!177 = !{!"0x46d4ecc0", !136, i64 0}
!178 = !DILocalVariable(name: "matmul", scope: !165, file: !1, type: !31)
!179 = !DILocalVariable(name: "ax1", scope: !165, file: !1, type: !8)
!180 = !DILocalVariable(name: "T_multiply", scope: !165, file: !1, type: !31)
!181 = !{!182, !182, i64 0}
!182 = !{!"0x46d4ed60", !136, i64 0}
!183 = !{!184, !184, i64 0}
!184 = !{!"0x47261600", !136, i64 0}
!185 = !{!186, !186, i64 0}
!186 = !{!"0x47261540", !136, i64 0}
!187 = distinct !DISubprogram(name: "mean_compute_", scope: !1, file: !1, type: !188, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !190)
!188 = !DISubroutineType(cc: DW_CC_nocall, types: !189)
!189 = !{!8, !31, !31}
!190 = !{!191, !192}
!191 = !DILocalVariable(name: "lv3", arg: 1, scope: !187, file: !1, type: !31)
!192 = !DILocalVariable(name: "T_divide", arg: 2, scope: !187, file: !1, type: !31)
!193 = !DILocation(line: 0, scope: !187)
!194 = !DILocalVariable(name: "lv3_red", scope: !187, file: !1, type: !31)
!195 = !DILocalVariable(name: "ax1", scope: !187, file: !1, type: !8)
!196 = !DILocalVariable(name: "k3", scope: !187, file: !1, type: !8)
!197 = !DILocalVariable(name: "k2", scope: !187, file: !1, type: !8)
!198 = !{!199, !199, i64 0}
!199 = !{!"0x47217e30", !136, i64 0}
!200 = distinct !{!200, !201, !202}
!201 = !{!"llvm.loop.peeled.count", i32 1}
!202 = !{!"llvm.loop.estimated_trip_count", i32 1048575}
!203 = !{!204, !204, i64 0}
!204 = !{!"0x471cfbb0", !136, i64 0}
!205 = !{!206, !206, i64 0}
!206 = !{!"0x471d8da0", !136, i64 0}
!207 = distinct !DISubprogram(name: "reshape_compute_", scope: !1, file: !1, type: !188, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !208)
!208 = !{!209, !210}
!209 = !DILocalVariable(name: "p_conv_bias", arg: 1, scope: !207, file: !1, type: !31)
!210 = !DILocalVariable(name: "T_reshape", arg: 2, scope: !207, file: !1, type: !31)
!211 = !DILocation(line: 0, scope: !207)
!212 = !DILocalVariable(name: "ax1", scope: !207, file: !1, type: !8)
!213 = distinct !DISubprogram(name: "transpose_compute_", scope: !1, file: !1, type: !188, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !214)
!214 = !{!215, !216}
!215 = !DILocalVariable(name: "p_fc_weight", arg: 1, scope: !213, file: !1, type: !31)
!216 = !DILocalVariable(name: "T_transpose", arg: 2, scope: !213, file: !1, type: !31)
!217 = !DILocation(line: 0, scope: !213)
!218 = !DILocalVariable(name: "ax0", scope: !213, file: !1, type: !8)
!219 = !DILocalVariable(name: "ax1", scope: !213, file: !1, type: !8)
!220 = !{!221, !221, i64 0}
!221 = !{!"0x46d3df00", !136, i64 0}
!222 = !{!223, !223, i64 0}
!223 = !{!"0x46f81e80", !136, i64 0}
