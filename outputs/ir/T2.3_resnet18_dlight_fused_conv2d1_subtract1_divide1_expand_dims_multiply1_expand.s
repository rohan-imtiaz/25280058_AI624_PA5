fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_:
.Lfunc_begin26:
	.loc	1 0 0
	.cfi_startproc
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
.Ltmp6687:
	movq	80(%rsp), %rax
	movl	88(%rsp), %r10d
.Ltmp6688:
	movl	%r10d, 8(%rsp)
	movq	%r9, 16(%rsp)
	movq	%r8, 24(%rsp)
	movq	%rdi, 32(%rsp)
	movq	%rsi, 40(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%rax, 64(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda.135(%rip), %rdi
.Ltmp6689:
	leaq	8(%rsp), %rsi
.Ltmp6690:
	xorl	%edx, %edx
.Ltmp6691:
	callq	*(%rax)
.Ltmp6692:
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp6693:
.Lfunc_end26:
	.size	fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_, .Lfunc_end26-fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_
	.cfi_endproc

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
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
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
	movl	$64, %ebp
	cmovll	%edx, %ebp
	imull	%edi, %eax
	cmpl	%ebp, %eax
	jge	.LBB27_31
	movl	(%rcx), %r13d
	movq	8(%rcx), %rdx
	movq	%rdx, 72(%rsp)
	movq	16(%rcx), %rdx
	movq	%rdx, 64(%rsp)
	movq	24(%rcx), %rdx
	movq	32(%rcx), %rsi
	movq	40(%rcx), %rdi
	movq	%rdi, 40(%rsp)
	movq	48(%rcx), %rdi
	movq	%rdi, 32(%rsp)
	movq	56(%rcx), %rcx
	movq	%rcx, 80(%rsp)
	movabsq	$13469017440256, %rcx
	movslq	%eax, %r12
	addq	$-4, %rdx
	movq	%rdx, 56(%rsp)
	leaq	(%r12,%r12,8), %r15
	shlq	$8, %r15
	movq	%rsi, 48(%rsp)
	addq	%rsi, %r15
	movq	%r12, (%rsp)
	imulq	%rcx, %r12
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rbx
.LBB27_2:
	movl	$861184, %edx
	movl	$1, %edi
	movl	%r13d, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	callq	*(%rbx)
	movq	%rax, %r14
	movl	$-1, %eax
	testq	%r14, %r14
	je	.LBB27_32
	movq	%r14, 16(%rsp)
	movl	$12544, %edx
	movl	$1, %edi
	movl	%r13d, 12(%rsp)
	movl	%r13d, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	callq	*(%rbx)
	testq	%rax, %rax
	je	.LBB27_34
	movq	72(%rsp), %rcx
	movq	(%rsp), %rdx
	vmovss	(%rcx,%rdx,4), %xmm0
	movq	64(%rsp), %rcx
	vmovss	(%rcx,%rdx,4), %xmm1
	movq	56(%rsp), %rcx
	movq	16(%rsp), %rdx
	xorl	%esi, %esi
	jmp	.LBB27_6
.LBB27_5:
	incq	%rsi
	addq	$13456, %rdx
	addq	$12544, %rcx
	cmpq	$64, %rsi
	je	.LBB27_12
.LBB27_6:
	movq	%rcx, %rdi
	movq	%rdx, %r8
	xorl	%r9d, %r9d
	vxorps	%xmm3, %xmm3, %xmm3
	jmp	.LBB27_9
	.p2align	4
.LBB27_7:
	vmovups	%ymm3, 192(%r8)
	vmovups	%ymm3, 160(%r8)
	vmovups	%ymm3, 128(%r8)
	vmovups	%ymm3, 96(%r8)
	vmovups	%ymm3, 64(%r8)
	vmovups	%ymm3, 32(%r8)
	vmovups	%ymm3, (%r8)
	movq	$0, 224(%r8)
.LBB27_8:
	incq	%r9
	addq	$232, %r8
	addq	$224, %rdi
	cmpq	$58, %r9
	je	.LBB27_5
.LBB27_9:
	cmpl	$57, %r9d
	je	.LBB27_7
	testl	%r9d, %r9d
	je	.LBB27_7
	movl	$0, (%r8)
	vmovss	-220(%rdi), %xmm2
	vmovss	%xmm2, 4(%r8)
	vmovss	-216(%rdi), %xmm2
	vmovss	%xmm2, 8(%r8)
	vmovss	-212(%rdi), %xmm2
	vmovss	%xmm2, 12(%r8)
	vmovss	-208(%rdi), %xmm2
	vmovss	%xmm2, 16(%r8)
	vmovss	-204(%rdi), %xmm2
	vmovss	%xmm2, 20(%r8)
	vmovss	-200(%rdi), %xmm2
	vmovss	%xmm2, 24(%r8)
	vmovss	-196(%rdi), %xmm2
	vmovss	%xmm2, 28(%r8)
	vmovss	-192(%rdi), %xmm2
	vmovss	%xmm2, 32(%r8)
	vmovss	-188(%rdi), %xmm2
	vmovss	%xmm2, 36(%r8)
	vmovss	-184(%rdi), %xmm2
	vmovss	%xmm2, 40(%r8)
	vmovss	-180(%rdi), %xmm2
	vmovss	%xmm2, 44(%r8)
	vmovss	-176(%rdi), %xmm2
	vmovss	%xmm2, 48(%r8)
	vmovss	-172(%rdi), %xmm2
	vmovss	%xmm2, 52(%r8)
	vmovss	-168(%rdi), %xmm2
	vmovss	%xmm2, 56(%r8)
	vmovss	-164(%rdi), %xmm2
	vmovss	%xmm2, 60(%r8)
	vmovss	-160(%rdi), %xmm2
	vmovss	%xmm2, 64(%r8)
	vmovss	-156(%rdi), %xmm2
	vmovss	%xmm2, 68(%r8)
	vmovss	-152(%rdi), %xmm2
	vmovss	%xmm2, 72(%r8)
	vmovss	-148(%rdi), %xmm2
	vmovss	%xmm2, 76(%r8)
	vmovss	-144(%rdi), %xmm2
	vmovss	%xmm2, 80(%r8)
	vmovss	-140(%rdi), %xmm2
	vmovss	%xmm2, 84(%r8)
	vmovss	-136(%rdi), %xmm2
	vmovss	%xmm2, 88(%r8)
	vmovss	-132(%rdi), %xmm2
	vmovss	%xmm2, 92(%r8)
	vmovss	-128(%rdi), %xmm2
	vmovss	%xmm2, 96(%r8)
	vmovss	-124(%rdi), %xmm2
	vmovss	%xmm2, 100(%r8)
	vmovss	-120(%rdi), %xmm2
	vmovss	%xmm2, 104(%r8)
	vmovss	-116(%rdi), %xmm2
	vmovss	%xmm2, 108(%r8)
	vmovss	-112(%rdi), %xmm2
	vmovss	%xmm2, 112(%r8)
	vmovss	-108(%rdi), %xmm2
	vmovss	%xmm2, 116(%r8)
	vmovss	-104(%rdi), %xmm2
	vmovss	%xmm2, 120(%r8)
	vmovss	-100(%rdi), %xmm2
	vmovss	%xmm2, 124(%r8)
	vmovss	-96(%rdi), %xmm2
	vmovss	%xmm2, 128(%r8)
	vmovss	-92(%rdi), %xmm2
	vmovss	%xmm2, 132(%r8)
	vmovss	-88(%rdi), %xmm2
	vmovss	%xmm2, 136(%r8)
	vmovss	-84(%rdi), %xmm2
	vmovss	%xmm2, 140(%r8)
	vmovss	-80(%rdi), %xmm2
	vmovss	%xmm2, 144(%r8)
	vmovss	-76(%rdi), %xmm2
	vmovss	%xmm2, 148(%r8)
	vmovss	-72(%rdi), %xmm2
	vmovss	%xmm2, 152(%r8)
	vmovss	-68(%rdi), %xmm2
	vmovss	%xmm2, 156(%r8)
	vmovss	-64(%rdi), %xmm2
	vmovss	%xmm2, 160(%r8)
	vmovss	-60(%rdi), %xmm2
	vmovss	%xmm2, 164(%r8)
	vmovss	-56(%rdi), %xmm2
	vmovss	%xmm2, 168(%r8)
	vmovss	-52(%rdi), %xmm2
	vmovss	%xmm2, 172(%r8)
	vmovss	-48(%rdi), %xmm2
	vmovss	%xmm2, 176(%r8)
	vmovss	-44(%rdi), %xmm2
	vmovss	%xmm2, 180(%r8)
	vmovss	-40(%rdi), %xmm2
	vmovss	%xmm2, 184(%r8)
	vmovss	-36(%rdi), %xmm2
	vmovss	%xmm2, 188(%r8)
	vmovss	-32(%rdi), %xmm2
	vmovss	%xmm2, 192(%r8)
	vmovss	-28(%rdi), %xmm2
	vmovss	%xmm2, 196(%r8)
	vmovss	-24(%rdi), %xmm2
	vmovss	%xmm2, 200(%r8)
	vmovss	-20(%rdi), %xmm2
	vmovss	%xmm2, 204(%r8)
	vmovss	-16(%rdi), %xmm2
	vmovss	%xmm2, 208(%r8)
	vmovss	-12(%rdi), %xmm2
	vmovss	%xmm2, 212(%r8)
	vmovss	-8(%rdi), %xmm2
	vmovss	%xmm2, 216(%r8)
	vmovss	-4(%rdi), %xmm2
	vmovss	%xmm2, 220(%r8)
	vmovss	(%rdi), %xmm2
	vmovss	%xmm2, 224(%r8)
	movl	$0, 228(%r8)
	jmp	.LBB27_8
.LBB27_12:
	movq	(%rsp), %rcx
	leaq	(%rcx,%rcx,8), %rcx
	shlq	$8, %rcx
	movq	48(%rsp), %rdx
	vmovss	(%rdx,%rcx), %xmm2
	vmovss	4(%rdx,%rcx), %xmm3
	vmovss	32(%rdx,%rcx), %xmm4
	vmovss	28(%rdx,%rcx), %xmm5
	vmovss	24(%rdx,%rcx), %xmm6
	vmovss	20(%rdx,%rcx), %xmm7
	vmovss	16(%rdx,%rcx), %xmm8
	vmovss	12(%rdx,%rcx), %xmm9
	vmovss	8(%rdx,%rcx), %xmm10
	movq	16(%rsp), %rbx
	addq	$13928, %rbx
	movq	$0, 24(%rsp)
.LBB27_13:
	movq	24(%rsp), %rcx
	imulq	$224, %rcx, %rsi
	addq	%rax, %rsi
	imulq	$58, %rcx, %rdi
	incq	%rcx
	movq	%rcx, 24(%rsp)
	leaq	58(%rdi), %r8
	leaq	116(%rdi), %r9
	movq	%rbx, %rcx
	xorl	%r11d, %r11d
	movq	16(%rsp), %r14
	vxorps	%xmm14, %xmm14, %xmm14
	.p2align	4
.LBB27_14:
	leaq	(%r11,%r9), %rdx
	leaq	(%r11,%r8), %r10
	leaq	(%r11,%rdi), %r13
	vmovss	(%r14,%r13,4), %xmm11
	vfmadd132ss	%xmm2, %xmm14, %xmm11
	vfmadd231ss	4(%r14,%r13,4), %xmm3, %xmm11
	vfmadd231ss	8(%r14,%r13,4), %xmm10, %xmm11
	vfmadd231ss	(%r14,%r10,4), %xmm9, %xmm11
	vfmadd231ss	4(%r14,%r10,4), %xmm8, %xmm11
	vfmadd231ss	8(%r14,%r10,4), %xmm7, %xmm11
	vfmadd231ss	(%r14,%rdx,4), %xmm6, %xmm11
	vfmadd231ss	4(%r14,%rdx,4), %xmm5, %xmm11
	vfmadd231ss	8(%r14,%rdx,4), %xmm4, %xmm11
	movl	$68, %edx
	movq	%rcx, %r10
	.p2align	4
.LBB27_15:
	vmovss	-472(%r10), %xmm12
	vmovss	-468(%r10), %xmm13
	vfmadd132ss	-32(%r15,%rdx), %xmm11, %xmm12
	vfmadd231ss	-28(%r15,%rdx), %xmm13, %xmm12
	vmovss	-464(%r10), %xmm11
	vfmadd132ss	-24(%r15,%rdx), %xmm12, %xmm11
	vmovss	-240(%r10), %xmm12
	vfmadd132ss	-20(%r15,%rdx), %xmm11, %xmm12
	vmovss	-236(%r10), %xmm11
	vfmadd132ss	-16(%r15,%rdx), %xmm12, %xmm11
	vmovss	-232(%r10), %xmm12
	vfmadd132ss	-12(%r15,%rdx), %xmm11, %xmm12
	vmovss	-8(%r10), %xmm11
	vfmadd132ss	-8(%r15,%rdx), %xmm12, %xmm11
	vmovss	-4(%r10), %xmm12
	vfmadd132ss	-4(%r15,%rdx), %xmm11, %xmm12
	vmovss	(%r10), %xmm11
	vfmadd132ss	(%r15,%rdx), %xmm12, %xmm11
	addq	$36, %rdx
	addq	$13456, %r10
	cmpq	$2336, %rdx
	jne	.LBB27_15
	vmovss	%xmm11, (%rsi,%r11,4)
	incq	%r11
	addq	$4, %rcx
	cmpq	$56, %r11
	jne	.LBB27_14
	addq	$232, %rbx
	cmpq	$56, 24(%rsp)
	jne	.LBB27_13
	movq	40(%rsp), %rcx
	movq	(%rsp), %rdx
	vbroadcastss	(%rcx,%rdx,4), %ymm2
	movl	$192, %ecx
.LBB27_19:
	vmovups	-192(%rax,%rcx), %ymm3
	vmovups	-160(%rax,%rcx), %ymm4
	vmovups	-128(%rax,%rcx), %ymm5
	vmovups	-96(%rax,%rcx), %ymm6
	vsubps	%ymm2, %ymm3, %ymm3
	vmovups	%ymm3, -192(%rax,%rcx)
	vsubps	%ymm2, %ymm4, %ymm3
	vmovups	%ymm3, -160(%rax,%rcx)
	vsubps	%ymm2, %ymm5, %ymm3
	vmovups	%ymm3, -128(%rax,%rcx)
	vsubps	%ymm2, %ymm6, %ymm3
	vmovups	%ymm3, -96(%rax,%rcx)
	vmovups	-64(%rax,%rcx), %ymm3
	vsubps	%ymm2, %ymm3, %ymm3
	vmovups	%ymm3, -64(%rax,%rcx)
	vmovups	-32(%rax,%rcx), %ymm3
	vsubps	%ymm2, %ymm3, %ymm3
	vmovups	%ymm3, -32(%rax,%rcx)
	vmovups	(%rax,%rcx), %ymm3
	vsubps	%ymm2, %ymm3, %ymm3
	vmovups	%ymm3, (%rax,%rcx)
	addq	$224, %rcx
	cmpq	$12736, %rcx
	jne	.LBB27_19
	movq	32(%rsp), %rcx
	movq	(%rsp), %rdx
	vbroadcastss	(%rcx,%rdx,4), %xmm2
	xorl	%ecx, %ecx
.LBB27_21:
	imulq	$224, %rcx, %rdx
	vmovss	(%rax,%rdx), %xmm3
	vmovss	8(%rax,%rdx), %xmm4
	vmovss	12(%rax,%rdx), %xmm5
	vinsertps	$16, 224(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$16, 232(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 448(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 456(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 672(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$16, 236(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 680(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 460(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 684(%rax,%rdx), %xmm5, %xmm5
	vmovss	4(%rax,%rdx), %xmm6
	vinsertps	$16, 228(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm3, %xmm3
	vdivps	%xmm2, %xmm4, %xmm4
	vinsertps	$32, 452(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm5, %xmm5
	vinsertps	$48, 676(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovlhps	%xmm4, %xmm5, %xmm7
	vunpcklps	%xmm6, %xmm3, %xmm8
	vshufps	$36, %xmm7, %xmm8, %xmm7
	vmovups	%xmm7, (%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm6, %xmm7
	vshufps	$212, %xmm4, %xmm7, %xmm7
	vinsertps	$112, %xmm5, %xmm7, %xmm7
	vunpckhps	%xmm6, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm4, %xmm8
	vmovups	%xmm7, 224(%rax,%rdx)
	vinsertps	$176, %xmm5, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm6, %xmm3
	vmovups	%xmm7, 448(%rax,%rdx)
	vshufps	$242, %xmm4, %xmm3, %xmm3
	vblendps	$8, %xmm5, %xmm3, %xmm3
	vmovups	%xmm3, 672(%rax,%rdx)
	vmovss	16(%rax,%rdx), %xmm3
	vinsertps	$16, 240(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 464(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 688(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 16(%rax,%rdx)
	vmovss	20(%rax,%rdx), %xmm4
	vinsertps	$16, 244(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 468(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 692(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 20(%rax,%rdx)
	vmovss	24(%rax,%rdx), %xmm5
	vinsertps	$16, 248(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 472(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 696(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 24(%rax,%rdx)
	vmovss	28(%rax,%rdx), %xmm6
	vinsertps	$16, 252(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 476(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 700(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 28(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 240(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 464(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 688(%rax,%rdx)
	vmovss	32(%rax,%rdx), %xmm3
	vinsertps	$16, 256(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 480(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 704(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 32(%rax,%rdx)
	vmovss	36(%rax,%rdx), %xmm4
	vinsertps	$16, 260(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 484(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 708(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 36(%rax,%rdx)
	vmovss	40(%rax,%rdx), %xmm5
	vinsertps	$16, 264(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 488(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 712(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 40(%rax,%rdx)
	vmovss	44(%rax,%rdx), %xmm6
	vinsertps	$16, 268(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 492(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 716(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 44(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 256(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 480(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 704(%rax,%rdx)
	vmovss	48(%rax,%rdx), %xmm3
	vinsertps	$16, 272(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 496(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 720(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 48(%rax,%rdx)
	vmovss	52(%rax,%rdx), %xmm4
	vinsertps	$16, 276(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 500(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 724(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 52(%rax,%rdx)
	vmovss	56(%rax,%rdx), %xmm5
	vinsertps	$16, 280(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 504(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 728(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 56(%rax,%rdx)
	vmovss	60(%rax,%rdx), %xmm6
	vinsertps	$16, 284(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 508(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 732(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 60(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 272(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 496(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 720(%rax,%rdx)
	vmovss	64(%rax,%rdx), %xmm3
	vinsertps	$16, 288(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 512(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 736(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 64(%rax,%rdx)
	vmovss	68(%rax,%rdx), %xmm4
	vinsertps	$16, 292(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 516(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 740(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 68(%rax,%rdx)
	vmovss	72(%rax,%rdx), %xmm5
	vinsertps	$16, 296(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 520(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 744(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 72(%rax,%rdx)
	vmovss	76(%rax,%rdx), %xmm6
	vinsertps	$16, 300(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 524(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 748(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 76(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 288(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 512(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 736(%rax,%rdx)
	vmovss	80(%rax,%rdx), %xmm3
	vinsertps	$16, 304(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 528(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 752(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 80(%rax,%rdx)
	vmovss	84(%rax,%rdx), %xmm4
	vinsertps	$16, 308(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 532(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 756(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 84(%rax,%rdx)
	vmovss	88(%rax,%rdx), %xmm5
	vinsertps	$16, 312(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 536(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 760(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 88(%rax,%rdx)
	vmovss	92(%rax,%rdx), %xmm6
	vinsertps	$16, 316(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 540(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 764(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 92(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 304(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 528(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 752(%rax,%rdx)
	vmovss	96(%rax,%rdx), %xmm3
	vinsertps	$16, 320(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 544(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 768(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 96(%rax,%rdx)
	vmovss	100(%rax,%rdx), %xmm4
	vinsertps	$16, 324(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 548(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 772(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 100(%rax,%rdx)
	vmovss	104(%rax,%rdx), %xmm5
	vinsertps	$16, 328(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 552(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 776(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 104(%rax,%rdx)
	vmovss	108(%rax,%rdx), %xmm6
	vinsertps	$16, 332(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 556(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 780(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 108(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 320(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 544(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 768(%rax,%rdx)
	vmovss	112(%rax,%rdx), %xmm3
	vinsertps	$16, 336(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 560(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 784(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 112(%rax,%rdx)
	vmovss	116(%rax,%rdx), %xmm4
	vinsertps	$16, 340(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 564(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 788(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 116(%rax,%rdx)
	vmovss	120(%rax,%rdx), %xmm5
	vinsertps	$16, 344(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 568(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 792(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 120(%rax,%rdx)
	vmovss	124(%rax,%rdx), %xmm6
	vinsertps	$16, 348(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 572(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 796(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 124(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 336(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 560(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 784(%rax,%rdx)
	vmovss	128(%rax,%rdx), %xmm3
	vinsertps	$16, 352(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 576(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 800(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 128(%rax,%rdx)
	vmovss	132(%rax,%rdx), %xmm4
	vinsertps	$16, 356(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 580(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 804(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 132(%rax,%rdx)
	vmovss	136(%rax,%rdx), %xmm5
	vinsertps	$16, 360(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 584(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 808(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 136(%rax,%rdx)
	vmovss	140(%rax,%rdx), %xmm6
	vinsertps	$16, 364(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 588(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 812(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 140(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 352(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 576(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 800(%rax,%rdx)
	vmovss	144(%rax,%rdx), %xmm3
	vinsertps	$16, 368(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 592(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 816(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 144(%rax,%rdx)
	vmovss	148(%rax,%rdx), %xmm4
	vinsertps	$16, 372(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 596(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 820(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 148(%rax,%rdx)
	vmovss	152(%rax,%rdx), %xmm5
	vinsertps	$16, 376(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 600(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 824(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 152(%rax,%rdx)
	vmovss	156(%rax,%rdx), %xmm6
	vinsertps	$16, 380(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 604(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 828(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 156(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 368(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 592(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 816(%rax,%rdx)
	vmovss	160(%rax,%rdx), %xmm3
	vinsertps	$16, 384(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 608(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 832(%rax,%rdx), %xmm3, %xmm3
	vdivps	%xmm2, %xmm3, %xmm3
	vmovss	%xmm3, 160(%rax,%rdx)
	vmovss	164(%rax,%rdx), %xmm4
	vinsertps	$16, 388(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$32, 612(%rax,%rdx), %xmm4, %xmm4
	vinsertps	$48, 836(%rax,%rdx), %xmm4, %xmm4
	vdivps	%xmm2, %xmm4, %xmm4
	vmovss	%xmm4, 164(%rax,%rdx)
	vmovss	168(%rax,%rdx), %xmm5
	vinsertps	$16, 392(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 616(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 840(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm2, %xmm5, %xmm5
	vmovss	%xmm5, 168(%rax,%rdx)
	vmovss	172(%rax,%rdx), %xmm6
	vinsertps	$16, 396(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$32, 620(%rax,%rdx), %xmm6, %xmm6
	vinsertps	$48, 844(%rax,%rdx), %xmm6, %xmm6
	vdivps	%xmm2, %xmm6, %xmm6
	vmovss	%xmm6, 172(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 384(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 608(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 832(%rax,%rdx)
	vmovss	176(%rax,%rdx), %xmm3
	vinsertps	$16, 400(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 624(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 848(%rax,%rdx), %xmm3, %xmm3
	movq	32(%rsp), %rsi
	movq	(%rsp), %rdi
	vbroadcastss	(%rsi,%rdi,4), %xmm4
	vdivps	%xmm4, %xmm3, %xmm3
	vmovss	%xmm3, 176(%rax,%rdx)
	vmovss	180(%rax,%rdx), %xmm5
	vinsertps	$16, 404(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 628(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 852(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm4, %xmm5, %xmm4
	vmovss	%xmm4, 180(%rax,%rdx)
	vmovss	184(%rax,%rdx), %xmm5
	vinsertps	$16, 408(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 632(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 856(%rax,%rdx), %xmm5, %xmm5
	vbroadcastss	(%rsi,%rdi,4), %xmm6
	vdivps	%xmm6, %xmm5, %xmm5
	vmovss	%xmm5, 184(%rax,%rdx)
	vmovss	188(%rax,%rdx), %xmm7
	vinsertps	$16, 412(%rax,%rdx), %xmm7, %xmm7
	vinsertps	$32, 636(%rax,%rdx), %xmm7, %xmm7
	vinsertps	$48, 860(%rax,%rdx), %xmm7, %xmm7
	vdivps	%xmm6, %xmm7, %xmm6
	vmovss	%xmm6, 188(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 400(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 624(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 848(%rax,%rdx)
	vmovss	192(%rax,%rdx), %xmm3
	vinsertps	$16, 416(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 640(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 864(%rax,%rdx), %xmm3, %xmm3
	vbroadcastss	(%rsi,%rdi,4), %xmm4
	vdivps	%xmm4, %xmm3, %xmm3
	vmovss	%xmm3, 192(%rax,%rdx)
	vmovss	196(%rax,%rdx), %xmm5
	vinsertps	$16, 420(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 644(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 868(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm4, %xmm5, %xmm4
	vmovss	%xmm4, 196(%rax,%rdx)
	vmovss	200(%rax,%rdx), %xmm5
	vinsertps	$16, 424(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 648(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 872(%rax,%rdx), %xmm5, %xmm5
	vbroadcastss	(%rsi,%rdi,4), %xmm6
	vdivps	%xmm6, %xmm5, %xmm5
	vmovss	%xmm5, 200(%rax,%rdx)
	vmovss	204(%rax,%rdx), %xmm7
	vinsertps	$16, 428(%rax,%rdx), %xmm7, %xmm7
	vinsertps	$32, 652(%rax,%rdx), %xmm7, %xmm7
	vinsertps	$48, 876(%rax,%rdx), %xmm7, %xmm7
	vdivps	%xmm6, %xmm7, %xmm6
	vmovss	%xmm6, 204(%rax,%rdx)
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vmovups	%xmm7, 416(%rax,%rdx)
	vinsertps	$176, %xmm6, %xmm8, %xmm7
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 640(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm3, 864(%rax,%rdx)
	vmovss	208(%rax,%rdx), %xmm3
	vinsertps	$16, 432(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$32, 656(%rax,%rdx), %xmm3, %xmm3
	vinsertps	$48, 880(%rax,%rdx), %xmm3, %xmm3
	vbroadcastss	(%rsi,%rdi,4), %xmm4
	vdivps	%xmm4, %xmm3, %xmm3
	vmovss	%xmm3, 208(%rax,%rdx)
	vmovss	212(%rax,%rdx), %xmm5
	vinsertps	$16, 436(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 660(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 884(%rax,%rdx), %xmm5, %xmm5
	vdivps	%xmm4, %xmm5, %xmm4
	vmovss	%xmm4, 212(%rax,%rdx)
	vmovss	216(%rax,%rdx), %xmm5
	vinsertps	$16, 440(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$32, 664(%rax,%rdx), %xmm5, %xmm5
	vinsertps	$48, 888(%rax,%rdx), %xmm5, %xmm5
	vbroadcastss	(%rsi,%rdi,4), %xmm6
	vdivps	%xmm6, %xmm5, %xmm5
	vmovss	%xmm5, 216(%rax,%rdx)
	vmovss	220(%rax,%rdx), %xmm7
	vinsertps	$16, 444(%rax,%rdx), %xmm7, %xmm7
	vinsertps	$32, 668(%rax,%rdx), %xmm7, %xmm7
	vinsertps	$48, 892(%rax,%rdx), %xmm7, %xmm7
	vdivps	%xmm6, %xmm7, %xmm6
	vinsertps	$76, %xmm3, %xmm4, %xmm7
	vmovss	%xmm6, 220(%rax,%rdx)
	vshufps	$212, %xmm5, %xmm7, %xmm7
	vunpckhps	%xmm4, %xmm3, %xmm8
	vblendps	$3, %xmm8, %xmm5, %xmm8
	vinsertps	$112, %xmm6, %xmm7, %xmm7
	vinsertps	$176, %xmm6, %xmm8, %xmm8
	vshufps	$51, %xmm3, %xmm4, %xmm3
	vmovups	%xmm7, 432(%rax,%rdx)
	vshufps	$242, %xmm5, %xmm3, %xmm3
	vblendps	$8, %xmm6, %xmm3, %xmm3
	vmovups	%xmm8, 656(%rax,%rdx)
	vmovups	%xmm3, 880(%rax,%rdx)
	addq	$4, %rcx
	cmpq	$56, %rcx
	jne	.LBB27_21
	vbroadcastss	%xmm1, %ymm1
	movl	$192, %ecx
.LBB27_23:
	vmulps	-192(%rax,%rcx), %ymm1, %ymm2
	vmovups	%ymm2, -192(%rax,%rcx)
	vmulps	-160(%rax,%rcx), %ymm1, %ymm2
	vmovups	%ymm2, -160(%rax,%rcx)
	vmulps	-128(%rax,%rcx), %ymm1, %ymm2
	vmovups	%ymm2, -128(%rax,%rcx)
	vmulps	-96(%rax,%rcx), %ymm1, %ymm2
	vmovups	%ymm2, -96(%rax,%rcx)
	vmulps	-64(%rax,%rcx), %ymm1, %ymm2
	vmovups	%ymm2, -64(%rax,%rcx)
	vmulps	-32(%rax,%rcx), %ymm1, %ymm2
	vmovups	%ymm2, -32(%rax,%rcx)
	vmulps	(%rax,%rcx), %ymm1, %ymm2
	vmovups	%ymm2, (%rax,%rcx)
	addq	$224, %rcx
	cmpq	$12736, %rcx
	jne	.LBB27_23
	vbroadcastss	%xmm0, %ymm0
	movl	$192, %ecx
.LBB27_25:
	vaddps	-192(%rax,%rcx), %ymm0, %ymm1
	vmovups	%ymm1, -192(%rax,%rcx)
	vaddps	-160(%rax,%rcx), %ymm0, %ymm1
	vmovups	%ymm1, -160(%rax,%rcx)
	vaddps	-128(%rax,%rcx), %ymm0, %ymm1
	vmovups	%ymm1, -128(%rax,%rcx)
	vaddps	-96(%rax,%rcx), %ymm0, %ymm1
	vmovups	%ymm1, -96(%rax,%rcx)
	vaddps	-64(%rax,%rcx), %ymm0, %ymm1
	vmovups	%ymm1, -64(%rax,%rcx)
	vaddps	-32(%rax,%rcx), %ymm0, %ymm1
	vmovups	%ymm1, -32(%rax,%rcx)
	vaddps	(%rax,%rcx), %ymm0, %ymm1
	vmovups	%ymm1, (%rax,%rcx)
	addq	$224, %rcx
	cmpq	$12736, %rcx
	jne	.LBB27_25
	movl	$192, %ecx
	movq	%r12, %rdx
.LBB27_27:
	movq	%rdx, %rsi
	sarq	$30, %rsi
	vmovups	-192(%rax,%rcx), %ymm0
	vxorps	%xmm1, %xmm1, %xmm1
	vmaxps	%ymm1, %ymm0, %ymm0
	movq	80(%rsp), %rdi
	vmovups	%ymm0, (%rdi,%rsi)
	vmovups	-160(%rax,%rcx), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 32(%rdi,%rsi)
	movabsq	$68719476736, %rsi
	addq	%rdx, %rsi
	sarq	$30, %rsi
	vmovups	-128(%rax,%rcx), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, (%rdi,%rsi)
	vmovups	-96(%rax,%rcx), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 32(%rdi,%rsi)
	movabsq	$137438953472, %rsi
	addq	%rdx, %rsi
	sarq	$30, %rsi
	vmovups	-64(%rax,%rcx), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, (%rdi,%rsi)
	vmovups	-32(%rax,%rcx), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 32(%rdi,%rsi)
	movabsq	$206158430208, %rsi
	addq	%rdx, %rsi
	sarq	$30, %rsi
	vmovups	(%rax,%rcx), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, (%rdi,%rsi)
	addq	$224, %rcx
	movabsq	$240518168576, %rsi
	addq	%rsi, %rdx
	cmpq	$12736, %rcx
	jne	.LBB27_27
	movl	$1, %edi
	movl	12(%rsp), %esi
	movq	%rax, %rdx
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rax
	vzeroupper
	callq	*(%rax)
	testl	%eax, %eax
	jne	.LBB27_34
	movl	$1, %edi
	movl	12(%rsp), %r13d
	movl	%r13d, %esi
	movq	16(%rsp), %rdx
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rax
	callq	*(%rax)
	testl	%eax, %eax
	movl	$-1, %eax
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rbx
	jne	.LBB27_32
	movq	(%rsp), %rdx
	incq	%rdx
	addq	$2304, %r15
	movabsq	$13469017440256, %rax
	addq	%rax, %r12
	xorl	%eax, %eax
	movq	%rdx, (%rsp)
	cmpl	%edx, %ebp
	jne	.LBB27_2
	jmp	.LBB27_32
.LBB27_31:
	xorl	%eax, %eax
.LBB27_32:
	addq	$88, %rsp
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
.LBB27_34:
	.cfi_def_cfa_offset 144
	movl	$-1, %eax
	jmp	.LBB27_32
.Lfunc_end27:
	.size	.L__tvm_parallel_lambda.135, .Lfunc_end27-.L__tvm_parallel_lambda.135
	.cfi_endproc

	.p2align	4
	.type	fused_conv2d2_subtract2_divide2_expand_dims1_multiply2_expand_dims1_add5_relu2_compute_,@function