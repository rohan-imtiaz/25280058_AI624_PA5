; ModuleID = 'TVMMod'
source_filename = "TVMMod"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-conda-linux-gnu"

%closure_loop_parallel_ax0_ax1_ax2_fused = type { ptr, ptr, ptr, ptr }
%closure_loop_parallel_ax0 = type { ptr, ptr, ptr, ptr }
%closure_loop_parallel_ax0.0 = type { ptr, ptr }

@__TVMBackendParallelLaunch = linkonce dllexport local_unnamed_addr global ptr null, align 8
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
@.str.80 = private constant [132 x i8] c"mean(lv3: Tensor([T.int64(1), T.int64(8), T.int64(16), T.int64(16)], float32), T_divide: Tensor([T.int64(1), T.int64(8)], float32))\00", align 1
@.str.81 = private constant [4 x i8] c"lv3\00", align 1
@.str.82 = private constant [9 x i8] c"T_divide\00", align 1
@.str.83 = private constant [19 x i8] c"T_divide.device_id\00", align 1
@.str.84 = private constant [14 x i8] c"lv3.device_id\00", align 1
@.str.85 = private constant [13 x i8] c"lv3.shape[0]\00", align 1
@.str.86 = private constant [13 x i8] c"lv3.shape[1]\00", align 1
@.str.87 = private constant [13 x i8] c"lv3.shape[2]\00", align 1
@.str.88 = private constant [13 x i8] c"lv3.shape[3]\00", align 1
@.str.89 = private constant [16 x i8] c"lv3.byte_offset\00", align 1
@.str.90 = private constant [18 x i8] c"T_divide.shape[0]\00", align 1
@.str.91 = private constant [18 x i8] c"T_divide.shape[1]\00", align 1
@.str.92 = private constant [21 x i8] c"T_divide.byte_offset\00", align 1
@.str.94 = private constant [130 x i8] c"reshape(p_conv_bias: Tensor([T.int64(8)], float32), T_reshape: Tensor([T.int64(1), T.int64(8), T.int64(1), T.int64(1)], float32))\00", align 1
@.str.95 = private constant [12 x i8] c"p_conv_bias\00", align 1
@.str.96 = private constant [10 x i8] c"T_reshape\00", align 1
@.str.97 = private constant [20 x i8] c"T_reshape.device_id\00", align 1
@.str.98 = private constant [22 x i8] c"p_conv_bias.device_id\00", align 1
@.str.99 = private constant [21 x i8] c"p_conv_bias.shape[0]\00", align 1
@.str.100 = private constant [24 x i8] c"p_conv_bias.byte_offset\00", align 1
@.str.101 = private constant [19 x i8] c"T_reshape.shape[0]\00", align 1
@.str.102 = private constant [19 x i8] c"T_reshape.shape[1]\00", align 1
@.str.103 = private constant [19 x i8] c"T_reshape.shape[2]\00", align 1
@.str.104 = private constant [19 x i8] c"T_reshape.shape[3]\00", align 1
@.str.105 = private constant [22 x i8] c"T_reshape.byte_offset\00", align 1
@.str.106 = private constant [122 x i8] c"transpose(p_fc_weight: Tensor([T.int64(4), T.int64(8)], float32), T_transpose: Tensor([T.int64(8), T.int64(4)], float32))\00", align 1
@.str.107 = private constant [12 x i8] c"p_fc_weight\00", align 1
@.str.108 = private constant [12 x i8] c"T_transpose\00", align 1
@.str.109 = private constant [22 x i8] c"T_transpose.device_id\00", align 1
@.str.110 = private constant [22 x i8] c"p_fc_weight.device_id\00", align 1
@.str.111 = private constant [21 x i8] c"p_fc_weight.shape[0]\00", align 1
@.str.112 = private constant [21 x i8] c"p_fc_weight.shape[1]\00", align 1
@.str.113 = private constant [24 x i8] c"p_fc_weight.byte_offset\00", align 1
@.str.114 = private constant [21 x i8] c"T_transpose.shape[0]\00", align 1
@.str.115 = private constant [21 x i8] c"T_transpose.shape[1]\00", align 1
@.str.116 = private constant [24 x i8] c"T_transpose.byte_offset\00", align 1
@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

define dllexport i32 @__tvm_ffi_fused_conv2d_add_relu(ptr noalias readnone captures(none) %self_handle, ptr noalias readonly captures(address_is_null) %args, i32 %num_args, ptr noalias readnone captures(none) %result) local_unnamed_addr #0 !dbg !5 {
entry:
    #dbg_value(ptr %self_handle, !11, !DIExpression(), !15)
    #dbg_value(ptr %args, !12, !DIExpression(), !15)
    #dbg_value(i32 %num_args, !13, !DIExpression(), !15)
    #dbg_value(ptr %result, !14, !DIExpression(), !15)
  %0 = icmp eq i32 %num_args, 4, !dbg !15
  br i1 %0, label %assert_end, label %assert_fail, !dbg !15, !prof !16

common.ret:                                       ; preds = %assert_end110, %assert_fail109, %assert_fail107, %assert_fail105, %assert_fail103, %assert_fail101, %assert_fail99, %assert_fail97, %assert_fail95, %assert_fail93, %assert_fail91, %assert_fail89, %assert_fail87, %assert_fail85, %assert_fail83, %assert_fail81, %assert_fail79, %assert_fail77, %assert_fail75, %assert_fail73, %assert_fail71, %assert_fail69, %assert_fail67, %assert_fail65, %assert_fail61, %assert_fail59, %assert_fail57, %assert_fail53, %assert_fail51, %assert_fail49, %assert_fail45, %assert_fail43, %assert_fail41, %assert_fail39, %assert_fail37, %assert_fail35, %assert_fail33, %assert_fail31, %assert_fail29, %assert_fail27, %assert_fail25, %assert_fail23, %assert_fail21, %assert_fail19, %assert_fail17, %assert_fail15, %assert_fail13, %assert_fail11, %assert_fail9, %assert_fail7, %assert_fail5, %assert_fail3, %assert_fail1, %assert_fail
  %common.ret.op = phi i32 [ -1, %assert_fail ], [ -1, %assert_fail1 ], [ -1, %assert_fail3 ], [ -1, %assert_fail5 ], [ -1, %assert_fail7 ], [ -1, %assert_fail9 ], [ -1, %assert_fail11 ], [ -1, %assert_fail13 ], [ -1, %assert_fail15 ], [ -1, %assert_fail17 ], [ -1, %assert_fail19 ], [ -1, %assert_fail21 ], [ -1, %assert_fail23 ], [ -1, %assert_fail25 ], [ -1, %assert_fail27 ], [ -1, %assert_fail29 ], [ -1, %assert_fail31 ], [ -1, %assert_fail33 ], [ -1, %assert_fail35 ], [ -1, %assert_fail37 ], [ -1, %assert_fail39 ], [ -1, %assert_fail41 ], [ -1, %assert_fail43 ], [ -1, %assert_fail45 ], [ -1, %assert_fail49 ], [ -1, %assert_fail51 ], [ -1, %assert_fail53 ], [ -1, %assert_fail57 ], [ -1, %assert_fail59 ], [ -1, %assert_fail61 ], [ -1, %assert_fail65 ], [ -1, %assert_fail67 ], [ -1, %assert_fail69 ], [ -1, %assert_fail71 ], [ -1, %assert_fail73 ], [ -1, %assert_fail75 ], [ -1, %assert_fail77 ], [ -1, %assert_fail79 ], [ -1, %assert_fail81 ], [ -1, %assert_fail83 ], [ -1, %assert_fail85 ], [ -1, %assert_fail87 ], [ -1, %assert_fail89 ], [ -1, %assert_fail91 ], [ -1, %assert_fail93 ], [ -1, %assert_fail95 ], [ -1, %assert_fail97 ], [ -1, %assert_fail99 ], [ -1, %assert_fail101 ], [ -1, %assert_fail103 ], [ -1, %assert_fail105 ], [ -1, %assert_fail107 ], [ -1, %assert_fail109 ], [ %201, %assert_end110 ]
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
  %108 = load i64, ptr %fused_conv2d_add_relu.p_p_conv_weight_strides, align 8, !dbg !15
  %109 = icmp eq i64 %108, 27, !dbg !15
  %110 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_p_conv_weight_strides, i64 8, !dbg !15
  %111 = load i64, ptr %110, align 8, !dbg !15
  %112 = icmp eq i64 %111, 9, !dbg !15
  %113 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_p_conv_weight_strides, i64 16, !dbg !15
  %114 = load i64, ptr %113, align 8, !dbg !15
  %115 = icmp eq i64 %114, 3, !dbg !15
  %116 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_p_conv_weight_strides, i64 24, !dbg !15
  %117 = load i64, ptr %116, align 8, !dbg !15
  %118 = icmp eq i64 %117, 1, !dbg !15
  %119 = and i1 %115, %118, !dbg !15
  %120 = and i1 %112, %119, !dbg !15
  %121 = and i1 %109, %120, !dbg !15
  br i1 %121, label %if_end48, label %assert_fail49, !dbg !15, !prof !16

if_end48:                                         ; preds = %if_then47, %assert_end46
  %122 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 12, !dbg !15
  %123 = load i32, ptr %122, align 4, !dbg !15
  %124 = icmp eq i32 %dev_id, %123, !dbg !15
  br i1 %124, label %assert_end52, label %assert_fail51, !dbg !15, !prof !16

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
  %125 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_lv1_strides, i64 8, !dbg !15
  %126 = load i64, ptr %125, align 8, !dbg !15
  %127 = icmp eq i64 %126, 1, !dbg !15
  br i1 %127, label %if_end56, label %assert_fail57, !dbg !15, !prof !16

if_end56:                                         ; preds = %if_then55, %assert_end54
  %128 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 12, !dbg !15
  %129 = load i32, ptr %128, align 4, !dbg !15
  %130 = icmp eq i32 %dev_id, %129, !dbg !15
  br i1 %130, label %assert_end60, label %assert_fail59, !dbg !15, !prof !16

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
  %131 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_strides, i64 8, !dbg !15
  %132 = load i64, ptr %131, align 8, !dbg !15
  %133 = icmp eq i64 %132, 256, !dbg !15
  %134 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_strides, i64 16, !dbg !15
  %135 = load i64, ptr %134, align 8, !dbg !15
  %136 = icmp eq i64 %135, 16, !dbg !15
  %137 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_strides, i64 24, !dbg !15
  %138 = load i64, ptr %137, align 8, !dbg !15
  %139 = icmp eq i64 %138, 1, !dbg !15
  %140 = and i1 %136, %139, !dbg !15
  %141 = and i1 %133, %140, !dbg !15
  br i1 %141, label %if_end64, label %assert_fail65, !dbg !15, !prof !16

if_end64:                                         ; preds = %if_then63, %assert_end62
  %142 = getelementptr inbounds nuw i8, ptr %p_output0, i64 12, !dbg !15
  %143 = load i32, ptr %142, align 4, !dbg !15
  %144 = icmp eq i32 %dev_id, %143, !dbg !15
  br i1 %144, label %assert_end68, label %assert_fail67, !dbg !15, !prof !16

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
  %145 = load i64, ptr %fused_conv2d_add_relu.p_x_shape, align 8, !dbg !15
  %146 = icmp eq i64 %145, 1, !dbg !15
  br i1 %146, label %assert_end72, label %assert_fail71, !dbg !15, !prof !16

assert_fail71:                                    ; preds = %assert_end70
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.37, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end72:                                     ; preds = %assert_end70
  %147 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_x_shape, i64 8, !dbg !15
  %148 = load i64, ptr %147, align 8, !dbg !15
  %149 = icmp eq i64 %148, 3, !dbg !15
  br i1 %149, label %assert_end74, label %assert_fail73, !dbg !15, !prof !16

assert_fail73:                                    ; preds = %assert_end72
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.38, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end74:                                     ; preds = %assert_end72
  %150 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_x_shape, i64 16, !dbg !15
  %151 = load i64, ptr %150, align 8, !dbg !15
  %152 = icmp eq i64 %151, 16, !dbg !15
  br i1 %152, label %assert_end76, label %assert_fail75, !dbg !15, !prof !16

assert_fail75:                                    ; preds = %assert_end74
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.39, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !15
  br label %common.ret, !dbg !15

assert_end76:                                     ; preds = %assert_end74
  %153 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_x_shape, i64 24, !dbg !15
  %154 = load i64, ptr %153, align 8, !dbg !15
  %155 = icmp eq i64 %154, 16, !dbg !15
  br i1 %155, label %assert_end78, label %assert_fail77, !dbg !15, !prof !16

assert_fail77:                                    ; preds = %assert_end76
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.41, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !15
  br label %common.ret, !dbg !15

assert_end78:                                     ; preds = %assert_end76
  %156 = getelementptr inbounds nuw i8, ptr %p_x, i64 40, !dbg !15
  %157 = load i64, ptr %156, align 8, !dbg !15
  %158 = icmp eq i64 %157, 0, !dbg !15
  br i1 %158, label %assert_end80, label %assert_fail79, !dbg !15, !prof !16

assert_fail79:                                    ; preds = %assert_end78
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.42, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end80:                                     ; preds = %assert_end78
  %159 = load i64, ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, align 8, !dbg !15
  %160 = icmp eq i64 %159, 8, !dbg !15
  br i1 %160, label %assert_end82, label %assert_fail81, !dbg !15, !prof !16

assert_fail81:                                    ; preds = %assert_end80
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.43, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !15
  br label %common.ret, !dbg !15

assert_end82:                                     ; preds = %assert_end80
  %161 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, i64 8, !dbg !15
  %162 = load i64, ptr %161, align 8, !dbg !15
  %163 = icmp eq i64 %162, 3, !dbg !15
  br i1 %163, label %assert_end84, label %assert_fail83, !dbg !15, !prof !16

assert_fail83:                                    ; preds = %assert_end82
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.45, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end84:                                     ; preds = %assert_end82
  %164 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, i64 16, !dbg !15
  %165 = load i64, ptr %164, align 8, !dbg !15
  %166 = icmp eq i64 %165, 3, !dbg !15
  br i1 %166, label %assert_end86, label %assert_fail85, !dbg !15, !prof !16

assert_fail85:                                    ; preds = %assert_end84
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.46, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end86:                                     ; preds = %assert_end84
  %167 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_p_conv_weight_shape, i64 24, !dbg !15
  %168 = load i64, ptr %167, align 8, !dbg !15
  %169 = icmp eq i64 %168, 3, !dbg !15
  br i1 %169, label %assert_end88, label %assert_fail87, !dbg !15, !prof !16

assert_fail87:                                    ; preds = %assert_end86
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.47, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end88:                                     ; preds = %assert_end86
  %170 = getelementptr inbounds nuw i8, ptr %p_p_conv_weight, i64 40, !dbg !15
  %171 = load i64, ptr %170, align 8, !dbg !15
  %172 = icmp eq i64 %171, 0, !dbg !15
  br i1 %172, label %assert_end90, label %assert_fail89, !dbg !15, !prof !16

