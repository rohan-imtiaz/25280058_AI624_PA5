fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_:
.Lfunc_begin26:
	.loc	1 0 0
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
.Ltmp6936:
	movq	%r9, %r14
	movq	%r8, %r15
	movq	%rcx, %r12
	movq	%rdx, %rbp
	movq	%rsi, %r13
	movl	%edi, %ebx
.Ltmp6937:
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	movl	$861184, %edx
.Ltmp6938:
	movl	$1, %edi
.Ltmp6939:
	movl	%ebx, %esi
.Ltmp6940:
	movl	$2, %ecx
.Ltmp6941:
	movl	$32, %r8d
.Ltmp6942:
	callq	*(%rax)
.Ltmp6943:
	movq	%rax, %rcx
.Ltmp6944:
	movl	$-1, %eax
	testq	%rcx, %rcx
	jne	.LBB26_1
.Ltmp6945:
.LBB26_4:
	addq	$88, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
.Ltmp6946:
	.cfi_def_cfa_offset 48
	popq	%r12
.Ltmp6947:
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
.Ltmp6948:
	.cfi_def_cfa_offset 24
	popq	%r15
.Ltmp6949:
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Ltmp6950:
.LBB26_1:
	.cfi_def_cfa_offset 144
	movq	%rcx, (%rsp)