assert_fail89:                                    ; preds = %assert_end88
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.48, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end90:                                     ; preds = %assert_end88
  %173 = load i64, ptr %fused_conv2d_add_relu.p_lv1_shape, align 8, !dbg !15
  %174 = icmp eq i64 %173, 1, !dbg !15
  br i1 %174, label %assert_end92, label %assert_fail91, !dbg !15, !prof !16

assert_fail91:                                    ; preds = %assert_end90
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.49, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end92:                                     ; preds = %assert_end90
  %175 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_lv1_shape, i64 8, !dbg !15
  %176 = load i64, ptr %175, align 8, !dbg !15
  %177 = icmp eq i64 %176, 8, !dbg !15
  br i1 %177, label %assert_end94, label %assert_fail93, !dbg !15, !prof !16

assert_fail93:                                    ; preds = %assert_end92
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.50, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !15
  br label %common.ret, !dbg !15

assert_end94:                                     ; preds = %assert_end92
  %178 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_lv1_shape, i64 16, !dbg !15
  %179 = load i64, ptr %178, align 8, !dbg !15
  %180 = icmp eq i64 %179, 1, !dbg !15
  br i1 %180, label %assert_end96, label %assert_fail95, !dbg !15, !prof !16

assert_fail95:                                    ; preds = %assert_end94
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.51, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end96:                                     ; preds = %assert_end94
  %181 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_lv1_shape, i64 24, !dbg !15
  %182 = load i64, ptr %181, align 8, !dbg !15
  %183 = icmp eq i64 %182, 1, !dbg !15
  br i1 %183, label %assert_end98, label %assert_fail97, !dbg !15, !prof !16

assert_fail97:                                    ; preds = %assert_end96
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.52, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end98:                                     ; preds = %assert_end96
  %184 = getelementptr inbounds nuw i8, ptr %p_lv1, i64 40, !dbg !15
  %185 = load i64, ptr %184, align 8, !dbg !15
  %186 = icmp eq i64 %185, 0, !dbg !15
  br i1 %186, label %assert_end100, label %assert_fail99, !dbg !15, !prof !16

assert_fail99:                                    ; preds = %assert_end98
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.53, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end100:                                    ; preds = %assert_end98
  %187 = load i64, ptr %fused_conv2d_add_relu.p_output0_shape, align 8, !dbg !15
  %188 = icmp eq i64 %187, 1, !dbg !15
  br i1 %188, label %assert_end102, label %assert_fail101, !dbg !15, !prof !16

assert_fail101:                                   ; preds = %assert_end100
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.54, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end102:                                    ; preds = %assert_end100
  %189 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_shape, i64 8, !dbg !15
  %190 = load i64, ptr %189, align 8, !dbg !15
  %191 = icmp eq i64 %190, 8, !dbg !15
  br i1 %191, label %assert_end104, label %assert_fail103, !dbg !15, !prof !16

assert_fail103:                                   ; preds = %assert_end102
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.55, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !15
  br label %common.ret, !dbg !15

assert_end104:                                    ; preds = %assert_end102
  %192 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_shape, i64 16, !dbg !15
  %193 = load i64, ptr %192, align 8, !dbg !15
  %194 = icmp eq i64 %193, 16, !dbg !15
  br i1 %194, label %assert_end106, label %assert_fail105, !dbg !15, !prof !16

assert_fail105:                                   ; preds = %assert_end104
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.56, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !15
  br label %common.ret, !dbg !15

assert_end106:                                    ; preds = %assert_end104
  %195 = getelementptr inbounds nuw i8, ptr %fused_conv2d_add_relu.p_output0_shape, i64 24, !dbg !15
  %196 = load i64, ptr %195, align 8, !dbg !15
  %197 = icmp eq i64 %196, 16, !dbg !15
  br i1 %197, label %assert_end108, label %assert_fail107, !dbg !15, !prof !16

assert_fail107:                                   ; preds = %assert_end106
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.57, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !15
  br label %common.ret, !dbg !15

assert_end108:                                    ; preds = %assert_end106
  %198 = getelementptr inbounds nuw i8, ptr %p_output0, i64 40, !dbg !15
  %199 = load i64, ptr %198, align 8, !dbg !15
  %200 = icmp eq i64 %199, 0, !dbg !15
  br i1 %200, label %assert_end110, label %assert_fail109, !dbg !15, !prof !16

assert_fail109:                                   ; preds = %assert_end108
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.58, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end110:                                    ; preds = %assert_end108
  %201 = tail call fastcc i32 @fused_conv2d_add_relu_compute_(ptr nonnull %x, ptr nonnull %p_conv_weight, ptr nonnull %lv1, ptr nonnull %compute), !dbg !15
  br label %common.ret, !dbg !15
}

define dllexport i32 @__tvm_ffi_fused_matmul_add1_gelu(ptr noalias readnone captures(none) %self_handle, ptr noalias readonly captures(address_is_null) %args, i32 %num_args, ptr noalias readnone captures(none) %result) local_unnamed_addr #0 !dbg !42 {
entry:
    #dbg_value(ptr %self_handle, !44, !DIExpression(), !48)
    #dbg_value(ptr %args, !45, !DIExpression(), !48)
    #dbg_value(i32 %num_args, !46, !DIExpression(), !48)
    #dbg_value(ptr %result, !47, !DIExpression(), !48)
  %0 = icmp eq i32 %num_args, 4, !dbg !48
  br i1 %0, label %assert_end, label %assert_fail, !dbg !48, !prof !16

common.ret:                                       ; preds = %assert_end92, %assert_fail91, %assert_fail89, %assert_fail87, %assert_fail85, %assert_fail83, %assert_fail81, %assert_fail79, %assert_fail77, %assert_fail75, %assert_fail73, %assert_fail71, %assert_fail69, %assert_fail67, %assert_fail65, %assert_fail61, %assert_fail59, %assert_fail57, %assert_fail53, %assert_fail51, %assert_fail49, %assert_fail45, %assert_fail43, %assert_fail41, %assert_fail39, %assert_fail37, %assert_fail35, %assert_fail33, %assert_fail31, %assert_fail29, %assert_fail27, %assert_fail25, %assert_fail23, %assert_fail21, %assert_fail19, %assert_fail17, %assert_fail15, %assert_fail13, %assert_fail11, %assert_fail9, %assert_fail7, %assert_fail5, %assert_fail3, %assert_fail1, %assert_fail
  %common.ret.op = phi i32 [ -1, %assert_fail ], [ -1, %assert_fail1 ], [ -1, %assert_fail3 ], [ -1, %assert_fail5 ], [ -1, %assert_fail7 ], [ -1, %assert_fail9 ], [ -1, %assert_fail11 ], [ -1, %assert_fail13 ], [ -1, %assert_fail15 ], [ -1, %assert_fail17 ], [ -1, %assert_fail19 ], [ -1, %assert_fail21 ], [ -1, %assert_fail23 ], [ -1, %assert_fail25 ], [ -1, %assert_fail27 ], [ -1, %assert_fail29 ], [ -1, %assert_fail31 ], [ -1, %assert_fail33 ], [ -1, %assert_fail35 ], [ -1, %assert_fail37 ], [ -1, %assert_fail39 ], [ -1, %assert_fail41 ], [ -1, %assert_fail43 ], [ -1, %assert_fail45 ], [ -1, %assert_fail49 ], [ -1, %assert_fail51 ], [ -1, %assert_fail53 ], [ -1, %assert_fail57 ], [ -1, %assert_fail59 ], [ -1, %assert_fail61 ], [ -1, %assert_fail65 ], [ -1, %assert_fail67 ], [ -1, %assert_fail69 ], [ -1, %assert_fail71 ], [ -1, %assert_fail73 ], [ -1, %assert_fail75 ], [ -1, %assert_fail77 ], [ -1, %assert_fail79 ], [ -1, %assert_fail81 ], [ -1, %assert_fail83 ], [ -1, %assert_fail85 ], [ -1, %assert_fail87 ], [ -1, %assert_fail89 ], [ -1, %assert_fail91 ], [ %149, %assert_end92 ]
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
  %149 = tail call fastcc i32 @fused_matmul_add1_gelu_compute_(ptr nonnull %lv4, ptr nonnull %lv5, ptr nonnull %p_fc_bias, ptr nonnull %T_multiply), !dbg !48
  br label %common.ret, !dbg !48
}

define dllexport i32 @__tvm_ffi_mean(ptr noalias readnone captures(none) %self_handle, ptr noalias readonly captures(address_is_null) %args, i32 %num_args, ptr noalias readnone captures(none) %result) local_unnamed_addr #0 !dbg !70 {
entry:
    #dbg_value(ptr %self_handle, !72, !DIExpression(), !76)
    #dbg_value(ptr %args, !73, !DIExpression(), !76)
    #dbg_value(i32 %num_args, !74, !DIExpression(), !76)
    #dbg_value(ptr %result, !75, !DIExpression(), !76)
  %0 = icmp eq i32 %num_args, 2, !dbg !76
  br i1 %0, label %assert_end, label %assert_fail, !dbg !76, !prof !16

common.ret:                                       ; preds = %assert_end50, %assert_fail49, %assert_fail47, %assert_fail45, %assert_fail43, %assert_fail41, %assert_fail39, %assert_fail37, %assert_fail35, %assert_fail33, %assert_fail31, %assert_fail29, %assert_fail25, %assert_fail23, %assert_fail21, %assert_fail19, %assert_fail17, %assert_fail15, %assert_fail13, %assert_fail11, %assert_fail9, %assert_fail7, %assert_fail5, %assert_fail3, %assert_fail1, %assert_fail
  %common.ret.op = phi i32 [ -1, %assert_fail ], [ -1, %assert_fail1 ], [ -1, %assert_fail3 ], [ -1, %assert_fail5 ], [ -1, %assert_fail7 ], [ -1, %assert_fail9 ], [ -1, %assert_fail11 ], [ -1, %assert_fail13 ], [ -1, %assert_fail15 ], [ -1, %assert_fail17 ], [ -1, %assert_fail19 ], [ -1, %assert_fail21 ], [ -1, %assert_fail23 ], [ -1, %assert_fail25 ], [ -1, %assert_fail29 ], [ -1, %assert_fail31 ], [ -1, %assert_fail33 ], [ -1, %assert_fail35 ], [ -1, %assert_fail37 ], [ -1, %assert_fail39 ], [ -1, %assert_fail41 ], [ -1, %assert_fail43 ], [ -1, %assert_fail45 ], [ -1, %assert_fail47 ], [ -1, %assert_fail49 ], [ %88, %assert_end50 ]
  ret i32 %common.ret.op, !dbg !76

assert_fail:                                      ; preds = %entry
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.1, ptr nonnull @.str.13, ptr nonnull @.str.3, ptr nonnull @.str.4, ptr nonnull @.str.80, ptr nonnull @.str.6), !dbg !76
  br label %common.ret, !dbg !76

assert_end:                                       ; preds = %entry
  %.not = icmp eq ptr %args, null, !dbg !76
  br i1 %.not, label %assert_fail1, label %assert_end2, !dbg !76, !prof !17

assert_fail1:                                     ; preds = %assert_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 4, ptr nonnull @.str.7, ptr nonnull @.str.4, ptr nonnull @.str.80, ptr nonnull @.str.6, ptr null, ptr null), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !76
  br label %common.ret, !dbg !76

assert_end8:                                      ; preds = %assert_end6
  %10 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 16, !dbg !76
  %11 = load i32, ptr %10, align 4, !dbg !76
  %12 = icmp eq i32 %11, 4, !dbg !76
  br i1 %12, label %assert_end10, label %assert_fail9, !dbg !76, !prof !16

assert_fail9:                                     ; preds = %assert_end8
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.81, ptr nonnull @.str.18, ptr nonnull @.str.9, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.81, ptr nonnull @.str.19, ptr nonnull @.str.9, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.81, ptr nonnull @.str.21, ptr nonnull @.str.9, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !76
  br label %common.ret, !dbg !76

assert_end16:                                     ; preds = %assert_end14
  %30 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 16, !dbg !76
  %31 = load i32, ptr %30, align 4, !dbg !76
  %32 = icmp eq i32 %31, 2, !dbg !76
  br i1 %32, label %assert_end18, label %assert_fail17, !dbg !76, !prof !16

assert_fail17:                                    ; preds = %assert_end16
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.82, ptr nonnull @.str.18, ptr nonnull @.str.12, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.82, ptr nonnull @.str.19, ptr nonnull @.str.12, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.82, ptr nonnull @.str.21, ptr nonnull @.str.12, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.81, ptr nonnull @.str.26, ptr nonnull @.str.9, ptr nonnull @.str.80, ptr nonnull @.str.27, ptr null), !dbg !76
  br label %common.ret, !dbg !76

assert_fail25:                                    ; preds = %if_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.81, ptr nonnull @.str.28, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.80, ptr nonnull @.str.29), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.82, ptr nonnull @.str.26, ptr nonnull @.str.12, ptr nonnull @.str.80, ptr nonnull @.str.27, ptr null), !dbg !76
  br label %common.ret, !dbg !76

assert_fail31:                                    ; preds = %if_end28
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.83, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.80, ptr nonnull @.str.32, ptr nonnull @.str.84), !dbg !76
  br label %common.ret, !dbg !76

assert_end32:                                     ; preds = %if_end28
  %.not57 = icmp eq ptr %T_divide, null, !dbg !76
  br i1 %.not57, label %assert_fail33, label %assert_end34, !dbg !76, !prof !17

assert_fail33:                                    ; preds = %assert_end32
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.82, ptr nonnull @.str.28, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.80, ptr nonnull @.str.29), !dbg !76
  br label %common.ret, !dbg !76

assert_end34:                                     ; preds = %assert_end32
  %66 = load i64, ptr %mean.var_lv3_shape, align 8, !dbg !76
  %67 = icmp eq i64 %66, 1, !dbg !76
  br i1 %67, label %assert_end36, label %assert_fail35, !dbg !76, !prof !16

assert_fail35:                                    ; preds = %assert_end34
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.85, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !76
  br label %common.ret, !dbg !76

assert_end36:                                     ; preds = %assert_end34
  %68 = getelementptr inbounds nuw i8, ptr %mean.var_lv3_shape, i64 8, !dbg !76
  %69 = load i64, ptr %68, align 8, !dbg !76
  %70 = icmp eq i64 %69, 8, !dbg !76
  br i1 %70, label %assert_end38, label %assert_fail37, !dbg !76, !prof !16

assert_fail37:                                    ; preds = %assert_end36
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.86, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !76
  br label %common.ret, !dbg !76

assert_end38:                                     ; preds = %assert_end36
  %71 = getelementptr inbounds nuw i8, ptr %mean.var_lv3_shape, i64 16, !dbg !76
  %72 = load i64, ptr %71, align 8, !dbg !76
  %73 = icmp eq i64 %72, 16, !dbg !76
  br i1 %73, label %assert_end40, label %assert_fail39, !dbg !76, !prof !16

assert_fail39:                                    ; preds = %assert_end38
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.87, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !76
  br label %common.ret, !dbg !76

assert_end40:                                     ; preds = %assert_end38
  %74 = getelementptr inbounds nuw i8, ptr %mean.var_lv3_shape, i64 24, !dbg !76
  %75 = load i64, ptr %74, align 8, !dbg !76
  %76 = icmp eq i64 %75, 16, !dbg !76
  br i1 %76, label %assert_end42, label %assert_fail41, !dbg !76, !prof !16

assert_fail41:                                    ; preds = %assert_end40
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.88, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.40), !dbg !76
  br label %common.ret, !dbg !76

assert_end42:                                     ; preds = %assert_end40
  %77 = getelementptr inbounds nuw i8, ptr %var_lv3, i64 40, !dbg !76
  %78 = load i64, ptr %77, align 8, !dbg !76
  %79 = icmp eq i64 %78, 0, !dbg !76
  br i1 %79, label %assert_end44, label %assert_fail43, !dbg !76, !prof !16

assert_fail43:                                    ; preds = %assert_end42
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.89, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !76
  br label %common.ret, !dbg !76

assert_end44:                                     ; preds = %assert_end42
  %80 = load i64, ptr %mean.var_T_divide_shape, align 8, !dbg !76
  %81 = icmp eq i64 %80, 1, !dbg !76
  br i1 %81, label %assert_end46, label %assert_fail45, !dbg !76, !prof !16

assert_fail45:                                    ; preds = %assert_end44
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.90, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !76
  br label %common.ret, !dbg !76

assert_end46:                                     ; preds = %assert_end44
  %82 = getelementptr inbounds nuw i8, ptr %mean.var_T_divide_shape, i64 8, !dbg !76
  %83 = load i64, ptr %82, align 8, !dbg !76
  %84 = icmp eq i64 %83, 8, !dbg !76
  br i1 %84, label %assert_end48, label %assert_fail47, !dbg !76, !prof !16

assert_fail47:                                    ; preds = %assert_end46
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.91, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !76
  br label %common.ret, !dbg !76

assert_end48:                                     ; preds = %assert_end46
  %85 = getelementptr inbounds nuw i8, ptr %var_T_divide, i64 40, !dbg !76
  %86 = load i64, ptr %85, align 8, !dbg !76
  %87 = icmp eq i64 %86, 0, !dbg !76
  br i1 %87, label %assert_end50, label %assert_fail49, !dbg !76, !prof !16

assert_fail49:                                    ; preds = %assert_end48
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.92, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.80, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !76
  br label %common.ret, !dbg !76

assert_end50:                                     ; preds = %assert_end48
  %88 = tail call fastcc i32 @mean_compute_(ptr nonnull %lv3, ptr nonnull %T_divide), !dbg !76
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.1, ptr nonnull @.str.13, ptr nonnull @.str.3, ptr nonnull @.str.4, ptr nonnull @.str.94, ptr nonnull @.str.6), !dbg !94
  br label %common.ret, !dbg !94

assert_end:                                       ; preds = %entry
  %.not = icmp eq ptr %args, null, !dbg !94
  br i1 %.not, label %assert_fail1, label %assert_end2, !dbg !94, !prof !17

assert_fail1:                                     ; preds = %assert_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 4, ptr nonnull @.str.7, ptr nonnull @.str.4, ptr nonnull @.str.94, ptr nonnull @.str.6, ptr null, ptr null), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !94
  br label %common.ret, !dbg !94

assert_end8:                                      ; preds = %assert_end6
  %10 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 16, !dbg !94
  %11 = load i32, ptr %10, align 4, !dbg !94
  %12 = icmp eq i32 %11, 1, !dbg !94
  br i1 %12, label %assert_end10, label %assert_fail9, !dbg !94, !prof !16

assert_fail9:                                     ; preds = %assert_end8
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.95, ptr nonnull @.str.18, ptr nonnull @.str.9, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.95, ptr nonnull @.str.19, ptr nonnull @.str.9, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.95, ptr nonnull @.str.21, ptr nonnull @.str.9, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !94
  br label %common.ret, !dbg !94

assert_end16:                                     ; preds = %assert_end14
  %30 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 16, !dbg !94
  %31 = load i32, ptr %30, align 4, !dbg !94
  %32 = icmp eq i32 %31, 4, !dbg !94
  br i1 %32, label %assert_end18, label %assert_fail17, !dbg !94, !prof !16

assert_fail17:                                    ; preds = %assert_end16
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.96, ptr nonnull @.str.18, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.96, ptr nonnull @.str.19, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.96, ptr nonnull @.str.21, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.95, ptr nonnull @.str.26, ptr nonnull @.str.9, ptr nonnull @.str.94, ptr nonnull @.str.27, ptr null), !dbg !94
  br label %common.ret, !dbg !94

assert_fail25:                                    ; preds = %if_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.95, ptr nonnull @.str.28, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.94, ptr nonnull @.str.29), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.96, ptr nonnull @.str.26, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.27, ptr null), !dbg !94
  br label %common.ret, !dbg !94

assert_fail31:                                    ; preds = %if_end28
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.97, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.32, ptr nonnull @.str.98), !dbg !94
  br label %common.ret, !dbg !94

assert_end32:                                     ; preds = %if_end28
  %.not55 = icmp eq ptr %T_reshape, null, !dbg !94
  br i1 %.not55, label %assert_fail33, label %assert_end34, !dbg !94, !prof !17

assert_fail33:                                    ; preds = %assert_end32
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.96, ptr nonnull @.str.28, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.94, ptr nonnull @.str.29), !dbg !94
  br label %common.ret, !dbg !94

assert_end34:                                     ; preds = %assert_end32
  %57 = load i64, ptr %reshape.var_p_conv_bias_shape, align 8, !dbg !94
  %58 = icmp eq i64 %57, 8, !dbg !94
  br i1 %58, label %assert_end36, label %assert_fail35, !dbg !94, !prof !16

assert_fail35:                                    ; preds = %assert_end34
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.99, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !94
  br label %common.ret, !dbg !94

assert_end36:                                     ; preds = %assert_end34
  %59 = getelementptr inbounds nuw i8, ptr %var_p_conv_bias, i64 40, !dbg !94
  %60 = load i64, ptr %59, align 8, !dbg !94
  %61 = icmp eq i64 %60, 0, !dbg !94
  br i1 %61, label %assert_end38, label %assert_fail37, !dbg !94, !prof !16

assert_fail37:                                    ; preds = %assert_end36
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.100, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !94
  br label %common.ret, !dbg !94

assert_end38:                                     ; preds = %assert_end36
  %62 = load i64, ptr %reshape.var_T_reshape_shape, align 8, !dbg !94
  %63 = icmp eq i64 %62, 1, !dbg !94
  br i1 %63, label %assert_end40, label %assert_fail39, !dbg !94, !prof !16

assert_fail39:                                    ; preds = %assert_end38
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.101, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !94
  br label %common.ret, !dbg !94

assert_end40:                                     ; preds = %assert_end38
  %64 = getelementptr inbounds nuw i8, ptr %reshape.var_T_reshape_shape, i64 8, !dbg !94
  %65 = load i64, ptr %64, align 8, !dbg !94
  %66 = icmp eq i64 %65, 8, !dbg !94
  br i1 %66, label %assert_end42, label %assert_fail41, !dbg !94, !prof !16

assert_fail41:                                    ; preds = %assert_end40
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.102, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !94
  br label %common.ret, !dbg !94

assert_end42:                                     ; preds = %assert_end40
  %67 = getelementptr inbounds nuw i8, ptr %reshape.var_T_reshape_shape, i64 16, !dbg !94
  %68 = load i64, ptr %67, align 8, !dbg !94
  %69 = icmp eq i64 %68, 1, !dbg !94
  br i1 %69, label %assert_end44, label %assert_fail43, !dbg !94, !prof !16

assert_fail43:                                    ; preds = %assert_end42
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.103, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !94
  br label %common.ret, !dbg !94

assert_end44:                                     ; preds = %assert_end42
  %70 = getelementptr inbounds nuw i8, ptr %reshape.var_T_reshape_shape, i64 24, !dbg !94
  %71 = load i64, ptr %70, align 8, !dbg !94
  %72 = icmp eq i64 %71, 1, !dbg !94
  br i1 %72, label %assert_end46, label %assert_fail45, !dbg !94, !prof !16

assert_fail45:                                    ; preds = %assert_end44
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.104, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !94
  br label %common.ret, !dbg !94

assert_end46:                                     ; preds = %assert_end44
  %73 = getelementptr inbounds nuw i8, ptr %var_T_reshape, i64 40, !dbg !94
  %74 = load i64, ptr %73, align 8, !dbg !94
  %75 = icmp eq i64 %74, 0, !dbg !94
  br i1 %75, label %assert_end48, label %assert_fail47, !dbg !94, !prof !16

assert_fail47:                                    ; preds = %assert_end46
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.105, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.94, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !94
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.1, ptr nonnull @.str.13, ptr nonnull @.str.3, ptr nonnull @.str.4, ptr nonnull @.str.106, ptr nonnull @.str.6), !dbg !112
  br label %common.ret, !dbg !112

assert_end:                                       ; preds = %entry
  %.not = icmp eq ptr %args, null, !dbg !112
  br i1 %.not, label %assert_fail1, label %assert_end2, !dbg !112, !prof !17

assert_fail1:                                     ; preds = %assert_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 4, ptr nonnull @.str.7, ptr nonnull @.str.4, ptr nonnull @.str.106, ptr nonnull @.str.6, ptr null, ptr null), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !112
  br label %common.ret, !dbg !112

assert_end8:                                      ; preds = %assert_end6
  %10 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 16, !dbg !112
  %11 = load i32, ptr %10, align 4, !dbg !112
  %12 = icmp eq i32 %11, 2, !dbg !112
  br i1 %12, label %assert_end10, label %assert_fail9, !dbg !112, !prof !16

assert_fail9:                                     ; preds = %assert_end8
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.107, ptr nonnull @.str.18, ptr nonnull @.str.9, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.107, ptr nonnull @.str.19, ptr nonnull @.str.9, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.107, ptr nonnull @.str.21, ptr nonnull @.str.9, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !112
  br label %common.ret, !dbg !112

assert_end16:                                     ; preds = %assert_end14
  %30 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 16, !dbg !112
  %31 = load i32, ptr %30, align 4, !dbg !112
  %32 = icmp eq i32 %31, 2, !dbg !112
  br i1 %32, label %assert_end18, label %assert_fail17, !dbg !112, !prof !16

assert_fail17:                                    ; preds = %assert_end16
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.108, ptr nonnull @.str.18, ptr nonnull @.str.12, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.108, ptr nonnull @.str.19, ptr nonnull @.str.12, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.108, ptr nonnull @.str.21, ptr nonnull @.str.12, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.107, ptr nonnull @.str.26, ptr nonnull @.str.9, ptr nonnull @.str.106, ptr nonnull @.str.27, ptr null), !dbg !112
  br label %common.ret, !dbg !112

assert_fail25:                                    ; preds = %if_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.107, ptr nonnull @.str.28, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.106, ptr nonnull @.str.29), !dbg !112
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
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.108, ptr nonnull @.str.26, ptr nonnull @.str.12, ptr nonnull @.str.106, ptr nonnull @.str.27, ptr null), !dbg !112
  br label %common.ret, !dbg !112

assert_fail31:                                    ; preds = %if_end28
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.109, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.106, ptr nonnull @.str.32, ptr nonnull @.str.110), !dbg !112
  br label %common.ret, !dbg !112

assert_end32:                                     ; preds = %if_end28
  %.not53 = icmp eq ptr %T_transpose, null, !dbg !112
  br i1 %.not53, label %assert_fail33, label %assert_end34, !dbg !112, !prof !17

assert_fail33:                                    ; preds = %assert_end32
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.108, ptr nonnull @.str.28, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.106, ptr nonnull @.str.29), !dbg !112
  br label %common.ret, !dbg !112

assert_end34:                                     ; preds = %assert_end32
  %64 = load i64, ptr %transpose.var_p_fc_weight_shape, align 8, !dbg !112
  %65 = icmp eq i64 %64, 4, !dbg !112
  br i1 %65, label %assert_end36, label %assert_fail35, !dbg !112, !prof !16

assert_fail35:                                    ; preds = %assert_end34
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.111, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !112
  br label %common.ret, !dbg !112

assert_end36:                                     ; preds = %assert_end34
  %66 = getelementptr inbounds nuw i8, ptr %transpose.var_p_fc_weight_shape, i64 8, !dbg !112
  %67 = load i64, ptr %66, align 8, !dbg !112
  %68 = icmp eq i64 %67, 8, !dbg !112
  br i1 %68, label %assert_end38, label %assert_fail37, !dbg !112, !prof !16

assert_fail37:                                    ; preds = %assert_end36
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.112, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !112
  br label %common.ret, !dbg !112

assert_end38:                                     ; preds = %assert_end36
  %69 = getelementptr inbounds nuw i8, ptr %var_p_fc_weight, i64 40, !dbg !112
  %70 = load i64, ptr %69, align 8, !dbg !112
  %71 = icmp eq i64 %70, 0, !dbg !112
  br i1 %71, label %assert_end40, label %assert_fail39, !dbg !112, !prof !16

assert_fail39:                                    ; preds = %assert_end38
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.113, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !112
  br label %common.ret, !dbg !112

assert_end40:                                     ; preds = %assert_end38
  %72 = load i64, ptr %transpose.var_T_transpose_shape, align 8, !dbg !112
  %73 = icmp eq i64 %72, 8, !dbg !112
  br i1 %73, label %assert_end42, label %assert_fail41, !dbg !112, !prof !16

assert_fail41:                                    ; preds = %assert_end40
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.114, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.44), !dbg !112
  br label %common.ret, !dbg !112

assert_end42:                                     ; preds = %assert_end40
  %74 = getelementptr inbounds nuw i8, ptr %transpose.var_T_transpose_shape, i64 8, !dbg !112
  %75 = load i64, ptr %74, align 8, !dbg !112
  %76 = icmp eq i64 %75, 4, !dbg !112
  br i1 %76, label %assert_end44, label %assert_fail43, !dbg !112, !prof !16

assert_fail43:                                    ; preds = %assert_end42
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.115, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !112
  br label %common.ret, !dbg !112

assert_end44:                                     ; preds = %assert_end42
  %77 = getelementptr inbounds nuw i8, ptr %var_T_transpose, i64 40, !dbg !112
  %78 = load i64, ptr %77, align 8, !dbg !112
  %79 = icmp eq i64 %78, 0, !dbg !112
  br i1 %79, label %assert_end46, label %assert_fail45, !dbg !112, !prof !16