.Ltmp6951:
	movq	%rcx, 8(%rsp)
	movq	%r13, 16(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %r13
.Ltmp6952:
	leaq	.L__tvm_parallel_lambda.135(%rip), %rdi
	leaq	8(%rsp), %rsi
	xorl	%edx, %edx
	callq	*(%r13)
	testl	%eax, %eax
	jne	.LBB26_4
.Ltmp6953:
	movq	152(%rsp), %rcx
	movq	144(%rsp), %rdx
	movl	%ebx, 24(%rsp)
	movq	(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	%rbp, 40(%rsp)
	movq	%rcx, 48(%rsp)
	movq	%r12, 56(%rsp)
	movq	%r15, 64(%rsp)
	movq	%r14, 72(%rsp)
	movq	%rdx, 80(%rsp)
	leaq	.L__tvm_parallel_lambda.136(%rip), %rdi
	leaq	24(%rsp), %rsi
	xorl	%ebp, %ebp
.Ltmp6954:
	xorl	%edx, %edx
	callq	*(%r13)
	testl	%eax, %eax
	jne	.LBB26_4
.Ltmp6955:
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rax
	movl	$1, %edi
	movl	%ebx, %esi
	movq	(%rsp), %rdx
	callq	*(%rax)
	negl	%eax
	sbbl	%ebp, %ebp
	movl	%ebp, %eax
	jmp	.LBB26_4
.Ltmp6956:
.Lfunc_end26:
	.size	fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_, .Lfunc_end26-fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_
	.cfi_endproc

	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI27_0:
	.long	0
	.long	4294967295
	.long	4294967295
	.long	4294967295
	.long	4294967295
	.long	4294967295
	.long	4294967295
	.long	4294967295
	.text
	.p2align	4
	.type	.L__tvm_parallel_lambda.135,@function
.L__tvm_parallel_lambda.135:
.Lfunc_begin27:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdx, %rcx
	movl	8(%rsi), %esi
	leal	63(%rsi), %eax
	cltd
	idivl	%esi
	leal	1(%rdi), %edx
	imull	%eax, %edx
	cmpl	$64, %edx
	movl	$64, %esi
	cmovll	%edx, %esi
	imull	%edi, %eax
	movq	%rax, -48(%rsp)
	subl	%eax, %esi
	movl	%esi, -52(%rsp)
	jle	.LBB27_7
	movq	(%rcx), %rsi
	movq	8(%rcx), %rdx
	movslq	-48(%rsp), %rdi
	imulq	$13456, %rdi, %rax
	imulq	$12544, %rdi, %rcx
	leaq	(%rsi,%rax), %r8
	addq	%rsi, %rax
	addq	$13456, %rax
	movq	%rax, -24(%rsp)
	leaq	-228(%rdx,%rcx), %r10
	movq	%rdx, -8(%rsp)
	leaq	(%rdx,%rcx), %rax
	addq	$12772, %rax
	movq	%rax, -40(%rsp)
	xorl	%ebx, %ebx
	vmovaps	.LCPI27_0(%rip), %ymm0
	vxorps	%xmm1, %xmm1, %xmm1
	movq	%r10, -32(%rsp)
	movq	%r8, -16(%rsp)
	jmp	.LBB27_2
	.p2align	4
.LBB27_6:
	incq	%rdi
	incq	%rbx
	addq	$13456, %r8
	addq	$12544, %r10
	cmpl	-52(%rsp), %ebx
	je	.LBB27_7
.LBB27_2:
	imulq	$13456, %rbx, %rcx
	movq	-16(%rsp), %rax
	leaq	(%rax,%rcx), %rdx
	addq	-24(%rsp), %rcx
	imulq	$12544, %rbx, %r9
	movq	-32(%rsp), %rax
	leaq	(%rax,%r9), %r11
	addq	-40(%rsp), %r9
	movq	-48(%rsp), %rax
	leal	(%rax,%rbx), %ebp
	imull	$3364, %ebp, %ebp
	imulq	$12544, %rdi, %r12
	addq	-8(%rsp), %r12
	imulq	$13456, %rdi, %r13
	addq	%rsi, %r13
	cmpq	%r9, %rdx
	setae	%r9b
	cmpq	%rcx, %r11
	setae	%dl
	orb	%r9b, %dl
	movq	%r10, %r14
	movq	%r8, %r15
	xorl	%r9d, %r9d
	jmp	.LBB27_3
	.p2align	4
.LBB27_4:
	addl	%ebp, %ecx
	movslq	%ecx, %rax
	vmovups	%ymm1, 192(%rsi,%rax,4)
	vmovups	%ymm1, 160(%rsi,%rax,4)
	vmovups	%ymm1, 128(%rsi,%rax,4)
	vmovups	%ymm1, 96(%rsi,%rax,4)
	vmovups	%ymm1, 64(%rsi,%rax,4)
	vmovups	%ymm1, 32(%rsi,%rax,4)
	vmovups	%ymm1, (%rsi,%rax,4)
	movq	$0, 224(%rsi,%rax,4)
.LBB27_5:
	incq	%r9
	addq	$232, %r15
	addq	$224, %r14
	cmpq	$58, %r9
	je	.LBB27_6
.LBB27_3:
	imulq	$58, %r9, %rcx
	cmpq	$57, %r9
	setne	%r11b
	testq	%r9, %r9
	setne	%al
	testb	%r11b, %al
	je	.LBB27_4
	testb	%dl, %dl
	je	.LBB27_9
	imulq	$224, %r9, %rax
	addq	%r12, %rax
	vmaskmovps	-228(%rax), %ymm0, %ymm2
	vmovups	-196(%rax), %ymm3
	vmovups	%ymm2, (%r13,%rcx,4)
	vmovups	%ymm3, 32(%r13,%rcx,4)
	vmovups	-164(%rax), %ymm2
	vmovups	-132(%rax), %ymm3
	vmovups	%ymm2, 64(%r13,%rcx,4)
	vmovups	%ymm3, 96(%r13,%rcx,4)
	vmovups	-100(%rax), %ymm2
	vmovups	-68(%rax), %ymm3
	vmovups	%ymm2, 128(%r13,%rcx,4)
	vmovups	%ymm3, 160(%r13,%rcx,4)
	vmovups	-36(%rax), %ymm2
	vmovups	%ymm2, 192(%r13,%rcx,4)
	movl	$56, %r11d
.LBB27_10:
	movl	$2, %ecx
	jmp	.LBB27_11
	.p2align	4
.LBB27_14:
	vmovss	%xmm2, (%r15,%r11,4)
	incq	%r11
	decq	%rcx
	je	.LBB27_15
.LBB27_11:
	vxorps	%xmm2, %xmm2, %xmm2
	testl	%r11d, %r11d
	je	.LBB27_14
	cmpl	$57, %r11d
	je	.LBB27_14
	vmovss	(%r14,%r11,4), %xmm2
	jmp	.LBB27_14
	.p2align	4
.LBB27_15:
	testb	%dl, %dl
	jne	.LBB27_5
.LBB27_16:
	vxorps	%xmm2, %xmm2, %xmm2
	vxorps	%xmm3, %xmm3, %xmm3
	testl	%r11d, %r11d
	je	.LBB27_19
	cmpl	$57, %r11d
	je	.LBB27_19
	vmovss	(%r14,%r11,4), %xmm3
.LBB27_19:
	vmovss	%xmm3, (%r15,%r11,4)
	leaq	1(%r11), %rcx
	testl	%ecx, %ecx
	je	.LBB27_22
	cmpl	$57, %ecx
	je	.LBB27_22
	vmovss	4(%r14,%r11,4), %xmm2
.LBB27_22:
	vmovss	%xmm2, 4(%r15,%r11,4)
	incq	%rcx
	vxorps	%xmm2, %xmm2, %xmm2
	vxorps	%xmm3, %xmm3, %xmm3
	testl	%ecx, %ecx
	je	.LBB27_25
	cmpl	$57, %ecx
	je	.LBB27_25
	vmovss	8(%r14,%r11,4), %xmm3
.LBB27_25:
	vmovss	%xmm3, 8(%r15,%r11,4)
	incq	%rcx
	testl	%ecx, %ecx
	je	.LBB27_28
	cmpl	$57, %ecx
	je	.LBB27_28
	vmovss	12(%r14,%r11,4), %xmm2
.LBB27_28:
	vmovss	%xmm2, 12(%r15,%r11,4)
	incq	%rcx
	vxorps	%xmm2, %xmm2, %xmm2
	vxorps	%xmm3, %xmm3, %xmm3
	testl	%ecx, %ecx
	je	.LBB27_31
	cmpl	$57, %ecx
	je	.LBB27_31
	vmovss	16(%r14,%r11,4), %xmm3
.LBB27_31:
	vmovss	%xmm3, 16(%r15,%r11,4)
	incq	%rcx
	testl	%ecx, %ecx
	je	.LBB27_34
	cmpl	$57, %ecx
	je	.LBB27_34
	vmovss	20(%r14,%r11,4), %xmm2
.LBB27_34:
	vmovss	%xmm2, 20(%r15,%r11,4)
	incq	%rcx
	vxorps	%xmm2, %xmm2, %xmm2
	vxorps	%xmm3, %xmm3, %xmm3
	testl	%ecx, %ecx
	je	.LBB27_37
	cmpl	$57, %ecx
	je	.LBB27_37
	vmovss	24(%r14,%r11,4), %xmm3
.LBB27_37:
	vmovss	%xmm3, 24(%r15,%r11,4)
	incq	%rcx
	testl	%ecx, %ecx
	je	.LBB27_40
	cmpl	$57, %ecx
	je	.LBB27_40
	vmovss	28(%r14,%r11,4), %xmm2
.LBB27_40:
	vmovss	%xmm2, 28(%r15,%r11,4)
	incq	%rcx
	movq	%rcx, %r11
	cmpq	$58, %rcx
	je	.LBB27_5
	jmp	.LBB27_16
.LBB27_9:
	xorl	%r11d, %r11d
	jmp	.LBB27_10
.LBB27_7:
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	vzeroupper
	retq
.Lfunc_end27:
	.size	.L__tvm_parallel_lambda.135, .Lfunc_end27-.L__tvm_parallel_lambda.135
	.cfi_endproc

	.p2align	4
	.type	.L__tvm_parallel_lambda.136,@function
.L__tvm_parallel_lambda.136:
.Lfunc_begin28:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$1208, %rsp
	.cfi_def_cfa_offset 1264
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdx, %rcx
	movl	8(%rsi), %esi
	leal	55(%rsi), %eax
	cltd
	idivl	%esi
	movl	%eax, %ebx
	leal	1(%rdi), %eax
	imull	%ebx, %eax
	cmpl	$56, %eax
	movl	$56, %edx
	cmovll	%eax, %edx
	imull	%edi, %ebx
	movl	%edx, 24(%rsp)
	cmpl	%edx, %ebx
	jge	.LBB28_20
	movl	(%rcx), %r14d
	movq	8(%rcx), %rax
	movq	16(%rcx), %rbp
	movq	24(%rcx), %rdx
	movq	%rdx, 240(%rsp)
	movq	32(%rcx), %rdx
	movq	%rdx, 232(%rsp)
	movq	40(%rcx), %rdx
	movq	%rdx, 224(%rsp)
	movq	48(%rcx), %rdx
	movq	%rdx, 216(%rsp)
	movq	56(%rcx), %rcx
	movq	%rcx, 208(%rsp)
	addq	$94288, %rax
	movq	%rax, 248(%rsp)
.LBB28_2:
	movl	$1792, %edx
	movl	$1, %edi
	movl	%r14d, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	callq	*(%rax)
	movq	%rax, %r15
	movl	$-1, %eax
	testq	%r15, %r15
	je	.LBB28_21
	.p2align	4
	movl	%r14d, 20(%rsp)
	movslq	%ebx, %rax
	imulq	$-1840700269, %rax, %rax
	shrq	$32, %rax
	addl	%ebx, %eax
	movl	%eax, %ecx
	shrl	$31, %ecx
	sarl	$2, %eax
	addl	%ecx, %eax
	leal	(,%rax,8), %ecx
	movl	%eax, %edx
	subl	%ecx, %edx
	addl	%ebx, %edx
	imull	$25088, %eax, %esi
	shll	$9, %eax
	leal	(%rax,%rax,8), %eax
	movl	%eax, 16(%rsp)
	imull	$464, %edx, %eax
	imull	$448, %edx, %edx
	addl	%esi, %edx
	movl	%edx, 12(%rsp)
	cltq
	movq	%rax, 200(%rsp)
	movslq	%ecx, %rax
	movq	%rax, 192(%rsp)
	xorl	%edi, %edi
.LBB28_4:
	movq	192(%rsp), %rax
	leaq	(%rax,%rdi,2), %rax
	movq	232(%rsp), %rcx
	vmovss	(%rcx,%rax,4), %xmm2
	vmovss	4(%rcx,%rax,4), %xmm3
	movq	224(%rsp), %rcx
	vmovss	(%rcx,%rax,4), %xmm4
	movq	216(%rsp), %rdx
	vmovss	(%rdx,%rax,4), %xmm5
	movq	208(%rsp), %rsi
	vmovss	(%rsi,%rax,4), %xmm6
	vinsertps	$16, %xmm2, %xmm2, %xmm0
	vinsertps	$32, %xmm2, %xmm0, %xmm0
	vinsertps	$48, %xmm2, %xmm0, %xmm0
	vinsertps	$16, %xmm2, %xmm2, %xmm1
	vinsertps	$32, %xmm2, %xmm1, %xmm1
	vinsertps	$48, %xmm2, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 752(%rsp)
	vinsertps	$16, %xmm2, %xmm2, %xmm0
	vinsertps	$32, %xmm2, %xmm0, %xmm0
	vinsertps	$48, %xmm2, %xmm0, %xmm0
	vinsertps	$16, %xmm2, %xmm2, %xmm1
	vinsertps	$32, %xmm2, %xmm1, %xmm1
	vinsertps	$48, %xmm2, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 720(%rsp)
	vinsertps	$16, %xmm4, %xmm4, %xmm0
	vinsertps	$32, %xmm4, %xmm0, %xmm0
	vinsertps	$48, %xmm4, %xmm0, %xmm0
	vinsertps	$16, %xmm4, %xmm4, %xmm1
	vinsertps	$32, %xmm4, %xmm1, %xmm1
	vinsertps	$48, %xmm4, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 688(%rsp)
	vinsertps	$16, %xmm4, %xmm4, %xmm0
	vinsertps	$32, %xmm4, %xmm0, %xmm0
	vinsertps	$48, %xmm4, %xmm0, %xmm0
	vinsertps	$16, %xmm4, %xmm4, %xmm1
	vinsertps	$32, %xmm4, %xmm1, %xmm1
	vinsertps	$48, %xmm4, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 656(%rsp)
	vinsertps	$16, %xmm6, %xmm6, %xmm0
	vinsertps	$32, %xmm6, %xmm0, %xmm0
	vinsertps	$48, %xmm6, %xmm0, %xmm0
	vinsertps	$16, %xmm6, %xmm6, %xmm1
	vinsertps	$32, %xmm6, %xmm1, %xmm1
	vinsertps	$48, %xmm6, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 624(%rsp)
	vinsertps	$16, %xmm5, %xmm5, %xmm0
	vinsertps	$32, %xmm5, %xmm0, %xmm0
	vinsertps	$48, %xmm5, %xmm0, %xmm0
	vinsertps	$16, %xmm5, %xmm5, %xmm1
	vinsertps	$32, %xmm5, %xmm1, %xmm1
	vinsertps	$48, %xmm5, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 1168(%rsp)
	vinsertps	$16, %xmm6, %xmm6, %xmm0
	vinsertps	$32, %xmm6, %xmm0, %xmm0
	vinsertps	$48, %xmm6, %xmm0, %xmm0
	vinsertps	$16, %xmm6, %xmm6, %xmm1
	vinsertps	$32, %xmm6, %xmm1, %xmm1
	vinsertps	$48, %xmm6, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 368(%rsp)
	vinsertps	$16, %xmm5, %xmm5, %xmm0
	vinsertps	$32, %xmm5, %xmm0, %xmm0
	vinsertps	$48, %xmm5, %xmm0, %xmm0
	vinsertps	$16, %xmm5, %xmm5, %xmm1
	vinsertps	$32, %xmm5, %xmm1, %xmm1
	vinsertps	$48, %xmm5, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 592(%rsp)
	vinsertps	$16, %xmm3, %xmm3, %xmm0
	vinsertps	$32, %xmm3, %xmm0, %xmm0
	vinsertps	$48, %xmm3, %xmm0, %xmm0
	vinsertps	$16, %xmm3, %xmm3, %xmm1
	vinsertps	$32, %xmm3, %xmm1, %xmm1
	vinsertps	$48, %xmm3, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 336(%rsp)
	vinsertps	$16, %xmm3, %xmm3, %xmm0
	vinsertps	$32, %xmm3, %xmm0, %xmm0
	vinsertps	$48, %xmm3, %xmm0, %xmm0
	vinsertps	$16, %xmm3, %xmm3, %xmm1
	vinsertps	$32, %xmm3, %xmm1, %xmm1
	vinsertps	$48, %xmm3, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 560(%rsp)
	vmovss	4(%rcx,%rax,4), %xmm7
	vinsertps	$16, %xmm7, %xmm7, %xmm0
	vinsertps	$32, %xmm7, %xmm0, %xmm0
	vinsertps	$48, %xmm7, %xmm0, %xmm0
	vinsertps	$16, %xmm7, %xmm7, %xmm1
	vinsertps	$32, %xmm7, %xmm1, %xmm1
	vinsertps	$48, %xmm7, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 304(%rsp)
	vinsertps	$16, %xmm7, %xmm7, %xmm0
	vinsertps	$32, %xmm7, %xmm0, %xmm0
	vinsertps	$48, %xmm7, %xmm0, %xmm0
	vinsertps	$16, %xmm7, %xmm7, %xmm1
	vinsertps	$32, %xmm7, %xmm1, %xmm1
	vinsertps	$48, %xmm7, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 528(%rsp)
	vmovss	4(%rsi,%rax,4), %xmm8
	vinsertps	$16, %xmm8, %xmm8, %xmm0
	vinsertps	$32, %xmm8, %xmm0, %xmm0
	vinsertps	$48, %xmm8, %xmm0, %xmm0
	vinsertps	$16, %xmm8, %xmm8, %xmm1
	vinsertps	$32, %xmm8, %xmm1, %xmm1
	vinsertps	$48, %xmm8, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 496(%rsp)
	vmovss	4(%rdx,%rax,4), %xmm9
	vinsertps	$16, %xmm9, %xmm9, %xmm0
	vinsertps	$32, %xmm9, %xmm0, %xmm0
	vinsertps	$48, %xmm9, %xmm0, %xmm0
	vinsertps	$16, %xmm9, %xmm9, %xmm1
	vinsertps	$32, %xmm9, %xmm1, %xmm1
	vinsertps	$48, %xmm9, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 464(%rsp)
	vinsertps	$16, %xmm8, %xmm8, %xmm0
	vinsertps	$32, %xmm8, %xmm0, %xmm0
	vinsertps	$48, %xmm8, %xmm0, %xmm0
	vinsertps	$16, %xmm8, %xmm8, %xmm1
	vinsertps	$32, %xmm8, %xmm1, %xmm1
	vinsertps	$48, %xmm8, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 1136(%rsp)
	vinsertps	$16, %xmm9, %xmm9, %xmm0
	vinsertps	$32, %xmm9, %xmm0, %xmm0
	vinsertps	$48, %xmm9, %xmm0, %xmm0
	vinsertps	$16, %xmm9, %xmm9, %xmm1
	vinsertps	$32, %xmm9, %xmm1, %xmm1
	vinsertps	$48, %xmm9, %xmm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	%ymm0, 432(%rsp)
	imull	$6272, %edi, %eax
	addl	12(%rsp), %eax
	cltq
	leal	(%rdi,%rdi,8), %ecx
	shll	$7, %ecx
	addl	16(%rsp), %ecx
	movq	%rcx, 176(%rsp)
	movq	240(%rsp), %rcx
	leaq	(%rcx,%rax,4), %r14
	movb	$1, %al
	vinsertps	$16, %xmm2, %xmm2, %xmm0
	vinsertps	$32, %xmm2, %xmm0, %xmm0
	vinsertps	$48, %xmm2, %xmm0, %xmm0
	vmovaps	%xmm0, 896(%rsp)
	vinsertps	$16, %xmm2, %xmm2, %xmm0
	vinsertps	$32, %xmm2, %xmm0, %xmm0
	vmovaps	%xmm2, 1024(%rsp)
	vinsertps	$48, %xmm2, %xmm0, %xmm0
	vmovaps	%xmm0, 112(%rsp)
	vinsertps	$16, %xmm4, %xmm4, %xmm0
	vinsertps	$32, %xmm4, %xmm0, %xmm0
	vinsertps	$48, %xmm4, %xmm0, %xmm0
	vmovaps	%xmm0, 880(%rsp)
	vinsertps	$16, %xmm4, %xmm4, %xmm0
	vinsertps	$32, %xmm4, %xmm0, %xmm0
	vmovaps	%xmm4, 992(%rsp)
	vinsertps	$48, %xmm4, %xmm0, %xmm0
	vmovaps	%xmm0, 64(%rsp)
	vinsertps	$16, %xmm6, %xmm6, %xmm0
	vinsertps	$32, %xmm6, %xmm0, %xmm0
	vinsertps	$48, %xmm6, %xmm0, %xmm0
	vmovaps	%xmm0, 864(%rsp)
	vinsertps	$16, %xmm5, %xmm5, %xmm0
	vinsertps	$32, %xmm5, %xmm0, %xmm0
	vinsertps	$48, %xmm5, %xmm0, %xmm0
	vmovaps	%xmm0, 848(%rsp)
	vinsertps	$16, %xmm6, %xmm6, %xmm0
	vinsertps	$32, %xmm6, %xmm0, %xmm0
	vmovaps	%xmm6, 960(%rsp)
	vinsertps	$48, %xmm6, %xmm0, %xmm0
	vmovups	%ymm0, 1104(%rsp)
	vinsertps	$16, %xmm5, %xmm5, %xmm0
	vinsertps	$32, %xmm5, %xmm0, %xmm0
	vmovaps	%xmm5, 976(%rsp)
	vinsertps	$48, %xmm5, %xmm0, %xmm0
	vmovups	%ymm0, 1072(%rsp)
	vinsertps	$16, %xmm3, %xmm3, %xmm0
	vinsertps	$32, %xmm3, %xmm0, %xmm0
	vinsertps	$48, %xmm3, %xmm0, %xmm0
	vmovaps	%xmm0, 832(%rsp)
	vinsertps	$16, %xmm3, %xmm3, %xmm0
	vinsertps	$32, %xmm3, %xmm0, %xmm0
	vmovaps	%xmm3, 1008(%rsp)
	vinsertps	$48, %xmm3, %xmm0, %xmm0
	vmovaps	%xmm0, 288(%rsp)
	vinsertps	$16, %xmm7, %xmm7, %xmm0
	vinsertps	$32, %xmm7, %xmm0, %xmm0
	vinsertps	$48, %xmm7, %xmm0, %xmm0
	vmovaps	%xmm0, 816(%rsp)
	vinsertps	$16, %xmm7, %xmm7, %xmm0
	vinsertps	$32, %xmm7, %xmm0, %xmm0
	vmovaps	%xmm7, 944(%rsp)
	vinsertps	$48, %xmm7, %xmm0, %xmm0
	vmovaps	%xmm0, 160(%rsp)
	vinsertps	$16, %xmm8, %xmm8, %xmm0
	vinsertps	$32, %xmm8, %xmm0, %xmm0
	vinsertps	$48, %xmm8, %xmm0, %xmm0
	vmovaps	%xmm0, 800(%rsp)
	vinsertps	$16, %xmm9, %xmm9, %xmm0
	vinsertps	$32, %xmm9, %xmm0, %xmm0
	vinsertps	$48, %xmm9, %xmm0, %xmm0
	vmovaps	%xmm0, 784(%rsp)
	vinsertps	$16, %xmm8, %xmm8, %xmm0
	vinsertps	$32, %xmm8, %xmm0, %xmm0
	vmovaps	%xmm8, 928(%rsp)
	vinsertps	$48, %xmm8, %xmm0, %xmm0
	vmovups	%ymm0, 400(%rsp)
	vinsertps	$16, %xmm9, %xmm9, %xmm0
	vinsertps	$32, %xmm9, %xmm0, %xmm0
	vmovaps	%xmm9, 912(%rsp)
	vinsertps	$48, %xmm9, %xmm0, %xmm0
	vmovups	%ymm0, 1040(%rsp)
	xorl	%r12d, %r12d
.LBB28_5:
	movl	%eax, 8(%rsp)
	movq	%rdi, 184(%rsp)
	movl	$1792, %edx
	movq	%r15, %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	movq	200(%rsp), %rax
	addq	%r12, %rax
	movq	248(%rsp), %rcx
	leaq	(%rcx,%rax,4), %rsi
	xorl	%ecx, %ecx
.LBB28_6:
	movl	%ebx, 28(%rsp)
	leal	(%rcx,%rcx,8), %eax
	movq	176(%rsp), %rdx
	leal	(%rdx,%rax,8), %eax
	movl	%eax, 80(%rsp)
	movq	%rsi, 32(%rsp)
	movq	%rsi, %rax
	xorl	%edi, %edi
.LBB28_7:
	leal	(%rdi,%rdi,2), %r8d
	addl	80(%rsp), %r8d
	movq	%rax, %rsi
	xorl	%r10d, %r10d
	.p2align	4
.LBB28_8:
	leal	(%r8,%r10), %r11d
	movb	$1, %dl
	xorl	%r9d, %r9d
	.p2align	4
.LBB28_9:
	leal	(%r9,%r9,8), %ebx
	shll	$6, %ebx
	addl	%r11d, %ebx
	movslq	%ebx, %rbx
	vbroadcastss	(%rbp,%rbx,4), %xmm0
	vbroadcastss	36(%rbp,%rbx,4), %xmm1
	vbroadcastss	72(%rbp,%rbx,4), %xmm2
	vbroadcastss	108(%rbp,%rbx,4), %xmm3
	vbroadcastss	144(%rbp,%rbx,4), %xmm4
	vbroadcastss	180(%rbp,%rbx,4), %xmm5
	vbroadcastss	216(%rbp,%rbx,4), %xmm6
	vbroadcastss	252(%rbp,%rbx,4), %xmm7
	imulq	$896, %r9, %r13
	addq	%r15, %r13
	movl	$96, %ebx
	movq	%rsi, %r9
	.p2align	4
.LBB28_10:
	vmovups	-94288(%r9), %xmm8
	vfmadd213ps	-96(%r13,%rbx), %xmm0, %xmm8
	vfmadd231ps	-80832(%r9), %xmm1, %xmm8
	vfmadd231ps	-67376(%r9), %xmm2, %xmm8
	vfmadd231ps	-53920(%r9), %xmm3, %xmm8
	vfmadd231ps	-40464(%r9), %xmm4, %xmm8
	vfmadd231ps	-27008(%r9), %xmm5, %xmm8
	vfmadd231ps	-13552(%r9), %xmm6, %xmm8
	vfmadd231ps	-96(%r9), %xmm7, %xmm8
	vmovups	%xmm8, -96(%r13,%rbx)
	vmovups	-94272(%r9), %xmm8
	vfmadd213ps	-80(%r13,%rbx), %xmm0, %xmm8
	vfmadd231ps	-80816(%r9), %xmm1, %xmm8
	vfmadd231ps	-67360(%r9), %xmm2, %xmm8
	vfmadd231ps	-53904(%r9), %xmm3, %xmm8
	vfmadd231ps	-40448(%r9), %xmm4, %xmm8
	vfmadd231ps	-26992(%r9), %xmm5, %xmm8
	vfmadd231ps	-13536(%r9), %xmm6, %xmm8
	vfmadd231ps	-80(%r9), %xmm7, %xmm8
	vmovups	%xmm8, -80(%r13,%rbx)
	vmovups	-94256(%r9), %xmm8
	vfmadd213ps	-64(%r13,%rbx), %xmm0, %xmm8
	vfmadd231ps	-80800(%r9), %xmm1, %xmm8
	vfmadd231ps	-67344(%r9), %xmm2, %xmm8
	vfmadd231ps	-53888(%r9), %xmm3, %xmm8
	vfmadd231ps	-40432(%r9), %xmm4, %xmm8
	vfmadd231ps	-26976(%r9), %xmm5, %xmm8
	vfmadd231ps	-13520(%r9), %xmm6, %xmm8
	vfmadd231ps	-64(%r9), %xmm7, %xmm8
	vmovups	%xmm8, -64(%r13,%rbx)
	vmovups	-94240(%r9), %xmm8
	vfmadd213ps	-48(%r13,%rbx), %xmm0, %xmm8
	vfmadd231ps	-80784(%r9), %xmm1, %xmm8
	vfmadd231ps	-67328(%r9), %xmm2, %xmm8
	vfmadd231ps	-53872(%r9), %xmm3, %xmm8
	vfmadd231ps	-40416(%r9), %xmm4, %xmm8
	vfmadd231ps	-26960(%r9), %xmm5, %xmm8
	vfmadd231ps	-13504(%r9), %xmm6, %xmm8
	vfmadd231ps	-48(%r9), %xmm7, %xmm8
	vmovups	%xmm8, -48(%r13,%rbx)
	vmovups	-94224(%r9), %xmm8
	vfmadd213ps	-32(%r13,%rbx), %xmm0, %xmm8
	vfmadd231ps	-80768(%r9), %xmm1, %xmm8
	vfmadd231ps	-67312(%r9), %xmm2, %xmm8
	vfmadd231ps	-53856(%r9), %xmm3, %xmm8
	vfmadd231ps	-40400(%r9), %xmm4, %xmm8
	vfmadd231ps	-26944(%r9), %xmm5, %xmm8
	vfmadd231ps	-13488(%r9), %xmm6, %xmm8
	vfmadd231ps	-32(%r9), %xmm7, %xmm8
	vmovups	%xmm8, -32(%r13,%rbx)
	vmovups	-94208(%r9), %xmm8
	vfmadd213ps	-16(%r13,%rbx), %xmm0, %xmm8
	vfmadd231ps	-80752(%r9), %xmm1, %xmm8
	vfmadd231ps	-67296(%r9), %xmm2, %xmm8
	vfmadd231ps	-53840(%r9), %xmm3, %xmm8
	vfmadd231ps	-40384(%r9), %xmm4, %xmm8
	vfmadd231ps	-26928(%r9), %xmm5, %xmm8
	vfmadd231ps	-13472(%r9), %xmm6, %xmm8
	vfmadd231ps	-16(%r9), %xmm7, %xmm8
	vmovups	%xmm8, -16(%r13,%rbx)
	vmovups	-94192(%r9), %xmm8
	vfmadd213ps	(%r13,%rbx), %xmm0, %xmm8
	vfmadd231ps	-80736(%r9), %xmm1, %xmm8
	vfmadd231ps	-67280(%r9), %xmm2, %xmm8
	vfmadd231ps	-53824(%r9), %xmm3, %xmm8
	vfmadd231ps	-40368(%r9), %xmm4, %xmm8
	vfmadd231ps	-26912(%r9), %xmm5, %xmm8
	vfmadd231ps	-13456(%r9), %xmm6, %xmm8
	vfmadd231ps	(%r9), %xmm7, %xmm8
	vmovups	%xmm8, (%r13,%rbx)
	addq	$112, %rbx
	addq	$232, %r9
	cmpq	$992, %rbx
	jne	.LBB28_10
	movl	$1, %r9d
	testb	$1, %dl
	movl	$0, %edx
	jne	.LBB28_9
	incq	%r10
	addq	$4, %rsi
	cmpq	$3, %r10
	jne	.LBB28_8
	.p2align	4
	incq	%rdi
	addq	$232, %rax
	cmpq	$3, %rdi
	jne	.LBB28_7
	.p2align	4
	incq	%rcx
	movq	32(%rsp), %rsi
	addq	$107648, %rsi
	cmpq	$8, %rcx
	movl	28(%rsp), %ebx
	jne	.LBB28_6
	.p2align	4
	vmovups	(%r15), %ymm1
	vmovups	32(%r15), %ymm2
	vmovups	64(%r15), %ymm3
	vmovaps	1024(%rsp), %xmm4
	vinsertps	$16, %xmm4, %xmm4, %xmm0
	vinsertps	$32, %xmm4, %xmm0, %xmm0
	vinsertps	$48, %xmm4, %xmm0, %xmm0
	vinsertf128	$1, 896(%rsp), %ymm0, %ymm0
	vmovups	%ymm0, 80(%rsp)
	vsubps	%ymm0, %ymm1, %ymm4
	vmovaps	992(%rsp), %xmm5
	vinsertps	$16, %xmm5, %xmm5, %xmm1
	vinsertps	$32, %xmm5, %xmm1, %xmm1
	vinsertps	$48, %xmm5, %xmm1, %xmm1
	vinsertf128	$1, 880(%rsp), %ymm1, %ymm0
	vmovups	%ymm0, 32(%rsp)
	vdivps	%ymm0, %ymm4, %ymm4
	vmovups	720(%rsp), %ymm10
	vsubps	%ymm10, %ymm2, %ymm2
	vmovups	688(%rsp), %ymm8
	vdivps	%ymm8, %ymm2, %ymm5
	vmovups	752(%rsp), %ymm13
	vsubps	%ymm13, %ymm3, %ymm2
	vmovups	656(%rsp), %ymm15
	vdivps	%ymm15, %ymm2, %ymm6
	vmovups	1168(%rsp), %ymm14
	vfmadd213ps	624(%rsp), %ymm14, %ymm6
	vmovups	368(%rsp), %ymm0
	vfmadd132ps	592(%rsp), %ymm0, %ymm5
	vmovaps	960(%rsp), %xmm3
	vinsertps	$16, %xmm3, %xmm3, %xmm2
	vinsertps	$32, %xmm3, %xmm2, %xmm2
	vinsertps	$48, %xmm3, %xmm2, %xmm2
	vinsertf128	$1, 864(%rsp), %ymm2, %ymm1
	vmovaps	976(%rsp), %xmm7
	vinsertps	$16, %xmm7, %xmm7, %xmm3
	vinsertps	$32, %xmm7, %xmm3, %xmm3
	vinsertps	$48, %xmm7, %xmm3, %xmm3
	vinsertf128	$1, 848(%rsp), %ymm3, %ymm9
	vfmadd213ps	%ymm1, %ymm9, %ymm4
	vmovaps	%ymm1, %ymm3
	vmovups	%ymm1, 256(%rsp)
	vxorps	%xmm1, %xmm1, %xmm1
	vcmpltps	%ymm6, %ymm1, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vcmpltps	%ymm5, %ymm1, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm4, %ymm1, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vmovups	96(%r15), %xmm7
	vmovaps	112(%rsp), %xmm0
	vsubps	%xmm0, %xmm7, %xmm7
	vmovaps	64(%rsp), %xmm1
	vdivps	%xmm1, %xmm7, %xmm7
	vmovups	1072(%rsp), %ymm12
	vfmadd213ps	1104(%rsp), %ymm12, %ymm7
	vmovups	%ymm4, (%r14,%r12,4)
	vmovups	%ymm5, 32(%r14,%r12,4)
	vmovups	%ymm6, 64(%r14,%r12,4)
	vxorps	%xmm4, %xmm4, %xmm4
	vcmpltps	%xmm7, %xmm4, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 96(%r14,%r12,4)
	vmovups	112(%r15), %ymm4
	vmovups	144(%r15), %ymm5
	vmovups	176(%r15), %ymm6
	vmovaps	%ymm13, %ymm2
	vsubps	%ymm13, %ymm6, %ymm6
	vmovaps	%ymm15, %ymm13
	vdivps	%ymm15, %ymm6, %ymm6
	vsubps	%ymm10, %ymm5, %ymm5
	vdivps	%ymm8, %ymm5, %ymm5
	vmovups	80(%rsp), %ymm15
	vsubps	%ymm15, %ymm4, %ymm4
	vmovups	32(%rsp), %ymm8
	vdivps	%ymm8, %ymm4, %ymm4
	vfmadd213ps	%ymm3, %ymm9, %ymm4
	vmovaps	%ymm9, %ymm10
	vmovups	368(%rsp), %ymm11
	vmovups	592(%rsp), %ymm3
	vfmadd213ps	%ymm11, %ymm3, %ymm5
	vmovups	624(%rsp), %ymm1
	vfmadd213ps	%ymm1, %ymm14, %ymm6
	vxorps	%xmm9, %xmm9, %xmm9
	vcmpltps	%ymm4, %ymm9, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm9, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm9, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	208(%r15), %xmm7
	vsubps	%xmm0, %xmm7, %xmm7
	vmovaps	%xmm0, %xmm14
	vdivps	64(%rsp), %xmm7, %xmm7
	vmovups	1104(%rsp), %ymm0
	vfmadd213ps	%ymm0, %ymm12, %ymm7
	vmovups	%ymm6, 288(%r14,%r12,4)
	vmovups	%ymm5, 256(%r14,%r12,4)
	vmovups	%ymm4, 224(%r14,%r12,4)
	vxorps	%xmm4, %xmm4, %xmm4
	vcmpltps	%xmm7, %xmm4, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 320(%r14,%r12,4)
	vmovups	224(%r15), %ymm4
	vmovups	256(%r15), %ymm5
	vmovups	288(%r15), %ymm6
	vsubps	%ymm2, %ymm6, %ymm6
	vdivps	%ymm13, %ymm6, %ymm6
	vmovups	720(%rsp), %ymm9
	vsubps	%ymm9, %ymm5, %ymm5
	vmovups	688(%rsp), %ymm2
	vdivps	%ymm2, %ymm5, %ymm5
	vsubps	%ymm15, %ymm4, %ymm4
	vdivps	%ymm8, %ymm4, %ymm4
	vmovups	%ymm10, 128(%rsp)
	vmovups	256(%rsp), %ymm15
	vfmadd213ps	%ymm15, %ymm10, %ymm4
	vfmadd213ps	%ymm11, %ymm3, %ymm5
	vmovups	1168(%rsp), %ymm3
	vfmadd213ps	%ymm1, %ymm3, %ymm6
	vxorps	%xmm1, %xmm1, %xmm1
	vcmpltps	%ymm4, %ymm1, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm1, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm1, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	320(%r15), %xmm7
	vsubps	%xmm14, %xmm7, %xmm7
	vmovaps	%xmm14, %xmm8
	vdivps	64(%rsp), %xmm7, %xmm7
	vfmadd213ps	%ymm0, %ymm12, %ymm7
	vmovups	%ymm6, 512(%r14,%r12,4)
	vmovups	%ymm5, 480(%r14,%r12,4)
	vmovups	%ymm4, 448(%r14,%r12,4)
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%xmm7, %xmm0, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 544(%r14,%r12,4)
	vmovups	336(%r15), %ymm4
	vmovups	368(%r15), %ymm5
	vmovups	400(%r15), %ymm6
	vmovups	752(%rsp), %ymm1
	vsubps	%ymm1, %ymm6, %ymm6
	vdivps	%ymm13, %ymm6, %ymm6
	vsubps	%ymm9, %ymm5, %ymm5
	vdivps	%ymm2, %ymm5, %ymm5
	vmovaps	%ymm2, %ymm12
	vsubps	80(%rsp), %ymm4, %ymm4
	vdivps	32(%rsp), %ymm4, %ymm4
	vfmadd213ps	%ymm15, %ymm10, %ymm4
	vmovups	592(%rsp), %ymm11
	vmovups	368(%rsp), %ymm14
	vfmadd213ps	%ymm14, %ymm11, %ymm5
	vfmadd213ps	624(%rsp), %ymm3, %ymm6
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%ymm4, %ymm0, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm0, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm0, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	432(%r15), %xmm7
	vsubps	%xmm8, %xmm7, %xmm7
	vmovaps	64(%rsp), %xmm10
	vdivps	%xmm10, %xmm7, %xmm7
	vmovups	1104(%rsp), %ymm9
	vmovups	1072(%rsp), %ymm13
	vfmadd213ps	%ymm9, %ymm13, %ymm7
	vmovups	%ymm6, 736(%r14,%r12,4)
	vmovups	%ymm5, 704(%r14,%r12,4)
	vmovups	%ymm4, 672(%r14,%r12,4)
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%xmm7, %xmm0, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 768(%r14,%r12,4)
	vmovups	448(%r15), %ymm4
	vmovups	480(%r15), %ymm5
	vmovups	512(%r15), %ymm6
	vsubps	%ymm1, %ymm6, %ymm6
	vmovups	656(%rsp), %ymm3
	vdivps	%ymm3, %ymm6, %ymm6
	vmovups	720(%rsp), %ymm2
	vsubps	%ymm2, %ymm5, %ymm5
	vdivps	%ymm12, %ymm5, %ymm5
	vmovups	80(%rsp), %ymm0
	vsubps	%ymm0, %ymm4, %ymm4
	vmovups	32(%rsp), %ymm1
	vdivps	%ymm1, %ymm4, %ymm4
	vfmadd132ps	128(%rsp), %ymm15, %ymm4
	vmovaps	%ymm14, %ymm8
	vfmadd213ps	%ymm14, %ymm11, %ymm5
	vmovups	624(%rsp), %ymm11
	vmovups	1168(%rsp), %ymm14
	vfmadd213ps	%ymm11, %ymm14, %ymm6
	vxorps	%xmm12, %xmm12, %xmm12
	vcmpltps	%ymm4, %ymm12, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm12, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm12, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	544(%r15), %xmm7
	vsubps	112(%rsp), %xmm7, %xmm7
	vdivps	%xmm10, %xmm7, %xmm7
	vfmadd213ps	%ymm9, %ymm13, %ymm7
	vmovups	%ymm6, 960(%r14,%r12,4)
	vmovups	%ymm5, 928(%r14,%r12,4)
	vmovups	%ymm4, 896(%r14,%r12,4)
	vxorps	%xmm4, %xmm4, %xmm4
	vcmpltps	%xmm7, %xmm4, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 992(%r14,%r12,4)
	vmovups	560(%r15), %ymm4
	vmovups	592(%r15), %ymm5
	vmovups	624(%r15), %ymm6
	vmovups	752(%rsp), %ymm10
	vsubps	%ymm10, %ymm6, %ymm6
	vdivps	%ymm3, %ymm6, %ymm6
	vsubps	%ymm2, %ymm5, %ymm5
	vmovups	688(%rsp), %ymm13
	vdivps	%ymm13, %ymm5, %ymm5
	vsubps	%ymm0, %ymm4, %ymm4
	vmovaps	%ymm0, %ymm12
	vmovaps	%ymm1, %ymm0
	vdivps	%ymm1, %ymm4, %ymm4
	vmovups	128(%rsp), %ymm1
	vfmadd213ps	%ymm15, %ymm1, %ymm4
	vmovups	592(%rsp), %ymm2
	vfmadd213ps	%ymm8, %ymm2, %ymm5
	vmovaps	%ymm14, %ymm8
	vfmadd213ps	%ymm11, %ymm14, %ymm6
	vmovaps	%ymm11, %ymm14
	vxorps	%xmm3, %xmm3, %xmm3
	vcmpltps	%ymm4, %ymm3, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm3, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm3, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	656(%r15), %xmm7
	vsubps	112(%rsp), %xmm7, %xmm7
	vmovaps	64(%rsp), %xmm3
	vdivps	%xmm3, %xmm7, %xmm7
	vmovups	1072(%rsp), %ymm15
	vfmadd213ps	%ymm9, %ymm15, %ymm7
	vmovups	%ymm6, 1184(%r14,%r12,4)
	vmovups	%ymm5, 1152(%r14,%r12,4)
	vmovups	%ymm4, 1120(%r14,%r12,4)
	vxorps	%xmm4, %xmm4, %xmm4
	vcmpltps	%xmm7, %xmm4, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 1216(%r14,%r12,4)
	vmovups	672(%r15), %ymm4
	vmovups	704(%r15), %ymm5
	vmovups	736(%r15), %ymm6
	vsubps	%ymm12, %ymm4, %ymm4
	vsubps	%ymm10, %ymm6, %ymm6
	vdivps	656(%rsp), %ymm6, %ymm6
	vmovups	720(%rsp), %ymm11
	vsubps	%ymm11, %ymm5, %ymm5
	vdivps	%ymm13, %ymm5, %ymm5
	vdivps	%ymm0, %ymm4, %ymm4
	vmovups	256(%rsp), %ymm13
	vfmadd213ps	%ymm13, %ymm1, %ymm4
	vfmadd213ps	368(%rsp), %ymm2, %ymm5
	vfmadd213ps	%ymm14, %ymm8, %ymm6
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%ymm4, %ymm0, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm0, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm0, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	768(%r15), %xmm7
	vmovaps	112(%rsp), %xmm1
	vsubps	%xmm1, %xmm7, %xmm7
	vdivps	%xmm3, %xmm7, %xmm7
	vmovaps	%ymm15, %ymm10
	vfmadd213ps	%ymm9, %ymm15, %ymm7
	vmovups	%ymm6, 1408(%r14,%r12,4)
	vmovups	%ymm5, 1376(%r14,%r12,4)
	vmovups	%ymm4, 1344(%r14,%r12,4)
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%xmm7, %xmm0, %xmm4
	vxorps	%xmm15, %xmm15, %xmm15
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 1440(%r14,%r12,4)
	vmovups	880(%r15), %xmm4
	vmovups	784(%r15), %ymm5
	vmovups	816(%r15), %ymm6
	vmovups	848(%r15), %ymm7
	vsubps	%ymm12, %ymm5, %ymm0
	vsubps	%ymm11, %ymm6, %ymm5
	vsubps	752(%rsp), %ymm7, %ymm6
	vdivps	656(%rsp), %ymm6, %ymm6
	vsubps	%xmm1, %xmm4, %xmm4
	vdivps	688(%rsp), %ymm5, %ymm5
	vdivps	32(%rsp), %ymm0, %ymm0
	vdivps	%xmm3, %xmm4, %xmm1
	vfmadd132ps	128(%rsp), %ymm13, %ymm0
	vfmadd213ps	368(%rsp), %ymm2, %ymm5
	vfmadd213ps	%ymm14, %ymm8, %ymm6
	vfmadd213ps	%ymm9, %ymm10, %ymm1
	vxorps	%xmm4, %xmm4, %xmm4
	vcmpltps	%ymm6, %ymm4, %ymm2
	vcmpltps	%ymm5, %ymm4, %ymm3
	vcmpltps	%ymm0, %ymm4, %ymm4
	vandps	%ymm0, %ymm4, %ymm0
	vandps	%ymm5, %ymm3, %ymm3
	vandps	%ymm6, %ymm2, %ymm2
	vmovups	%ymm2, 1632(%r14,%r12,4)
	vmovups	%ymm3, 1600(%r14,%r12,4)
	vmovups	%ymm0, 1568(%r14,%r12,4)
	vcmpltps	%xmm1, %xmm15, %xmm0
	vandps	%xmm1, %xmm0, %xmm0
	vmovaps	%xmm0, 1664(%r14,%r12,4)
	vmovups	896(%r15), %ymm1
	vmovups	928(%r15), %ymm2
	vmovups	960(%r15), %ymm3
	vmovaps	1008(%rsp), %xmm4
	vinsertps	$16, %xmm4, %xmm4, %xmm0
	vinsertps	$32, %xmm4, %xmm0, %xmm0
	vinsertps	$48, %xmm4, %xmm0, %xmm0
	vinsertf128	$1, 832(%rsp), %ymm0, %ymm6
	vmovups	%ymm6, 32(%rsp)
	vmovups	560(%rsp), %ymm14
	vsubps	%ymm14, %ymm3, %ymm3
	vdivps	304(%rsp), %ymm3, %ymm4
	vsubps	336(%rsp), %ymm2, %ymm2
	vmovups	528(%rsp), %ymm15
	vdivps	%ymm15, %ymm2, %ymm5
	vsubps	%ymm6, %ymm1, %ymm2
	vmovaps	944(%rsp), %xmm3
	vinsertps	$16, %xmm3, %xmm3, %xmm1
	vinsertps	$32, %xmm3, %xmm1, %xmm1
	vinsertps	$48, %xmm3, %xmm1, %xmm1
	vinsertf128	$1, 816(%rsp), %ymm1, %ymm11
	vdivps	%ymm11, %ymm2, %ymm6
	vmovups	%ymm11, 256(%rsp)
	vmovaps	928(%rsp), %xmm3
	vinsertps	$16, %xmm3, %xmm3, %xmm2
	vinsertps	$32, %xmm3, %xmm2, %xmm2
	vinsertps	$48, %xmm3, %xmm2, %xmm2
	vinsertf128	$1, 800(%rsp), %ymm2, %ymm2
	vmovaps	912(%rsp), %xmm7
	vinsertps	$16, %xmm7, %xmm7, %xmm3
	vinsertps	$32, %xmm7, %xmm3, %xmm3
	vinsertps	$48, %xmm7, %xmm3, %xmm3
	vinsertf128	$1, 784(%rsp), %ymm3, %ymm8
	vfmadd213ps	%ymm2, %ymm8, %ymm6
	vmovups	%ymm8, 128(%rsp)
	vmovups	%ymm2, 80(%rsp)
	vmovups	496(%rsp), %ymm13
	vmovups	464(%rsp), %ymm3
	vfmadd213ps	%ymm13, %ymm3, %ymm5
	vmovups	1136(%rsp), %ymm0
	vfmadd132ps	432(%rsp), %ymm0, %ymm4
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%ymm6, %ymm0, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vcmpltps	%ymm5, %ymm0, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm4, %ymm0, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vmovups	992(%r15), %xmm7
	vmovaps	288(%rsp), %xmm10
	vsubps	%xmm10, %xmm7, %xmm7
	vdivps	160(%rsp), %xmm7, %xmm7
	vmovups	400(%rsp), %ymm12
	vmovups	1040(%rsp), %ymm9
	vfmadd213ps	%ymm12, %ymm9, %ymm7
	vmovups	%ymm4, 12608(%r14,%r12,4)
	vmovups	%ymm5, 12576(%r14,%r12,4)
	vmovups	%ymm6, 12544(%r14,%r12,4)
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%xmm7, %xmm0, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 12640(%r14,%r12,4)
	vmovups	1008(%r15), %ymm4
	vmovups	1040(%r15), %ymm5
	vmovups	1072(%r15), %ymm6
	vsubps	%ymm14, %ymm6, %ymm6
	vmovups	304(%rsp), %ymm1
	vdivps	%ymm1, %ymm6, %ymm6
	vmovups	336(%rsp), %ymm0
	vsubps	%ymm0, %ymm5, %ymm5
	vdivps	%ymm15, %ymm5, %ymm5
	vsubps	32(%rsp), %ymm4, %ymm4
	vdivps	%ymm11, %ymm4, %ymm4
	vfmadd213ps	%ymm2, %ymm8, %ymm4
	vfmadd213ps	%ymm13, %ymm3, %ymm5
	vmovaps	%ymm3, %ymm14
	vmovaps	%ymm13, %ymm2
	vmovups	1136(%rsp), %ymm11
	vmovups	432(%rsp), %ymm15
	vfmadd213ps	%ymm11, %ymm15, %ymm6
	vxorps	%xmm8, %xmm8, %xmm8
	vcmpltps	%ymm4, %ymm8, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm8, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm8, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	1104(%r15), %xmm7
	vsubps	%xmm10, %xmm7, %xmm7
	vmovaps	%xmm10, %xmm8
	vmovaps	160(%rsp), %xmm3
	vdivps	%xmm3, %xmm7, %xmm7
	vfmadd213ps	%ymm12, %ymm9, %ymm7
	vmovups	%ymm6, 12832(%r14,%r12,4)
	vmovups	%ymm5, 12800(%r14,%r12,4)
	vmovups	%ymm4, 12768(%r14,%r12,4)
	vxorps	%xmm4, %xmm4, %xmm4
	vcmpltps	%xmm7, %xmm4, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 12864(%r14,%r12,4)
	vmovups	1120(%r15), %ymm4
	vmovups	1152(%r15), %ymm5
	vmovups	1184(%r15), %ymm6
	vmovups	560(%rsp), %ymm10
	vsubps	%ymm10, %ymm6, %ymm6
	vdivps	%ymm1, %ymm6, %ymm6
	vsubps	%ymm0, %ymm5, %ymm5
	vmovups	528(%rsp), %ymm0
	vdivps	%ymm0, %ymm5, %ymm5
	vmovups	32(%rsp), %ymm13
	vsubps	%ymm13, %ymm4, %ymm4
	vmovups	256(%rsp), %ymm12
	vdivps	%ymm12, %ymm4, %ymm4
	vmovups	80(%rsp), %ymm9
	vmovups	128(%rsp), %ymm1
	vfmadd213ps	%ymm9, %ymm1, %ymm4
	vfmadd213ps	%ymm2, %ymm14, %ymm5
	vfmadd213ps	%ymm11, %ymm15, %ymm6
	vmovaps	%ymm11, %ymm15
	vxorps	%xmm2, %xmm2, %xmm2
	vcmpltps	%ymm4, %ymm2, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm2, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm2, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	1216(%r15), %xmm7
	vmovaps	%xmm8, %xmm11
	vsubps	%xmm8, %xmm7, %xmm7
	vdivps	%xmm3, %xmm7, %xmm7
	vmovups	1040(%rsp), %ymm14
	vmovups	400(%rsp), %ymm8
	vfmadd213ps	%ymm8, %ymm14, %ymm7
	vmovups	%ymm6, 13056(%r14,%r12,4)
	vmovups	%ymm5, 13024(%r14,%r12,4)
	vmovups	%ymm4, 12992(%r14,%r12,4)
	vxorps	%xmm2, %xmm2, %xmm2
	vcmpltps	%xmm7, %xmm2, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 13088(%r14,%r12,4)
	vmovups	1232(%r15), %ymm4
	vmovups	1264(%r15), %ymm5
	vmovups	1296(%r15), %ymm6
	vsubps	%ymm10, %ymm6, %ymm6
	vmovups	304(%rsp), %ymm3
	vdivps	%ymm3, %ymm6, %ymm6
	vmovups	336(%rsp), %ymm2
	vsubps	%ymm2, %ymm5, %ymm5
	vdivps	%ymm0, %ymm5, %ymm5
	vsubps	%ymm13, %ymm4, %ymm4
	vmovaps	%ymm12, %ymm13
	vdivps	%ymm12, %ymm4, %ymm4
	vfmadd213ps	%ymm9, %ymm1, %ymm4
	vmovups	496(%rsp), %ymm1
	vfmadd132ps	464(%rsp), %ymm1, %ymm5
	vmovups	432(%rsp), %ymm12
	vfmadd213ps	%ymm15, %ymm12, %ymm6
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%ymm4, %ymm0, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm0, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm0, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	1328(%r15), %xmm7
	vmovaps	%xmm11, %xmm9
	vsubps	%xmm11, %xmm7, %xmm7
	vmovaps	160(%rsp), %xmm10
	vdivps	%xmm10, %xmm7, %xmm7
	vfmadd213ps	%ymm8, %ymm14, %ymm7
	vmovups	%ymm6, 13280(%r14,%r12,4)
	vmovups	%ymm5, 13248(%r14,%r12,4)
	vmovups	%ymm4, 13216(%r14,%r12,4)
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%xmm7, %xmm0, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 13312(%r14,%r12,4)
	vmovups	1344(%r15), %ymm4
	vmovups	1376(%r15), %ymm5
	vmovups	1408(%r15), %ymm6
	vmovups	560(%rsp), %ymm0
	vsubps	%ymm0, %ymm6, %ymm6
	vdivps	%ymm3, %ymm6, %ymm6
	vsubps	%ymm2, %ymm5, %ymm5
	vmovups	528(%rsp), %ymm3
	vdivps	%ymm3, %ymm5, %ymm5
	vmovups	32(%rsp), %ymm8
	vsubps	%ymm8, %ymm4, %ymm4
	vdivps	%ymm13, %ymm4, %ymm4
	vmovaps	%ymm13, %ymm14
	vmovups	128(%rsp), %ymm11
	vfmadd213ps	80(%rsp), %ymm11, %ymm4
	vmovups	464(%rsp), %ymm2
	vfmadd213ps	%ymm1, %ymm2, %ymm5
	vfmadd213ps	%ymm15, %ymm12, %ymm6
	vxorps	%xmm1, %xmm1, %xmm1
	vcmpltps	%ymm4, %ymm1, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm1, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm1, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	1440(%r15), %xmm7
	vsubps	%xmm9, %xmm7, %xmm7
	vdivps	%xmm10, %xmm7, %xmm7
	vmovaps	%xmm10, %xmm15
	vmovups	1040(%rsp), %ymm12
	vfmadd213ps	400(%rsp), %ymm12, %ymm7
	vmovups	%ymm6, 13504(%r14,%r12,4)
	vmovups	%ymm5, 13472(%r14,%r12,4)
	vmovups	%ymm4, 13440(%r14,%r12,4)
	vxorps	%xmm1, %xmm1, %xmm1
	vcmpltps	%xmm7, %xmm1, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 13536(%r14,%r12,4)
	vmovups	1456(%r15), %ymm4
	vmovups	1488(%r15), %ymm5
	vmovups	1520(%r15), %ymm6
	vsubps	%ymm0, %ymm6, %ymm6
	vmovups	304(%rsp), %ymm13
	vdivps	%ymm13, %ymm6, %ymm6
	vmovups	336(%rsp), %ymm1
	vsubps	%ymm1, %ymm5, %ymm5
	vdivps	%ymm3, %ymm5, %ymm5
	vmovaps	%ymm3, %ymm9
	vsubps	%ymm8, %ymm4, %ymm4
	vdivps	%ymm14, %ymm4, %ymm4
	vfmadd213ps	80(%rsp), %ymm11, %ymm4
	vmovups	496(%rsp), %ymm10
	vfmadd213ps	%ymm10, %ymm2, %ymm5
	vmovups	432(%rsp), %ymm14
	vmovups	1136(%rsp), %ymm0
	vfmadd213ps	%ymm0, %ymm14, %ymm6
	vxorps	%xmm3, %xmm3, %xmm3
	vcmpltps	%ymm4, %ymm3, %ymm7
	vandps	%ymm4, %ymm7, %ymm4
	vcmpltps	%ymm5, %ymm3, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm3, %ymm7
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	1552(%r15), %xmm7
	vmovaps	288(%rsp), %xmm3
	vsubps	%xmm3, %xmm7, %xmm7
	vdivps	%xmm15, %xmm7, %xmm7
	vmovups	400(%rsp), %ymm8
	vfmadd213ps	%ymm8, %ymm12, %ymm7
	vmovups	%ymm6, 13728(%r14,%r12,4)
	vmovups	%ymm5, 13696(%r14,%r12,4)
	vmovups	%ymm4, 13664(%r14,%r12,4)
	vxorps	%xmm4, %xmm4, %xmm4
	vcmpltps	%xmm7, %xmm4, %xmm4
	vandps	%xmm7, %xmm4, %xmm4
	vmovaps	%xmm4, 13760(%r14,%r12,4)
	vmovups	1664(%r15), %xmm4
	vmovups	1600(%r15), %ymm5
	vmovups	1632(%r15), %ymm6
	vsubps	%ymm1, %ymm5, %ymm5
	vmovups	560(%rsp), %ymm11
	vsubps	%ymm11, %ymm6, %ymm6
	vdivps	%ymm13, %ymm6, %ymm6
	vdivps	%ymm9, %ymm5, %ymm5
	vfmadd213ps	%ymm10, %ymm2, %ymm5
	vfmadd213ps	%ymm0, %ymm14, %ymm6
	vmovaps	%ymm0, %ymm13
	vxorps	%xmm0, %xmm0, %xmm0
	vcmpltps	%ymm5, %ymm0, %ymm7
	vandps	%ymm5, %ymm7, %ymm5
	vcmpltps	%ymm6, %ymm0, %ymm7
	vxorps	%xmm10, %xmm10, %xmm10
	vandps	%ymm6, %ymm7, %ymm6
	vmovups	1568(%r15), %ymm7
	vmovups	%ymm6, 13952(%r14,%r12,4)
	vmovups	32(%rsp), %ymm0
	vsubps	%ymm0, %ymm7, %ymm6
	vmovups	256(%rsp), %ymm1
	vdivps	%ymm1, %ymm6, %ymm6
	vmovups	80(%rsp), %ymm9
	vmovups	128(%rsp), %ymm2
	vfmadd213ps	%ymm9, %ymm2, %ymm6
	vmovups	%ymm5, 13920(%r14,%r12,4)
	vcmpltps	%ymm6, %ymm10, %ymm5
	vandps	%ymm6, %ymm5, %ymm5
	vsubps	%xmm3, %xmm4, %xmm4
	vmovaps	%xmm3, %xmm6
	vdivps	%xmm15, %xmm4, %xmm4
	vmovaps	%ymm8, %ymm7
	vfmadd213ps	%ymm8, %ymm12, %ymm4
	vmovups	%ymm5, 13888(%r14,%r12,4)
	vxorps	%xmm8, %xmm8, %xmm8
	vcmpltps	%xmm4, %xmm8, %xmm5
	vandps	%xmm4, %xmm5, %xmm4
	vmovaps	%xmm4, 13984(%r14,%r12,4)
	vmovups	1680(%r15), %ymm4
	vsubps	%ymm0, %ymm4, %ymm0
	vdivps	%ymm1, %ymm0, %ymm0
	vmovups	1744(%r15), %ymm1
	vsubps	%ymm11, %ymm1, %ymm1
	vdivps	304(%rsp), %ymm1, %ymm1
	vfmadd213ps	%ymm9, %ymm2, %ymm0
	vmovups	1776(%r15), %xmm2
	vfmadd213ps	%ymm13, %ymm14, %ymm1
	vxorps	%xmm4, %xmm4, %xmm4
	vcmpltps	%ymm0, %ymm4, %ymm3
	vandps	%ymm0, %ymm3, %ymm0
	vcmpltps	%ymm1, %ymm4, %ymm3
	vandps	%ymm1, %ymm3, %ymm1
	vmovups	1712(%r15), %ymm3
	vsubps	336(%rsp), %ymm3, %ymm3
	vdivps	528(%rsp), %ymm3, %ymm3
	vmovups	464(%rsp), %ymm5
	vfmadd213ps	496(%rsp), %ymm5, %ymm3
	vmovups	%ymm1, 14176(%r14,%r12,4)
	vcmpltps	%ymm3, %ymm4, %ymm1
	vandps	%ymm3, %ymm1, %ymm1
	vmovups	%ymm1, 14144(%r14,%r12,4)
	vsubps	%xmm6, %xmm2, %xmm1
	vdivps	%xmm15, %xmm1, %xmm1
	vfmadd213ps	%ymm7, %ymm12, %ymm1
	vmovups	%ymm0, 14112(%r14,%r12,4)
	vcmpltps	%xmm1, %xmm8, %xmm0
	vandps	%xmm1, %xmm0, %xmm0
	vmovaps	%xmm0, 14208(%r14,%r12,4)
	movl	$28, %r12d
	testb	$1, 8(%rsp)
	movl	$0, %eax
	movq	184(%rsp), %rdi
	jne	.LBB28_5
	.p2align	4
	incq	%rdi
	cmpq	$4, %rdi
	jne	.LBB28_4
	.p2align	4
	movl	$1, %edi
	movl	20(%rsp), %r14d
	movl	%r14d, %esi
	movq	%r15, %rdx
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rax
	vzeroupper
	callq	*(%rax)
	testl	%eax, %eax
	movl	$-1, %eax
	jne	.LBB28_21
	.p2align	4
	incl	%ebx
	cmpl	24(%rsp), %ebx
	jne	.LBB28_2
.LBB28_20:
	xorl	%eax, %eax
.LBB28_21:
	addq	$1208, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end28:
	.size	.L__tvm_parallel_lambda.136, .Lfunc_end28-.L__tvm_parallel_lambda.136
	.cfi_endproc

	.p2align	4
	.type	fused_conv2d2_subtract2_divide2_expand_dims1_multiply2_expand_dims1_add5_relu2_compute_,@function