assert_fail45:                                    ; preds = %assert_end44
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.116, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.106, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !112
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
define internal fastcc i32 @fused_conv2d_add_relu_compute_(ptr noalias align 64 %x, ptr noalias align 64 %p_conv_weight, ptr noalias align 64 %lv1, ptr noalias align 64 %compute) unnamed_addr #3 !dbg !124 {
entry:
    #dbg_value(ptr %x, !128, !DIExpression(), !132)
    #dbg_value(ptr %p_conv_weight, !129, !DIExpression(), !132)
    #dbg_value(ptr %lv1, !130, !DIExpression(), !132)
    #dbg_value(ptr %compute, !131, !DIExpression(), !132)
  %0 = alloca %closure_loop_parallel_ax0_ax1_ax2_fused, align 8, !dbg !132
  store ptr %x, ptr %0, align 8, !dbg !132
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !132
  store ptr %p_conv_weight, ptr %1, align 8, !dbg !132
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !132
  store ptr %lv1, ptr %2, align 8, !dbg !132
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !132
  store ptr %compute, ptr %3, align 8, !dbg !132
  %4 = load ptr, ptr @__TVMBackendParallelLaunch, align 8, !dbg !132, !tbaa !133
  %5 = call i32 %4(ptr nonnull @__tvm_parallel_lambda, ptr nonnull %0, i32 0), !dbg !132
  ret i32 %5, !dbg !132
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none)
define private noundef i32 @__tvm_parallel_lambda(i32 %task_id, ptr readonly captures(none) %0, ptr readonly captures(none) %1) #4 {
parallel_closure_entry:
  %x = load ptr, ptr %1, align 8, !dbg !132
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !132
  %p_conv_weight = load ptr, ptr %2, align 8, !dbg !132
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !132
  %lv1 = load ptr, ptr %3, align 8, !dbg !132
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !132
  %compute = load ptr, ptr %4, align 8, !dbg !132
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !132
  %num_task = load i32, ptr %5, align 4, !dbg !132
  %6 = add nsw i32 %num_task, 2047, !dbg !132
  %7 = sdiv i32 %6, %num_task, !dbg !132
  %8 = add nsw i32 %task_id, 1, !dbg !132
  %9 = mul nsw i32 %7, %8, !dbg !132
  %10 = tail call i32 @llvm.smin.i32(i32 %9, i32 2048), !dbg !132
  %11 = mul nsw i32 %7, %task_id, !dbg !132
    #dbg_value(i32 poison, !136, !DIExpression(), !132)
  %12 = icmp slt i32 %11, %10, !dbg !132
  br i1 %12, label %for_begin_ax0.preheader.preheader, label %for_end_ax0_ax1_ax2_fused, !dbg !132, !prof !137

for_begin_ax0.preheader.preheader:                ; preds = %parallel_closure_entry
    #dbg_value(i32 %11, !136, !DIExpression(), !132)
  %13 = sext i32 %11 to i64, !dbg !132
  br label %for_begin_ax0.preheader, !dbg !132

for_begin_ax0.preheader:                          ; preds = %for_begin_ax0.preheader.preheader, %if_end.2.2.2
  %indvars.iv = phi i64 [ %13, %for_begin_ax0.preheader.preheader ], [ %indvars.iv.next, %if_end.2.2.2 ]
    #dbg_value(i64 %indvars.iv, !136, !DIExpression(), !132)
  %14 = trunc nsw i64 %indvars.iv to i32
  %15 = and i32 %14, 15
  %cse_v1 = lshr i32 %14, 4
  %16 = and i32 %cse_v1, 15
  %cse_v6 = add nsw i32 %16, -1
  %cse_v5 = add nsw i32 %15, -1
    #dbg_value(i32 0, !138, !DIExpression(), !132)
  %17 = and i64 %indvars.iv, 255, !dbg !132
    #dbg_value(i64 0, !138, !DIExpression(), !132)
    #dbg_value(i64 0, !139, !DIExpression(), !132)
    #dbg_value(i64 0, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %18 = or i32 %cse_v5, %cse_v6, !dbg !132
  %19 = icmp ult i32 %18, 16, !dbg !132
  br i1 %19, label %if_end.thread, label %if_end, !dbg !132

for_end_ax0_ax1_ax2_fused:                        ; preds = %if_end.2.2.2, %parallel_closure_entry
  ret i32 0, !dbg !132

if_end.thread:                                    ; preds = %for_begin_ax0.preheader
  %20 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %21 = getelementptr i8, ptr %20, i64 -68, !dbg !132
  %22 = load float, ptr %21, align 4, !dbg !132, !tbaa !144
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br label %if_then.1, !dbg !132

if_end:                                           ; preds = %for_begin_ax0.preheader
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %23 = icmp ult i32 %cse_v6, 16, !dbg !132
  br i1 %23, label %if_then.1, label %if_end.1, !dbg !132

if_then.1:                                        ; preds = %if_end.thread, %if_end
  %24 = phi float [ %22, %if_end.thread ], [ 0.000000e+00, %if_end ]
  %25 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %26 = getelementptr i8, ptr %25, i64 -64, !dbg !132
  %27 = load float, ptr %26, align 4, !dbg !132, !tbaa !144
  br label %if_end.1, !dbg !132

if_end.1:                                         ; preds = %if_then.1, %if_end
  %28 = phi i1 [ true, %if_then.1 ], [ false, %if_end ]
  %29 = phi float [ %24, %if_then.1 ], [ 0.000000e+00, %if_end ]
  %30 = phi float [ %27, %if_then.1 ], [ 0.000000e+00, %if_end ], !dbg !132
    #dbg_value(i64 2, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %31 = add nuw nsw i32 %15, 1, !dbg !132
  %32 = or i32 %31, %cse_v6, !dbg !132
  %33 = icmp ult i32 %32, 16, !dbg !132
  br i1 %33, label %if_then.2, label %if_end.2, !dbg !132

if_then.2:                                        ; preds = %if_end.1
  %34 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %35 = getelementptr i8, ptr %34, i64 -60, !dbg !132
  %36 = load float, ptr %35, align 4, !dbg !132, !tbaa !144
  br label %if_end.2, !dbg !132

if_end.2:                                         ; preds = %if_then.2, %if_end.1
  %37 = phi float [ %36, %if_then.2 ], [ 0.000000e+00, %if_end.1 ], !dbg !132
    #dbg_value(i64 1, !139, !DIExpression(), !132)
    #dbg_value(i64 0, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %38 = icmp ult i32 %cse_v5, 16, !dbg !132
  %39 = getelementptr float, ptr %x, i64 %17, !dbg !132
  br i1 %38, label %if_end.1.1, label %if_end.1.1.thread, !dbg !132

if_end.1.1.thread:                                ; preds = %if_end.2
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %40 = load float, ptr %39, align 4, !dbg !132, !tbaa !144
    #dbg_value(i64 2, !140, !DIExpression(), !132)
  br label %if_then.2.1, !dbg !132

if_end.1.1:                                       ; preds = %if_end.2
  %41 = getelementptr i8, ptr %39, i64 -4, !dbg !132
  %42 = load float, ptr %41, align 4, !dbg !132, !tbaa !144
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %43 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %44 = load float, ptr %43, align 4, !dbg !132, !tbaa !144
    #dbg_value(i64 2, !140, !DIExpression(), !132)
  %.not = icmp eq i32 %15, 15, !dbg !132
  br i1 %.not, label %if_end.2.1, label %if_then.2.1, !dbg !132

if_then.2.1:                                      ; preds = %if_end.1.1.thread, %if_end.1.1
  %45 = phi float [ %40, %if_end.1.1.thread ], [ %44, %if_end.1.1 ]
  %46 = phi float [ 0.000000e+00, %if_end.1.1.thread ], [ %42, %if_end.1.1 ]
  %47 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %48 = getelementptr i8, ptr %47, i64 4, !dbg !132
  %49 = load float, ptr %48, align 4, !dbg !132, !tbaa !144
  br label %if_end.2.1, !dbg !132

if_end.2.1:                                       ; preds = %if_then.2.1, %if_end.1.1
  %.not51 = phi i1 [ false, %if_then.2.1 ], [ true, %if_end.1.1 ]
  %50 = phi float [ %45, %if_then.2.1 ], [ %44, %if_end.1.1 ]
  %51 = phi float [ %46, %if_then.2.1 ], [ %42, %if_end.1.1 ]
  %52 = phi float [ %49, %if_then.2.1 ], [ 0.000000e+00, %if_end.1.1 ], !dbg !132
    #dbg_value(i64 3, !140, !DIExpression(), !132)
    #dbg_value(i64 2, !139, !DIExpression(), !132)
  %53 = add nuw nsw i32 %16, 1
    #dbg_value(i64 0, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %54 = or i32 %cse_v5, %53, !dbg !132
  %55 = icmp ult i32 %54, 16, !dbg !132
  br i1 %55, label %if_then.221, label %if_end.222, !dbg !132

if_then.221:                                      ; preds = %if_end.2.1
  %56 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %57 = getelementptr i8, ptr %56, i64 60, !dbg !132
  %58 = load float, ptr %57, align 4, !dbg !132, !tbaa !144
  br label %if_end.222, !dbg !132

if_end.222:                                       ; preds = %if_then.221, %if_end.2.1
  %59 = phi float [ %58, %if_then.221 ], [ 0.000000e+00, %if_end.2.1 ], !dbg !132
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %.not48 = icmp eq i32 %16, 15, !dbg !132
  br i1 %.not48, label %if_end.1.2, label %if_then.1.2, !dbg !132

if_then.1.2:                                      ; preds = %if_end.222
  %60 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %61 = getelementptr i8, ptr %60, i64 64, !dbg !132
  %62 = load float, ptr %61, align 4, !dbg !132, !tbaa !144
  br label %if_end.1.2, !dbg !132

if_end.1.2:                                       ; preds = %if_then.1.2, %if_end.222
  %63 = phi float [ %62, %if_then.1.2 ], [ 0.000000e+00, %if_end.222 ], !dbg !132
    #dbg_value(i64 2, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %64 = or i32 %31, %53, !dbg !132
  %65 = icmp samesign ult i32 %64, 16, !dbg !132
  br i1 %65, label %if_then.2.2, label %if_end.2.2, !dbg !132

if_then.2.2:                                      ; preds = %if_end.1.2
  %66 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %67 = getelementptr i8, ptr %66, i64 68, !dbg !132
  %68 = load float, ptr %67, align 4, !dbg !132, !tbaa !144
  br label %if_end.2.2, !dbg !132

if_end.2.2:                                       ; preds = %if_then.2.2, %if_end.1.2
  %69 = phi float [ %68, %if_then.2.2 ], [ 0.000000e+00, %if_end.1.2 ], !dbg !132
    #dbg_value(i64 1, !138, !DIExpression(), !132)
    #dbg_value(i64 0, !139, !DIExpression(), !132)
    #dbg_value(i64 0, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %19, label %if_then.125, label %if_end.126, !dbg !132

if_then.125:                                      ; preds = %if_end.2.2
  %70 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %71 = getelementptr i8, ptr %70, i64 956, !dbg !132
  %72 = load float, ptr %71, align 4, !dbg !132, !tbaa !144
  br label %if_end.126, !dbg !132

if_end.126:                                       ; preds = %if_then.125, %if_end.2.2
  %73 = phi float [ %72, %if_then.125 ], [ 0.000000e+00, %if_end.2.2 ], !dbg !132
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %28, label %if_then.1.127, label %if_end.1.128, !dbg !132

if_then.1.127:                                    ; preds = %if_end.126
  %74 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %75 = getelementptr i8, ptr %74, i64 960, !dbg !132
  %76 = load float, ptr %75, align 4, !dbg !132, !tbaa !144
  br label %if_end.1.128, !dbg !132

if_end.1.128:                                     ; preds = %if_then.1.127, %if_end.126
  %77 = phi float [ %76, %if_then.1.127 ], [ 0.000000e+00, %if_end.126 ], !dbg !132
    #dbg_value(i64 2, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %33, label %if_then.2.129, label %if_end.2.130, !dbg !132

if_then.2.129:                                    ; preds = %if_end.1.128
  %78 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %79 = getelementptr i8, ptr %78, i64 964, !dbg !132
  %80 = load float, ptr %79, align 4, !dbg !132, !tbaa !144
  br label %if_end.2.130, !dbg !132

if_end.2.130:                                     ; preds = %if_then.2.129, %if_end.1.128
  %81 = phi float [ %80, %if_then.2.129 ], [ 0.000000e+00, %if_end.1.128 ], !dbg !132
    #dbg_value(i64 1, !139, !DIExpression(), !132)
    #dbg_value(i64 0, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %38, label %if_then.119.1, label %if_end.1.1.1, !dbg !132

if_then.119.1:                                    ; preds = %if_end.2.130
  %82 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %83 = getelementptr i8, ptr %82, i64 1020, !dbg !132
  %84 = load float, ptr %83, align 4, !dbg !132, !tbaa !144
  br label %if_end.1.1.1, !dbg !132

if_end.1.1.1:                                     ; preds = %if_then.119.1, %if_end.2.130
  %85 = phi float [ %84, %if_then.119.1 ], [ 0.000000e+00, %if_end.2.130 ], !dbg !132
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %86 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %87 = getelementptr i8, ptr %86, i64 1024, !dbg !132
  %88 = load float, ptr %87, align 4, !dbg !132, !tbaa !144
    #dbg_value(i64 2, !140, !DIExpression(), !132)
  br i1 %.not51, label %if_end.2.1.1, label %if_then.2.1.1, !dbg !132

if_then.2.1.1:                                    ; preds = %if_end.1.1.1
  %89 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %90 = getelementptr i8, ptr %89, i64 1028, !dbg !132
  %91 = load float, ptr %90, align 4, !dbg !132, !tbaa !144
  br label %if_end.2.1.1, !dbg !132

if_end.2.1.1:                                     ; preds = %if_then.2.1.1, %if_end.1.1.1
  %92 = phi float [ %91, %if_then.2.1.1 ], [ 0.000000e+00, %if_end.1.1.1 ], !dbg !132
    #dbg_value(i64 2, !139, !DIExpression(), !132)
    #dbg_value(i64 0, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %55, label %if_then.221.1, label %if_end.222.1, !dbg !132

if_then.221.1:                                    ; preds = %if_end.2.1.1
  %93 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %94 = getelementptr i8, ptr %93, i64 1084, !dbg !132
  %95 = load float, ptr %94, align 4, !dbg !132, !tbaa !144
  br label %if_end.222.1, !dbg !132

if_end.222.1:                                     ; preds = %if_then.221.1, %if_end.2.1.1
  %96 = phi float [ %95, %if_then.221.1 ], [ 0.000000e+00, %if_end.2.1.1 ], !dbg !132
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %.not48, label %if_end.1.2.1, label %if_then.1.2.1, !dbg !132

if_then.1.2.1:                                    ; preds = %if_end.222.1
  %97 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %98 = getelementptr i8, ptr %97, i64 1088, !dbg !132
  %99 = load float, ptr %98, align 4, !dbg !132, !tbaa !144
  br label %if_end.1.2.1, !dbg !132

if_end.1.2.1:                                     ; preds = %if_then.1.2.1, %if_end.222.1
  %100 = phi float [ %99, %if_then.1.2.1 ], [ 0.000000e+00, %if_end.222.1 ], !dbg !132
    #dbg_value(i64 2, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %65, label %if_then.2.2.1, label %if_end.2.2.1, !dbg !132

if_then.2.2.1:                                    ; preds = %if_end.1.2.1
  %101 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %102 = getelementptr i8, ptr %101, i64 1092, !dbg !132
  %103 = load float, ptr %102, align 4, !dbg !132, !tbaa !144
  br label %if_end.2.2.1, !dbg !132

if_end.2.2.1:                                     ; preds = %if_then.2.2.1, %if_end.1.2.1
  %104 = phi float [ %103, %if_then.2.2.1 ], [ 0.000000e+00, %if_end.1.2.1 ], !dbg !132
    #dbg_value(i64 2, !138, !DIExpression(), !132)
    #dbg_value(i64 0, !139, !DIExpression(), !132)
    #dbg_value(i64 0, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %19, label %if_then.232, label %if_end.233, !dbg !132

if_then.232:                                      ; preds = %if_end.2.2.1
  %105 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %106 = getelementptr i8, ptr %105, i64 1980, !dbg !132
  %107 = load float, ptr %106, align 4, !dbg !132, !tbaa !144
  br label %if_end.233, !dbg !132

if_end.233:                                       ; preds = %if_then.232, %if_end.2.2.1
  %108 = phi float [ %107, %if_then.232 ], [ 0.000000e+00, %if_end.2.2.1 ], !dbg !132
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %28, label %if_then.1.234, label %if_end.1.235, !dbg !132

if_then.1.234:                                    ; preds = %if_end.233
  %109 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %110 = getelementptr i8, ptr %109, i64 1984, !dbg !132
  %111 = load float, ptr %110, align 4, !dbg !132, !tbaa !144
  br label %if_end.1.235, !dbg !132

if_end.1.235:                                     ; preds = %if_then.1.234, %if_end.233
  %112 = phi float [ %111, %if_then.1.234 ], [ 0.000000e+00, %if_end.233 ], !dbg !132
    #dbg_value(i64 2, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %33, label %if_then.2.236, label %if_end.2.237, !dbg !132

if_then.2.236:                                    ; preds = %if_end.1.235
  %113 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %114 = getelementptr i8, ptr %113, i64 1988, !dbg !132
  %115 = load float, ptr %114, align 4, !dbg !132, !tbaa !144
  br label %if_end.2.237, !dbg !132

if_end.2.237:                                     ; preds = %if_then.2.236, %if_end.1.235
  %116 = phi float [ %115, %if_then.2.236 ], [ 0.000000e+00, %if_end.1.235 ], !dbg !132
    #dbg_value(i64 1, !139, !DIExpression(), !132)
    #dbg_value(i64 0, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %38, label %if_then.119.2, label %if_end.1.1.2, !dbg !132

if_then.119.2:                                    ; preds = %if_end.2.237
  %117 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %118 = getelementptr i8, ptr %117, i64 2044, !dbg !132
  %119 = load float, ptr %118, align 4, !dbg !132, !tbaa !144
  br label %if_end.1.1.2, !dbg !132

if_end.1.1.2:                                     ; preds = %if_then.119.2, %if_end.2.237
  %120 = phi float [ %119, %if_then.119.2 ], [ 0.000000e+00, %if_end.2.237 ], !dbg !132
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  %121 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %122 = getelementptr i8, ptr %121, i64 2048, !dbg !132
  %123 = load float, ptr %122, align 4, !dbg !132, !tbaa !144
    #dbg_value(i64 2, !140, !DIExpression(), !132)
  br i1 %.not51, label %if_end.2.1.2, label %if_then.2.1.2, !dbg !132

if_then.2.1.2:                                    ; preds = %if_end.1.1.2
  %124 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %125 = getelementptr i8, ptr %124, i64 2052, !dbg !132
  %126 = load float, ptr %125, align 4, !dbg !132, !tbaa !144
  br label %if_end.2.1.2, !dbg !132

if_end.2.1.2:                                     ; preds = %if_then.2.1.2, %if_end.1.1.2
  %127 = phi float [ %126, %if_then.2.1.2 ], [ 0.000000e+00, %if_end.1.1.2 ], !dbg !132
    #dbg_value(i64 2, !139, !DIExpression(), !132)
    #dbg_value(i64 0, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %55, label %if_then.221.2, label %if_end.222.2, !dbg !132

if_then.221.2:                                    ; preds = %if_end.2.1.2
  %128 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %129 = getelementptr i8, ptr %128, i64 2108, !dbg !132
  %130 = load float, ptr %129, align 4, !dbg !132, !tbaa !144
  br label %if_end.222.2, !dbg !132

if_end.222.2:                                     ; preds = %if_then.221.2, %if_end.2.1.2
  %131 = phi float [ %130, %if_then.221.2 ], [ 0.000000e+00, %if_end.2.1.2 ], !dbg !132
    #dbg_value(i64 1, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %.not48, label %if_end.1.2.2, label %if_then.1.2.2, !dbg !132

if_then.1.2.2:                                    ; preds = %if_end.222.2
  %132 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %133 = getelementptr i8, ptr %132, i64 2112, !dbg !132
  %134 = load float, ptr %133, align 4, !dbg !132, !tbaa !144
  br label %if_end.1.2.2, !dbg !132

if_end.1.2.2:                                     ; preds = %if_then.1.2.2, %if_end.222.2
  %135 = phi float [ %134, %if_then.1.2.2 ], [ 0.000000e+00, %if_end.222.2 ], !dbg !132
    #dbg_value(i64 2, !140, !DIExpression(), !132)
    #dbg_value(i32 %14, !141, !DIExpression(DW_OP_constu, 240, DW_OP_and, DW_OP_stack_value), !132)
    #dbg_value(i32 poison, !142, !DIExpression(), !132)
    #dbg_value(i32 poison, !143, !DIExpression(), !132)
  br i1 %65, label %if_then.2.2.2, label %if_end.2.2.2, !dbg !132

if_then.2.2.2:                                    ; preds = %if_end.1.2.2
  %136 = getelementptr float, ptr %x, i64 %17, !dbg !132
  %137 = getelementptr i8, ptr %136, i64 2116, !dbg !132
  %138 = load float, ptr %137, align 4, !dbg !132, !tbaa !144
  br label %if_end.2.2.2, !dbg !132

if_end.2.2.2:                                     ; preds = %if_then.2.2.2, %if_end.1.2.2
  %139 = phi float [ %138, %if_then.2.2.2 ], [ 0.000000e+00, %if_end.1.2.2 ], !dbg !132
    #dbg_value(i64 3, !140, !DIExpression(), !132)
    #dbg_value(i64 3, !139, !DIExpression(), !132)
    #dbg_value(i64 3, !138, !DIExpression(), !132)
  %cse_v4 = ashr i32 %14, 8, !dbg !132
    #dbg_value(i32 %cse_v4, !146, !DIExpression(), !132)
  %140 = mul nsw i32 %cse_v4, 27
    #dbg_value(i32 0, !147, !DIExpression(), !132)
  %141 = sext i32 %140 to i64, !dbg !132
    #dbg_value(i64 0, !147, !DIExpression(), !132)
    #dbg_value(i64 0, !148, !DIExpression(), !132)
    #dbg_value(i64 0, !149, !DIExpression(), !132)
    #dbg_value(i64 0, !150, !DIExpression(), !132)
    #dbg_value(i64 0, !151, !DIExpression(), !132)
  %142 = getelementptr inbounds float, ptr %p_conv_weight, i64 %141, !dbg !132
  %143 = load float, ptr %142, align 4, !dbg !132, !tbaa !152
  %144 = tail call float @llvm.fmuladd.f32(float %29, float %143, float 0.000000e+00), !dbg !132
    #dbg_value(i64 1, !149, !DIExpression(), !132)
  %145 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %146 = getelementptr i8, ptr %145, i64 4, !dbg !132
  %147 = load float, ptr %146, align 4, !dbg !132, !tbaa !152
  %148 = tail call float @llvm.fmuladd.f32(float %30, float %147, float %144), !dbg !132
    #dbg_value(i64 2, !149, !DIExpression(), !132)
  %149 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %150 = getelementptr i8, ptr %149, i64 8, !dbg !132
  %151 = load float, ptr %150, align 4, !dbg !132, !tbaa !152
  %152 = tail call float @llvm.fmuladd.f32(float %37, float %151, float %148), !dbg !132
    #dbg_value(i64 1, !148, !DIExpression(), !132)
    #dbg_value(i64 0, !149, !DIExpression(), !132)
    #dbg_value(i64 3, !151, !DIExpression(), !132)
  %153 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %154 = getelementptr i8, ptr %153, i64 12, !dbg !132
  %155 = load float, ptr %154, align 4, !dbg !132, !tbaa !152
  %156 = tail call float @llvm.fmuladd.f32(float %51, float %155, float %152), !dbg !132
    #dbg_value(i64 1, !149, !DIExpression(), !132)
  %157 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %158 = getelementptr i8, ptr %157, i64 16, !dbg !132
  %159 = load float, ptr %158, align 4, !dbg !132, !tbaa !152
  %160 = tail call float @llvm.fmuladd.f32(float %50, float %159, float %156), !dbg !132
    #dbg_value(i64 2, !149, !DIExpression(), !132)
  %161 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %162 = getelementptr i8, ptr %161, i64 20, !dbg !132
  %163 = load float, ptr %162, align 4, !dbg !132, !tbaa !152
  %164 = tail call float @llvm.fmuladd.f32(float %52, float %163, float %160), !dbg !132
    #dbg_value(i64 2, !148, !DIExpression(), !132)
    #dbg_value(i64 0, !149, !DIExpression(), !132)
    #dbg_value(i64 6, !151, !DIExpression(), !132)
  %165 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %166 = getelementptr i8, ptr %165, i64 24, !dbg !132
  %167 = load float, ptr %166, align 4, !dbg !132, !tbaa !152
  %168 = tail call float @llvm.fmuladd.f32(float %59, float %167, float %164), !dbg !132
    #dbg_value(i64 1, !149, !DIExpression(), !132)
  %169 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %170 = getelementptr i8, ptr %169, i64 28, !dbg !132
  %171 = load float, ptr %170, align 4, !dbg !132, !tbaa !152
  %172 = tail call float @llvm.fmuladd.f32(float %63, float %171, float %168), !dbg !132
    #dbg_value(i64 2, !149, !DIExpression(), !132)
  %173 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %174 = getelementptr i8, ptr %173, i64 32, !dbg !132
  %175 = load float, ptr %174, align 4, !dbg !132, !tbaa !152
  %176 = tail call float @llvm.fmuladd.f32(float %69, float %175, float %172), !dbg !132
    #dbg_value(i64 1, !147, !DIExpression(), !132)
    #dbg_value(i64 0, !148, !DIExpression(), !132)
    #dbg_value(i64 0, !149, !DIExpression(), !132)
    #dbg_value(i64 9, !150, !DIExpression(), !132)
    #dbg_value(i64 0, !151, !DIExpression(), !132)
  %177 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %178 = getelementptr i8, ptr %177, i64 36, !dbg !132
  %179 = load float, ptr %178, align 4, !dbg !132, !tbaa !152
  %180 = tail call float @llvm.fmuladd.f32(float %73, float %179, float %176), !dbg !132
    #dbg_value(i64 1, !149, !DIExpression(), !132)
  %181 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %182 = getelementptr i8, ptr %181, i64 40, !dbg !132
  %183 = load float, ptr %182, align 4, !dbg !132, !tbaa !152
  %184 = tail call float @llvm.fmuladd.f32(float %77, float %183, float %180), !dbg !132
    #dbg_value(i64 2, !149, !DIExpression(), !132)
  %185 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %186 = getelementptr i8, ptr %185, i64 44, !dbg !132
  %187 = load float, ptr %186, align 4, !dbg !132, !tbaa !152
  %188 = tail call float @llvm.fmuladd.f32(float %81, float %187, float %184), !dbg !132
    #dbg_value(i64 1, !148, !DIExpression(), !132)
    #dbg_value(i64 0, !149, !DIExpression(), !132)
    #dbg_value(i64 3, !151, !DIExpression(), !132)
  %189 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %190 = getelementptr i8, ptr %189, i64 48, !dbg !132
  %191 = load float, ptr %190, align 4, !dbg !132, !tbaa !152
  %192 = tail call float @llvm.fmuladd.f32(float %85, float %191, float %188), !dbg !132
    #dbg_value(i64 1, !149, !DIExpression(), !132)
  %193 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %194 = getelementptr i8, ptr %193, i64 52, !dbg !132
  %195 = load float, ptr %194, align 4, !dbg !132, !tbaa !152
  %196 = tail call float @llvm.fmuladd.f32(float %88, float %195, float %192), !dbg !132
    #dbg_value(i64 2, !149, !DIExpression(), !132)
  %197 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %198 = getelementptr i8, ptr %197, i64 56, !dbg !132
  %199 = load float, ptr %198, align 4, !dbg !132, !tbaa !152
  %200 = tail call float @llvm.fmuladd.f32(float %92, float %199, float %196), !dbg !132
    #dbg_value(i64 2, !148, !DIExpression(), !132)
    #dbg_value(i64 0, !149, !DIExpression(), !132)
    #dbg_value(i64 6, !151, !DIExpression(), !132)
  %201 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %202 = getelementptr i8, ptr %201, i64 60, !dbg !132
  %203 = load float, ptr %202, align 4, !dbg !132, !tbaa !152
  %204 = tail call float @llvm.fmuladd.f32(float %96, float %203, float %200), !dbg !132
    #dbg_value(i64 1, !149, !DIExpression(), !132)
  %205 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %206 = getelementptr i8, ptr %205, i64 64, !dbg !132
  %207 = load float, ptr %206, align 4, !dbg !132, !tbaa !152
  %208 = tail call float @llvm.fmuladd.f32(float %100, float %207, float %204), !dbg !132
    #dbg_value(i64 2, !149, !DIExpression(), !132)
  %209 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %210 = getelementptr i8, ptr %209, i64 68, !dbg !132
  %211 = load float, ptr %210, align 4, !dbg !132, !tbaa !152
  %212 = tail call float @llvm.fmuladd.f32(float %104, float %211, float %208), !dbg !132
    #dbg_value(i64 2, !147, !DIExpression(), !132)
    #dbg_value(i64 0, !148, !DIExpression(), !132)
    #dbg_value(i64 0, !149, !DIExpression(), !132)
    #dbg_value(i64 18, !150, !DIExpression(), !132)
    #dbg_value(i64 0, !151, !DIExpression(), !132)
  %213 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %214 = getelementptr i8, ptr %213, i64 72, !dbg !132
  %215 = load float, ptr %214, align 4, !dbg !132, !tbaa !152
  %216 = tail call float @llvm.fmuladd.f32(float %108, float %215, float %212), !dbg !132
    #dbg_value(i64 1, !149, !DIExpression(), !132)
  %217 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %218 = getelementptr i8, ptr %217, i64 76, !dbg !132
  %219 = load float, ptr %218, align 4, !dbg !132, !tbaa !152
  %220 = tail call float @llvm.fmuladd.f32(float %112, float %219, float %216), !dbg !132
    #dbg_value(i64 2, !149, !DIExpression(), !132)
  %221 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %222 = getelementptr i8, ptr %221, i64 80, !dbg !132
  %223 = load float, ptr %222, align 4, !dbg !132, !tbaa !152
  %224 = tail call float @llvm.fmuladd.f32(float %116, float %223, float %220), !dbg !132
    #dbg_value(i64 1, !148, !DIExpression(), !132)
    #dbg_value(i64 0, !149, !DIExpression(), !132)
    #dbg_value(i64 3, !151, !DIExpression(), !132)
  %225 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %226 = getelementptr i8, ptr %225, i64 84, !dbg !132
  %227 = load float, ptr %226, align 4, !dbg !132, !tbaa !152
  %228 = tail call float @llvm.fmuladd.f32(float %120, float %227, float %224), !dbg !132
    #dbg_value(i64 1, !149, !DIExpression(), !132)
  %229 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %230 = getelementptr i8, ptr %229, i64 88, !dbg !132
  %231 = load float, ptr %230, align 4, !dbg !132, !tbaa !152
  %232 = tail call float @llvm.fmuladd.f32(float %123, float %231, float %228), !dbg !132
    #dbg_value(i64 2, !149, !DIExpression(), !132)
  %233 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %234 = getelementptr i8, ptr %233, i64 92, !dbg !132
  %235 = load float, ptr %234, align 4, !dbg !132, !tbaa !152
  %236 = tail call float @llvm.fmuladd.f32(float %127, float %235, float %232), !dbg !132
    #dbg_value(i64 2, !148, !DIExpression(), !132)
    #dbg_value(i64 0, !149, !DIExpression(), !132)
    #dbg_value(i64 6, !151, !DIExpression(), !132)
  %237 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %238 = getelementptr i8, ptr %237, i64 96, !dbg !132
  %239 = load float, ptr %238, align 4, !dbg !132, !tbaa !152
  %240 = tail call float @llvm.fmuladd.f32(float %131, float %239, float %236), !dbg !132
    #dbg_value(i64 1, !149, !DIExpression(), !132)
  %241 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %242 = getelementptr i8, ptr %241, i64 100, !dbg !132
  %243 = load float, ptr %242, align 4, !dbg !132, !tbaa !152
  %244 = tail call float @llvm.fmuladd.f32(float %135, float %243, float %240), !dbg !132
    #dbg_value(i64 2, !149, !DIExpression(), !132)
  %245 = getelementptr float, ptr %p_conv_weight, i64 %141, !dbg !132
  %246 = getelementptr i8, ptr %245, i64 104, !dbg !132
  %247 = load float, ptr %246, align 4, !dbg !132, !tbaa !152
  %248 = tail call float @llvm.fmuladd.f32(float %139, float %247, float %244), !dbg !132
    #dbg_value(i64 3, !149, !DIExpression(), !132)
    #dbg_value(i64 3, !148, !DIExpression(), !132)
    #dbg_value(i64 3, !147, !DIExpression(), !132)
  %249 = sext i32 %cse_v4 to i64, !dbg !132
  %250 = getelementptr inbounds float, ptr %lv1, i64 %249, !dbg !132
  %251 = load float, ptr %250, align 4, !dbg !132, !tbaa !154
  %252 = fadd float %248, %251, !dbg !132
  %253 = fcmp ogt float %252, 0.000000e+00, !dbg !132
  %254 = select i1 %253, float %252, float 0.000000e+00, !dbg !132
  %255 = getelementptr inbounds float, ptr %compute, i64 %indvars.iv, !dbg !132
  store float %254, ptr %255, align 4, !dbg !132, !tbaa !156
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !132
    #dbg_value(i64 %indvars.iv.next, !136, !DIExpression(), !132)
  %lftr.wideiv = trunc i64 %indvars.iv.next to i32, !dbg !132
  %exitcond.not = icmp eq i32 %10, %lftr.wideiv, !dbg !132
  br i1 %exitcond.not, label %for_end_ax0_ax1_ax2_fused, label %for_begin_ax0.preheader, !dbg !132, !prof !158
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #5

; Function Attrs: noinline
define internal fastcc i32 @fused_matmul_add1_gelu_compute_(ptr noalias align 64 %lv4, ptr noalias align 64 %lv5, ptr noalias align 64 %p_fc_bias, ptr noalias align 64 %T_multiply) unnamed_addr #3 !dbg !159 {
entry:
    #dbg_value(ptr %lv4, !161, !DIExpression(), !165)
    #dbg_value(ptr %lv5, !162, !DIExpression(), !165)
    #dbg_value(ptr %p_fc_bias, !163, !DIExpression(), !165)
    #dbg_value(ptr %T_multiply, !164, !DIExpression(), !165)
  %0 = alloca %closure_loop_parallel_ax0, align 8, !dbg !165
  store ptr %lv4, ptr %0, align 8, !dbg !165
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !165
  store ptr %lv5, ptr %1, align 8, !dbg !165
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !165
  store ptr %p_fc_bias, ptr %2, align 8, !dbg !165
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !165
  store ptr %T_multiply, ptr %3, align 8, !dbg !165
  %4 = load ptr, ptr @__TVMBackendParallelLaunch, align 8, !dbg !165, !tbaa !133
  %5 = call i32 %4(ptr nonnull @__tvm_parallel_lambda.79, ptr nonnull %0, i32 0), !dbg !165
  ret i32 %5, !dbg !165
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none)
define private noundef i32 @__tvm_parallel_lambda.79(i32 %task_id, ptr readonly captures(none) %0, ptr readonly captures(none) %1) #6 {
parallel_closure_entry:
  %lv4 = load ptr, ptr %1, align 8, !dbg !165
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !165
  %lv5 = load ptr, ptr %2, align 8, !dbg !165
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !165
  %p_fc_bias = load ptr, ptr %3, align 8, !dbg !165
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !165
  %T_multiply = load ptr, ptr %4, align 8, !dbg !165
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !165
  %num_task = load i32, ptr %5, align 4, !dbg !165
  %6 = add nsw i32 %num_task, 3, !dbg !165
  %7 = sdiv i32 %6, %num_task, !dbg !165
  %8 = add nsw i32 %task_id, 1, !dbg !165
  %9 = mul nsw i32 %7, %8, !dbg !165
  %10 = tail call i32 @llvm.smin.i32(i32 %9, i32 4), !dbg !165
  %11 = mul nsw i32 %7, %task_id, !dbg !165
    #dbg_value(i32 poison, !166, !DIExpression(), !165)
  %12 = icmp slt i32 %11, %10, !dbg !165
  br i1 %12, label %for_begin_ax1.preheader.preheader, label %for_end_ax0, !dbg !165, !prof !137

for_begin_ax1.preheader.preheader:                ; preds = %parallel_closure_entry
    #dbg_value(i32 %11, !166, !DIExpression(), !165)
  %13 = sext i32 %11 to i64, !dbg !165
  %14 = getelementptr inbounds nuw i8, ptr %lv4, i64 4
  %15 = getelementptr inbounds nuw i8, ptr %lv4, i64 8
  %16 = getelementptr inbounds nuw i8, ptr %lv4, i64 12
  %17 = getelementptr inbounds nuw i8, ptr %lv4, i64 16
  %18 = getelementptr inbounds nuw i8, ptr %lv4, i64 20
  %19 = getelementptr inbounds nuw i8, ptr %lv4, i64 24
  %20 = getelementptr inbounds nuw i8, ptr %lv4, i64 28
  br label %for_begin_ax1.preheader, !dbg !165

for_begin_ax1.preheader:                          ; preds = %for_begin_ax1.preheader.preheader, %for_begin_ax1.preheader
  %indvars.iv = phi i64 [ %13, %for_begin_ax1.preheader.preheader ], [ %indvars.iv.next, %for_begin_ax1.preheader ]
    #dbg_value(i64 %indvars.iv, !166, !DIExpression(), !165)
    #dbg_value(i64 0, !167, !DIExpression(), !165)
  %21 = load float, ptr %lv4, align 4, !dbg !165, !tbaa !168
  %22 = getelementptr inbounds float, ptr %lv5, i64 %indvars.iv, !dbg !165
  %23 = load float, ptr %22, align 4, !dbg !165, !tbaa !170
  %24 = tail call float @llvm.fmuladd.f32(float %21, float %23, float 0.000000e+00), !dbg !165
    #dbg_value(i64 1, !167, !DIExpression(), !165)
  %25 = load float, ptr %14, align 4, !dbg !165, !tbaa !168
  %26 = getelementptr float, ptr %lv5, i64 %indvars.iv, !dbg !165
  %27 = getelementptr i8, ptr %26, i64 16, !dbg !165
  %28 = load float, ptr %27, align 4, !dbg !165, !tbaa !170
  %29 = tail call float @llvm.fmuladd.f32(float %25, float %28, float %24), !dbg !165
    #dbg_value(i64 2, !167, !DIExpression(), !165)
  %30 = load float, ptr %15, align 4, !dbg !165, !tbaa !168
  %31 = getelementptr float, ptr %lv5, i64 %indvars.iv, !dbg !165
  %32 = getelementptr i8, ptr %31, i64 32, !dbg !165
  %33 = load float, ptr %32, align 4, !dbg !165, !tbaa !170
  %34 = tail call float @llvm.fmuladd.f32(float %30, float %33, float %29), !dbg !165
    #dbg_value(i64 3, !167, !DIExpression(), !165)
  %35 = load float, ptr %16, align 4, !dbg !165, !tbaa !168
  %36 = getelementptr float, ptr %lv5, i64 %indvars.iv, !dbg !165
  %37 = getelementptr i8, ptr %36, i64 48, !dbg !165
  %38 = load float, ptr %37, align 4, !dbg !165, !tbaa !170
  %39 = tail call float @llvm.fmuladd.f32(float %35, float %38, float %34), !dbg !165
    #dbg_value(i64 4, !167, !DIExpression(), !165)
  %40 = load float, ptr %17, align 4, !dbg !165, !tbaa !168
  %41 = getelementptr float, ptr %lv5, i64 %indvars.iv, !dbg !165
  %42 = getelementptr i8, ptr %41, i64 64, !dbg !165
  %43 = load float, ptr %42, align 4, !dbg !165, !tbaa !170
  %44 = tail call float @llvm.fmuladd.f32(float %40, float %43, float %39), !dbg !165
    #dbg_value(i64 5, !167, !DIExpression(), !165)
  %45 = load float, ptr %18, align 4, !dbg !165, !tbaa !168
  %46 = getelementptr float, ptr %lv5, i64 %indvars.iv, !dbg !165
  %47 = getelementptr i8, ptr %46, i64 80, !dbg !165
  %48 = load float, ptr %47, align 4, !dbg !165, !tbaa !170
  %49 = tail call float @llvm.fmuladd.f32(float %45, float %48, float %44), !dbg !165
    #dbg_value(i64 6, !167, !DIExpression(), !165)
  %50 = load float, ptr %19, align 4, !dbg !165, !tbaa !168
  %51 = getelementptr float, ptr %lv5, i64 %indvars.iv, !dbg !165
  %52 = getelementptr i8, ptr %51, i64 96, !dbg !165
  %53 = load float, ptr %52, align 4, !dbg !165, !tbaa !170
  %54 = tail call float @llvm.fmuladd.f32(float %50, float %53, float %49), !dbg !165
    #dbg_value(i64 7, !167, !DIExpression(), !165)
  %55 = load float, ptr %20, align 4, !dbg !165, !tbaa !168
  %56 = getelementptr float, ptr %lv5, i64 %indvars.iv, !dbg !165
  %57 = getelementptr i8, ptr %56, i64 112, !dbg !165
  %58 = load float, ptr %57, align 4, !dbg !165, !tbaa !170
  %59 = tail call float @llvm.fmuladd.f32(float %55, float %58, float %54), !dbg !165
    #dbg_value(i64 8, !167, !DIExpression(), !165)
  %60 = getelementptr inbounds float, ptr %p_fc_bias, i64 %indvars.iv, !dbg !165
  %61 = load float, ptr %60, align 4, !dbg !165, !tbaa !172
  %62 = fadd float %59, %61, !dbg !165
  %63 = fmul float %62, 0x3FE6A09E60000000, !dbg !165
  %64 = tail call float @erff(float %63), !dbg !165
  %65 = fmul float %64, 5.000000e-01, !dbg !165
  %66 = fadd float %65, 5.000000e-01, !dbg !165
  %67 = fmul float %62, %66, !dbg !165
  %68 = getelementptr inbounds float, ptr %T_multiply, i64 %indvars.iv, !dbg !165
  store float %67, ptr %68, align 4, !dbg !165, !tbaa !174
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !165
    #dbg_value(i64 %indvars.iv.next, !166, !DIExpression(), !165)
  %lftr.wideiv = trunc i64 %indvars.iv.next to i32, !dbg !165
  %exitcond.not = icmp eq i32 %10, %lftr.wideiv, !dbg !165
  br i1 %exitcond.not, label %for_end_ax0, label %for_begin_ax1.preheader, !dbg !165, !prof !158

for_end_ax0:                                      ; preds = %for_begin_ax1.preheader, %parallel_closure_entry
  ret i32 0, !dbg !165
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare float @erff(float) local_unnamed_addr #7

; Function Attrs: noinline
define internal fastcc i32 @mean_compute_(ptr noalias align 64 %lv3, ptr noalias align 64 %T_divide) unnamed_addr #3 !dbg !176 {
entry:
    #dbg_value(ptr %lv3, !180, !DIExpression(), !182)
    #dbg_value(ptr %T_divide, !181, !DIExpression(), !182)
  %0 = alloca %closure_loop_parallel_ax0.0, align 8, !dbg !182
  store ptr %lv3, ptr %0, align 8, !dbg !182
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !182
  store ptr %T_divide, ptr %1, align 8, !dbg !182
  %2 = load ptr, ptr @__TVMBackendParallelLaunch, align 8, !dbg !182, !tbaa !133
  %3 = call i32 %2(ptr nonnull @__tvm_parallel_lambda.93, ptr nonnull %0, i32 0), !dbg !182
  ret i32 %3, !dbg !182
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none)
define private noundef i32 @__tvm_parallel_lambda.93(i32 %task_id, ptr readonly captures(none) %0, ptr readonly captures(none) %1) #4 {
parallel_closure_entry:
  %lv3 = load ptr, ptr %1, align 8, !dbg !182
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !182
  %T_divide = load ptr, ptr %2, align 8, !dbg !182
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !182
  %num_task = load i32, ptr %3, align 4, !dbg !182
  %4 = add nsw i32 %num_task, 7, !dbg !182
  %5 = sdiv i32 %4, %num_task, !dbg !182
  %6 = add nsw i32 %task_id, 1, !dbg !182
  %7 = mul nsw i32 %5, %6, !dbg !182
  %8 = tail call i32 @llvm.smin.i32(i32 %7, i32 8), !dbg !182
  %9 = mul nsw i32 %5, %task_id, !dbg !182
    #dbg_value(i32 poison, !183, !DIExpression(), !182)
  %10 = icmp slt i32 %9, %8, !dbg !182
  br i1 %10, label %for_begin_ax1.preheader.preheader, label %for_end_ax0, !dbg !182, !prof !137

for_begin_ax1.preheader.preheader:                ; preds = %parallel_closure_entry
    #dbg_value(i32 %9, !183, !DIExpression(), !182)
  %11 = sext i32 %9 to i64, !dbg !182
  br label %for_begin_ax2.preheader.peel.next, !dbg !182

for_begin_ax2.preheader.peel.next:                ; preds = %for_end_ax1, %for_begin_ax1.preheader.preheader
  %indvars.iv11 = phi i64 [ %11, %for_begin_ax1.preheader.preheader ], [ %indvars.iv.next12, %for_end_ax1 ]
    #dbg_value(i64 %indvars.iv11, !183, !DIExpression(), !182)
  %12 = shl nsw i64 %indvars.iv11, 8
    #dbg_value(i64 16, !184, !DIExpression(), !182)
    #dbg_value(i64 1, !185, !DIExpression(), !182)
  %13 = getelementptr inbounds float, ptr %lv3, i64 %12, !dbg !182
  %14 = load float, ptr %13, align 4, !dbg !182, !tbaa !186
  %15 = fadd float %14, 0.000000e+00, !dbg !182
  %16 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %17 = getelementptr i8, ptr %16, i64 4, !dbg !182
  %18 = load float, ptr %17, align 4, !dbg !182, !tbaa !186
  %19 = fadd float %15, %18, !dbg !182
  %20 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %21 = getelementptr i8, ptr %20, i64 8, !dbg !182
  %22 = load float, ptr %21, align 4, !dbg !182, !tbaa !186
  %23 = fadd float %19, %22, !dbg !182
  %24 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %25 = getelementptr i8, ptr %24, i64 12, !dbg !182
  %26 = load float, ptr %25, align 4, !dbg !182, !tbaa !186
  %27 = fadd float %23, %26, !dbg !182
  %28 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %29 = getelementptr i8, ptr %28, i64 16, !dbg !182
  %30 = load float, ptr %29, align 4, !dbg !182, !tbaa !186
  %31 = fadd float %27, %30, !dbg !182
  %32 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %33 = getelementptr i8, ptr %32, i64 20, !dbg !182
  %34 = load float, ptr %33, align 4, !dbg !182, !tbaa !186
  %35 = fadd float %31, %34, !dbg !182
  %36 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %37 = getelementptr i8, ptr %36, i64 24, !dbg !182
  %38 = load float, ptr %37, align 4, !dbg !182, !tbaa !186
  %39 = fadd float %35, %38, !dbg !182
  %40 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %41 = getelementptr i8, ptr %40, i64 28, !dbg !182
  %42 = load float, ptr %41, align 4, !dbg !182, !tbaa !186
  %43 = fadd float %39, %42, !dbg !182
  %44 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %45 = getelementptr i8, ptr %44, i64 32, !dbg !182
  %46 = load float, ptr %45, align 4, !dbg !182, !tbaa !186
  %47 = fadd float %43, %46, !dbg !182
  %48 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %49 = getelementptr i8, ptr %48, i64 36, !dbg !182
  %50 = load float, ptr %49, align 4, !dbg !182, !tbaa !186
  %51 = fadd float %47, %50, !dbg !182
  %52 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %53 = getelementptr i8, ptr %52, i64 40, !dbg !182
  %54 = load float, ptr %53, align 4, !dbg !182, !tbaa !186
  %55 = fadd float %51, %54, !dbg !182
  %56 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %57 = getelementptr i8, ptr %56, i64 44, !dbg !182
  %58 = load float, ptr %57, align 4, !dbg !182, !tbaa !186
  %59 = fadd float %55, %58, !dbg !182
  %60 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %61 = getelementptr i8, ptr %60, i64 48, !dbg !182
  %62 = load float, ptr %61, align 4, !dbg !182, !tbaa !186
  %63 = fadd float %59, %62, !dbg !182
  %64 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %65 = getelementptr i8, ptr %64, i64 52, !dbg !182
  %66 = load float, ptr %65, align 4, !dbg !182, !tbaa !186
  %67 = fadd float %63, %66, !dbg !182
  %68 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %69 = getelementptr i8, ptr %68, i64 56, !dbg !182
  %70 = load float, ptr %69, align 4, !dbg !182, !tbaa !186
  %71 = fadd float %67, %70, !dbg !182
  %72 = getelementptr float, ptr %lv3, i64 %12, !dbg !182
  %73 = getelementptr i8, ptr %72, i64 60, !dbg !182
  %74 = load float, ptr %73, align 4, !dbg !182, !tbaa !186
  %75 = fadd float %71, %74, !dbg !182
  br label %for_begin_ax2.preheader, !dbg !182

for_end_ax0:                                      ; preds = %for_end_ax1, %parallel_closure_entry
  ret i32 0, !dbg !182

for_begin_ax2.preheader:                          ; preds = %for_begin_ax2.preheader.peel.next, %for_begin_ax2.preheader
  %indvars.iv = phi i64 [ 1, %for_begin_ax2.preheader.peel.next ], [ %indvars.iv.next, %for_begin_ax2.preheader ]
  %lv3_red.14 = phi float [ %75, %for_begin_ax2.preheader.peel.next ], [ %140, %for_begin_ax2.preheader ]
    #dbg_value(i64 %indvars.iv, !185, !DIExpression(), !182)
  %76 = shl nuw nsw i64 %indvars.iv, 4
  %77 = add nuw nsw i64 %76, %12
    #dbg_value(i64 0, !184, !DIExpression(), !182)
  %78 = getelementptr inbounds float, ptr %lv3, i64 %77, !dbg !182
  %79 = load float, ptr %78, align 4, !dbg !182, !tbaa !186
  %80 = fadd float %lv3_red.14, %79, !dbg !182
    #dbg_value(i64 1, !184, !DIExpression(), !182)
  %81 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %82 = getelementptr i8, ptr %81, i64 4, !dbg !182
  %83 = load float, ptr %82, align 4, !dbg !182, !tbaa !186
  %84 = fadd float %80, %83, !dbg !182
    #dbg_value(i64 2, !184, !DIExpression(), !182)
  %85 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %86 = getelementptr i8, ptr %85, i64 8, !dbg !182
  %87 = load float, ptr %86, align 4, !dbg !182, !tbaa !186
  %88 = fadd float %84, %87, !dbg !182
    #dbg_value(i64 3, !184, !DIExpression(), !182)
  %89 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %90 = getelementptr i8, ptr %89, i64 12, !dbg !182
  %91 = load float, ptr %90, align 4, !dbg !182, !tbaa !186
  %92 = fadd float %88, %91, !dbg !182
    #dbg_value(i64 4, !184, !DIExpression(), !182)
  %93 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %94 = getelementptr i8, ptr %93, i64 16, !dbg !182
  %95 = load float, ptr %94, align 4, !dbg !182, !tbaa !186
  %96 = fadd float %92, %95, !dbg !182
    #dbg_value(i64 5, !184, !DIExpression(), !182)
  %97 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %98 = getelementptr i8, ptr %97, i64 20, !dbg !182
  %99 = load float, ptr %98, align 4, !dbg !182, !tbaa !186
  %100 = fadd float %96, %99, !dbg !182
    #dbg_value(i64 6, !184, !DIExpression(), !182)
  %101 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %102 = getelementptr i8, ptr %101, i64 24, !dbg !182
  %103 = load float, ptr %102, align 4, !dbg !182, !tbaa !186
  %104 = fadd float %100, %103, !dbg !182
    #dbg_value(i64 7, !184, !DIExpression(), !182)
  %105 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %106 = getelementptr i8, ptr %105, i64 28, !dbg !182
  %107 = load float, ptr %106, align 4, !dbg !182, !tbaa !186
  %108 = fadd float %104, %107, !dbg !182
    #dbg_value(i64 8, !184, !DIExpression(), !182)
  %109 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %110 = getelementptr i8, ptr %109, i64 32, !dbg !182
  %111 = load float, ptr %110, align 4, !dbg !182, !tbaa !186
  %112 = fadd float %108, %111, !dbg !182
    #dbg_value(i64 9, !184, !DIExpression(), !182)
  %113 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %114 = getelementptr i8, ptr %113, i64 36, !dbg !182
  %115 = load float, ptr %114, align 4, !dbg !182, !tbaa !186
  %116 = fadd float %112, %115, !dbg !182
    #dbg_value(i64 10, !184, !DIExpression(), !182)
  %117 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %118 = getelementptr i8, ptr %117, i64 40, !dbg !182
  %119 = load float, ptr %118, align 4, !dbg !182, !tbaa !186
  %120 = fadd float %116, %119, !dbg !182
    #dbg_value(i64 11, !184, !DIExpression(), !182)
  %121 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %122 = getelementptr i8, ptr %121, i64 44, !dbg !182
  %123 = load float, ptr %122, align 4, !dbg !182, !tbaa !186
  %124 = fadd float %120, %123, !dbg !182
    #dbg_value(i64 12, !184, !DIExpression(), !182)
  %125 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %126 = getelementptr i8, ptr %125, i64 48, !dbg !182
  %127 = load float, ptr %126, align 4, !dbg !182, !tbaa !186
  %128 = fadd float %124, %127, !dbg !182
    #dbg_value(i64 13, !184, !DIExpression(), !182)
  %129 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %130 = getelementptr i8, ptr %129, i64 52, !dbg !182
  %131 = load float, ptr %130, align 4, !dbg !182, !tbaa !186
  %132 = fadd float %128, %131, !dbg !182
    #dbg_value(i64 14, !184, !DIExpression(), !182)
  %133 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %134 = getelementptr i8, ptr %133, i64 56, !dbg !182
  %135 = load float, ptr %134, align 4, !dbg !182, !tbaa !186
  %136 = fadd float %132, %135, !dbg !182
    #dbg_value(i64 15, !184, !DIExpression(), !182)
  %137 = getelementptr float, ptr %lv3, i64 %77, !dbg !182
  %138 = getelementptr i8, ptr %137, i64 60, !dbg !182
  %139 = load float, ptr %138, align 4, !dbg !182, !tbaa !186
  %140 = fadd float %136, %139, !dbg !182
    #dbg_value(i64 16, !184, !DIExpression(), !182)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !182
    #dbg_value(i64 %indvars.iv.next, !185, !DIExpression(), !182)
  %exitcond.not = icmp eq i64 %indvars.iv.next, 16, !dbg !182
  br i1 %exitcond.not, label %for_end_ax1, label %for_begin_ax2.preheader, !dbg !182, !prof !188, !llvm.loop !189

for_end_ax1:                                      ; preds = %for_begin_ax2.preheader
  %141 = fmul float %140, 3.906250e-03, !dbg !182
  %142 = getelementptr inbounds float, ptr %T_divide, i64 %indvars.iv11, !dbg !182
  store float %141, ptr %142, align 4, !dbg !182, !tbaa !192
  %indvars.iv.next12 = add nsw i64 %indvars.iv11, 1, !dbg !182
    #dbg_value(i64 %indvars.iv.next12, !183, !DIExpression(), !182)
  %lftr.wideiv = trunc i64 %indvars.iv.next12 to i32, !dbg !182
  %exitcond13.not = icmp eq i32 %8, %lftr.wideiv, !dbg !182
  br i1 %exitcond13.not, label %for_end_ax0, label %for_begin_ax2.preheader.peel.next, !dbg !182, !prof !158
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite)
define internal fastcc void @reshape_compute_(ptr noalias readonly align 64 captures(none) %p_conv_bias, ptr noalias writeonly align 64 captures(none) initializes((0, 32)) %T_reshape) unnamed_addr #8 !dbg !194 {
entry:
    #dbg_value(ptr %p_conv_bias, !197, !DIExpression(), !199)
    #dbg_value(ptr %T_reshape, !198, !DIExpression(), !199)
    #dbg_value(i32 0, !200, !DIExpression(), !199)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(32) %T_reshape, ptr noundef nonnull align 64 dereferenceable(32) %p_conv_bias, i64 32, i1 false), !dbg !199
    #dbg_value(i64 poison, !200, !DIExpression(), !199)
  ret void, !dbg !199
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite)
define internal fastcc void @transpose_compute_(ptr noalias readonly align 64 captures(none) %p_fc_weight, ptr noalias writeonly align 64 captures(none) initializes((0, 128)) %T_transpose) unnamed_addr #8 !dbg !201 {
entry:
    #dbg_value(ptr %p_fc_weight, !203, !DIExpression(), !205)
    #dbg_value(ptr %T_transpose, !204, !DIExpression(), !205)
    #dbg_value(i32 0, !206, !DIExpression(), !205)
    #dbg_value(i64 0, !206, !DIExpression(), !205)
    #dbg_value(i32 0, !207, !DIExpression(), !205)
    #dbg_value(i64 0, !207, !DIExpression(), !205)
    #dbg_value(i64 1, !207, !DIExpression(), !205)
  %0 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 32, !dbg !205
    #dbg_value(i64 2, !207, !DIExpression(), !205)
  %1 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 64, !dbg !205
    #dbg_value(i64 3, !207, !DIExpression(), !205)
  %2 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 96, !dbg !205
    #dbg_value(i64 4, !207, !DIExpression(), !205)
    #dbg_value(i64 1, !206, !DIExpression(), !205)
    #dbg_value(i32 0, !207, !DIExpression(), !205)
    #dbg_value(i64 0, !207, !DIExpression(), !205)
    #dbg_value(i64 1, !207, !DIExpression(), !205)
    #dbg_value(i64 2, !207, !DIExpression(), !205)
    #dbg_value(i64 3, !207, !DIExpression(), !205)
  %3 = load <2 x float>, ptr %p_fc_weight, align 64, !dbg !205, !tbaa !208
  %4 = load <2 x float>, ptr %0, align 32, !dbg !205, !tbaa !208
  %5 = load <2 x float>, ptr %1, align 64, !dbg !205, !tbaa !208
  %6 = load <2 x float>, ptr %2, align 32, !dbg !205, !tbaa !208
  %7 = shufflevector <2 x float> %3, <2 x float> %4, <8 x i32> <i32 0, i32 2, i32 poison, i32 poison, i32 1, i32 3, i32 poison, i32 poison>, !dbg !205
  %8 = shufflevector <2 x float> %5, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !205
  %9 = shufflevector <8 x float> %7, <8 x float> %8, <8 x i32> <i32 0, i32 1, i32 8, i32 poison, i32 4, i32 5, i32 9, i32 poison>, !dbg !205
  %10 = shufflevector <2 x float> %6, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !205
  %11 = shufflevector <8 x float> %9, <8 x float> %10, <8 x i32> <i32 0, i32 1, i32 2, i32 8, i32 4, i32 5, i32 6, i32 9>, !dbg !205
  store <8 x float> %11, ptr %T_transpose, align 64, !dbg !205, !tbaa !210
    #dbg_value(i64 4, !207, !DIExpression(), !205)
    #dbg_value(i64 2, !206, !DIExpression(), !205)
    #dbg_value(i32 0, !207, !DIExpression(), !205)
    #dbg_value(i64 0, !207, !DIExpression(), !205)
  %12 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 8, !dbg !205
  %13 = getelementptr inbounds nuw i8, ptr %T_transpose, i64 32, !dbg !205
    #dbg_value(i64 1, !207, !DIExpression(), !205)
  %14 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 40, !dbg !205
    #dbg_value(i64 2, !207, !DIExpression(), !205)
  %15 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 72, !dbg !205
    #dbg_value(i64 3, !207, !DIExpression(), !205)
  %16 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 104, !dbg !205
    #dbg_value(i64 4, !207, !DIExpression(), !205)
    #dbg_value(i64 3, !206, !DIExpression(), !205)
    #dbg_value(i32 0, !207, !DIExpression(), !205)
    #dbg_value(i64 0, !207, !DIExpression(), !205)
    #dbg_value(i64 1, !207, !DIExpression(), !205)
    #dbg_value(i64 2, !207, !DIExpression(), !205)
    #dbg_value(i64 3, !207, !DIExpression(), !205)
  %17 = load <2 x float>, ptr %12, align 8, !dbg !205, !tbaa !208
  %18 = load <2 x float>, ptr %14, align 8, !dbg !205, !tbaa !208
  %19 = load <2 x float>, ptr %15, align 8, !dbg !205, !tbaa !208
  %20 = load <2 x float>, ptr %16, align 8, !dbg !205, !tbaa !208
  %21 = shufflevector <2 x float> %17, <2 x float> %18, <8 x i32> <i32 0, i32 2, i32 poison, i32 poison, i32 1, i32 3, i32 poison, i32 poison>, !dbg !205
  %22 = shufflevector <2 x float> %19, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !205
  %23 = shufflevector <8 x float> %21, <8 x float> %22, <8 x i32> <i32 0, i32 1, i32 8, i32 poison, i32 4, i32 5, i32 9, i32 poison>, !dbg !205
  %24 = shufflevector <2 x float> %20, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !205
  %25 = shufflevector <8 x float> %23, <8 x float> %24, <8 x i32> <i32 0, i32 1, i32 2, i32 8, i32 4, i32 5, i32 6, i32 9>, !dbg !205
  store <8 x float> %25, ptr %13, align 32, !dbg !205, !tbaa !210
    #dbg_value(i64 4, !207, !DIExpression(), !205)
    #dbg_value(i64 4, !206, !DIExpression(), !205)
    #dbg_value(i32 0, !207, !DIExpression(), !205)
    #dbg_value(i64 0, !207, !DIExpression(), !205)
  %26 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 16, !dbg !205
  %27 = getelementptr inbounds nuw i8, ptr %T_transpose, i64 64, !dbg !205
    #dbg_value(i64 1, !207, !DIExpression(), !205)
  %28 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 48, !dbg !205
    #dbg_value(i64 2, !207, !DIExpression(), !205)
  %29 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 80, !dbg !205
    #dbg_value(i64 3, !207, !DIExpression(), !205)
  %30 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 112, !dbg !205
    #dbg_value(i64 4, !207, !DIExpression(), !205)
    #dbg_value(i64 5, !206, !DIExpression(), !205)
    #dbg_value(i32 0, !207, !DIExpression(), !205)
    #dbg_value(i64 0, !207, !DIExpression(), !205)
    #dbg_value(i64 1, !207, !DIExpression(), !205)
    #dbg_value(i64 2, !207, !DIExpression(), !205)
    #dbg_value(i64 3, !207, !DIExpression(), !205)
  %31 = load <2 x float>, ptr %26, align 16, !dbg !205, !tbaa !208
  %32 = load <2 x float>, ptr %28, align 16, !dbg !205, !tbaa !208
  %33 = load <2 x float>, ptr %29, align 16, !dbg !205, !tbaa !208
  %34 = load <2 x float>, ptr %30, align 16, !dbg !205, !tbaa !208
  %35 = shufflevector <2 x float> %31, <2 x float> %32, <8 x i32> <i32 0, i32 2, i32 poison, i32 poison, i32 1, i32 3, i32 poison, i32 poison>, !dbg !205
  %36 = shufflevector <2 x float> %33, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !205
  %37 = shufflevector <8 x float> %35, <8 x float> %36, <8 x i32> <i32 0, i32 1, i32 8, i32 poison, i32 4, i32 5, i32 9, i32 poison>, !dbg !205
  %38 = shufflevector <2 x float> %34, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !205
  %39 = shufflevector <8 x float> %37, <8 x float> %38, <8 x i32> <i32 0, i32 1, i32 2, i32 8, i32 4, i32 5, i32 6, i32 9>, !dbg !205
  store <8 x float> %39, ptr %27, align 64, !dbg !205, !tbaa !210
    #dbg_value(i64 4, !207, !DIExpression(), !205)
    #dbg_value(i64 6, !206, !DIExpression(), !205)
    #dbg_value(i32 0, !207, !DIExpression(), !205)
    #dbg_value(i64 0, !207, !DIExpression(), !205)
  %40 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 24, !dbg !205
  %41 = getelementptr inbounds nuw i8, ptr %T_transpose, i64 96, !dbg !205
    #dbg_value(i64 1, !207, !DIExpression(), !205)
  %42 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 56, !dbg !205
    #dbg_value(i64 2, !207, !DIExpression(), !205)
  %43 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 88, !dbg !205
    #dbg_value(i64 3, !207, !DIExpression(), !205)
  %44 = getelementptr inbounds nuw i8, ptr %p_fc_weight, i64 120, !dbg !205
    #dbg_value(i64 4, !207, !DIExpression(), !205)
    #dbg_value(i64 7, !206, !DIExpression(), !205)
    #dbg_value(i32 0, !207, !DIExpression(), !205)
    #dbg_value(i64 0, !207, !DIExpression(), !205)
    #dbg_value(i64 1, !207, !DIExpression(), !205)
    #dbg_value(i64 2, !207, !DIExpression(), !205)
    #dbg_value(i64 3, !207, !DIExpression(), !205)
  %45 = load <2 x float>, ptr %40, align 8, !dbg !205, !tbaa !208
  %46 = load <2 x float>, ptr %42, align 8, !dbg !205, !tbaa !208
  %47 = load <2 x float>, ptr %43, align 8, !dbg !205, !tbaa !208
  %48 = load <2 x float>, ptr %44, align 8, !dbg !205, !tbaa !208
  %49 = shufflevector <2 x float> %45, <2 x float> %46, <8 x i32> <i32 0, i32 2, i32 poison, i32 poison, i32 1, i32 3, i32 poison, i32 poison>, !dbg !205
  %50 = shufflevector <2 x float> %47, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !205
  %51 = shufflevector <8 x float> %49, <8 x float> %50, <8 x i32> <i32 0, i32 1, i32 8, i32 poison, i32 4, i32 5, i32 9, i32 poison>, !dbg !205
  %52 = shufflevector <2 x float> %48, <2 x float> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !205
  %53 = shufflevector <8 x float> %51, <8 x float> %52, <8 x i32> <i32 0, i32 1, i32 2, i32 8, i32 4, i32 5, i32 6, i32 9>, !dbg !205
  store <8 x float> %53, ptr %41, align 32, !dbg !205, !tbaa !210
    #dbg_value(i64 4, !207, !DIExpression(), !205)
    #dbg_value(i64 8, !206, !DIExpression(), !205)
  ret void, !dbg !205
}

; Function Attrs: nofree nosync nounwind memory(none)
define weak dso_local half @__truncsfhf2(float %a0) local_unnamed_addr #9 section ".text.tvm.fp16.conv" {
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
define weak dso_local float @__extendhfsf2(half %a0) local_unnamed_addr #9 section ".text.tvm.fp16.conv" {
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
declare i32 @llvm.smin.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.fabs.f16(half) #10

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #11

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #12

attributes #0 = { "target-cpu"="generic" }
attributes #1 = { noinline }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #3 = { noinline "target-cpu"="generic" }
attributes #4 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) "target-cpu"="generic" }
attributes #5 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) "target-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) }
attributes #8 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) "target-cpu"="generic" }
attributes #9 = { nofree nosync nounwind memory(none) "target-cpu"="generic" "target-features" }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "TVM", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "IRModule.CodeGenLLVM", directory: ".")
!2 = !{i32 2, !"tvm_target", !"{\22kind\22:\22llvm\22,\22mtriple\22:\22x86_64-conda-linux-gnu\22}"}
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
!126 = !{!8, !31, !31, !31, !31}
!127 = !{!128, !129, !130, !131}
!128 = !DILocalVariable(name: "x", arg: 1, scope: !124, file: !1, type: !31)
!129 = !DILocalVariable(name: "p_conv_weight", arg: 2, scope: !124, file: !1, type: !31)
!130 = !DILocalVariable(name: "lv1", arg: 3, scope: !124, file: !1, type: !31)
!131 = !DILocalVariable(name: "compute", arg: 4, scope: !124, file: !1, type: !31)
!132 = !DILocation(line: 0, scope: !124)
!133 = !{!134, !134, i64 0}
!134 = !{!"ctx_ptr", !135, i64 0}
!135 = !{!"tvm-tbaa"}
!136 = !DILocalVariable(name: "ax0_ax1_ax2_fused", scope: !124, file: !1, type: !8)
!137 = !{!"branch_weights", i32 127, i32 1}
!138 = !DILocalVariable(name: "ax0", scope: !124, file: !1, type: !8)
!139 = !DILocalVariable(name: "ax1", scope: !124, file: !1, type: !8)
!140 = !DILocalVariable(name: "ax2.s", scope: !124, file: !1, type: !8)
!141 = !DILocalVariable(name: "cse_v1", scope: !124, file: !1, type: !8)
!142 = !DILocalVariable(name: "cse_v5", scope: !124, file: !1, type: !8)
!143 = !DILocalVariable(name: "cse_v6", scope: !124, file: !1, type: !8)
!144 = !{!145, !145, i64 0}
!145 = !{!"0x47525f10", !135, i64 0}
!146 = !DILocalVariable(name: "cse_v4", scope: !124, file: !1, type: !8)
!147 = !DILocalVariable(name: "ax3", scope: !124, file: !1, type: !8)
!148 = !DILocalVariable(name: "ax4", scope: !124, file: !1, type: !8)
!149 = !DILocalVariable(name: "ax5", scope: !124, file: !1, type: !8)
!150 = !DILocalVariable(name: "cse_v2", scope: !124, file: !1, type: !8)
!151 = !DILocalVariable(name: "cse_v3", scope: !124, file: !1, type: !8)
!152 = !{!153, !153, i64 0}
!153 = !{!"0x47243510", !135, i64 0}
!154 = !{!155, !155, i64 0}
!155 = !{!"0x46ab50a0", !135, i64 0}
!156 = !{!157, !157, i64 0}
!157 = !{!"0x471b2b00", !135, i64 0}
!158 = !{!"branch_weights", i32 127, i32 134217601}
!159 = distinct !DISubprogram(name: "fused_matmul_add1_gelu_compute_", scope: !1, file: !1, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163, !164}
!161 = !DILocalVariable(name: "lv4", arg: 1, scope: !159, file: !1, type: !31)
!162 = !DILocalVariable(name: "lv5", arg: 2, scope: !159, file: !1, type: !31)
!163 = !DILocalVariable(name: "p_fc_bias", arg: 3, scope: !159, file: !1, type: !31)
!164 = !DILocalVariable(name: "T_multiply", arg: 4, scope: !159, file: !1, type: !31)
!165 = !DILocation(line: 0, scope: !159)
!166 = !DILocalVariable(name: "ax0", scope: !159, file: !1, type: !8)
!167 = !DILocalVariable(name: "ax1", scope: !159, file: !1, type: !8)
!168 = !{!169, !169, i64 0}
!169 = !{!"0x46d7efe0", !135, i64 0}
!170 = !{!171, !171, i64 0}
!171 = !{!"0x47603860", !135, i64 0}
!172 = !{!173, !173, i64 0}
!173 = !{!"0x46d7eee0", !135, i64 0}
!174 = !{!175, !175, i64 0}
!175 = !{!"0x4714a2e0", !135, i64 0}
!176 = distinct !DISubprogram(name: "mean_compute_", scope: !1, file: !1, type: !177, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !179)
!177 = !DISubroutineType(types: !178)
!178 = !{!8, !31, !31}
!179 = !{!180, !181}
!180 = !DILocalVariable(name: "lv3", arg: 1, scope: !176, file: !1, type: !31)
!181 = !DILocalVariable(name: "T_divide", arg: 2, scope: !176, file: !1, type: !31)
!182 = !DILocation(line: 0, scope: !176)
!183 = !DILocalVariable(name: "ax0", scope: !176, file: !1, type: !8)
!184 = !DILocalVariable(name: "ax2", scope: !176, file: !1, type: !8)
!185 = !DILocalVariable(name: "ax1", scope: !176, file: !1, type: !8)
!186 = !{!187, !187, i64 0}
!187 = !{!"0x47483140", !135, i64 0}
!188 = !{!"branch_weights", i32 1, i32 1048575}
!189 = distinct !{!189, !190, !191}
!190 = !{!"llvm.loop.peeled.count", i32 1}
!191 = !{!"llvm.loop.estimated_trip_count", i32 1048575}
!192 = !{!193, !193, i64 0}
!193 = !{!"0x47072280", !135, i64 0}
!194 = distinct !DISubprogram(name: "reshape_compute_", scope: !1, file: !1, type: !195, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !196)
!195 = !DISubroutineType(cc: DW_CC_nocall, types: !178)
!196 = !{!197, !198}
!197 = !DILocalVariable(name: "p_conv_bias", arg: 1, scope: !194, file: !1, type: !31)
!198 = !DILocalVariable(name: "T_reshape", arg: 2, scope: !194, file: !1, type: !31)
!199 = !DILocation(line: 0, scope: !194)
!200 = !DILocalVariable(name: "ax1", scope: !194, file: !1, type: !8)
!201 = distinct !DISubprogram(name: "transpose_compute_", scope: !1, file: !1, type: !195, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !202)
!202 = !{!203, !204}
!203 = !DILocalVariable(name: "p_fc_weight", arg: 1, scope: !201, file: !1, type: !31)
!204 = !DILocalVariable(name: "T_transpose", arg: 2, scope: !201, file: !1, type: !31)
!205 = !DILocation(line: 0, scope: !201)
!206 = !DILocalVariable(name: "ax0", scope: !201, file: !1, type: !8)
!207 = !DILocalVariable(name: "ax1", scope: !201, file: !1, type: !8)
!208 = !{!209, !209, i64 0}
!209 = !{!"0x474f1320", !135, i64 0}
!210 = !{!211, !211, i64 0}
!211 = !{!"0x4751dd60", !135, i64 0}
