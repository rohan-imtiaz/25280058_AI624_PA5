fused_matmul4_add5_compute_:
.Lfunc_begin40:
	.loc	1 0 0
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
.Ltmp6549:
	movl	%r8d, (%rsp)
	movq	%rdi, 8(%rsp)
	movq	%rsi, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%rdx, 32(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda.138(%rip), %rdi
.Ltmp6550:
	movq	%rsp, %rsi
.Ltmp6551:
	xorl	%edx, %edx
.Ltmp6552:
	callq	*(%rax)
.Ltmp6553:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp6554:
.Lfunc_end40:
	.size	fused_matmul4_add5_compute_, .Lfunc_end40-fused_matmul4_add5_compute_
	.cfi_endproc

	.p2align	4
	.type	.L__tvm_parallel_lambda.138,@function
.L__tvm_parallel_lambda.138:
.Lfunc_begin41:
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
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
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
	movl	%eax, %ebp
	leal	1(%rdi), %eax
	imull	%ebp, %eax
	cmpl	$64, %eax
	movl	$64, %edx
	cmovll	%eax, %edx
	imull	%edi, %ebp
	movl	%edx, 24(%rsp)
	cmpl	%edx, %ebp
	jge	.LBB41_26
	movl	(%rcx), %ebx
	movq	8(%rcx), %rax
	movq	16(%rcx), %r13
	movq	24(%rcx), %rdx
	movq	%rdx, 48(%rsp)
	movq	32(%rcx), %r14
	addq	$21504, %rax
	movq	%rax, 64(%rsp)
.LBB41_2:
	movl	$12288, %edx
	movl	$1, %edi
	movl	%ebx, 20(%rsp)
	movl	%ebx, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	callq	*(%rax)
	movq	%rax, %r15
	movl	$-1, %eax
	testq	%r15, %r15
	je	.LBB41_27
	.p2align	4
	movl	%ebp, %eax
	andl	$1, %eax
	shll	$16, %eax
	leal	(%rax,%rax,2), %ecx
	movq	%rcx, 40(%rsp)
	leaq	(%rax,%rax,2), %rbx
	movq	64(%rsp), %rax
	leaq	(%rax,%rbx), %rcx
	movq	%rcx, 32(%rsp)
	addq	%rax, %rbx
	movl	%ebp, 28(%rsp)
	movl	%ebp, %eax
	shll	$4, %eax
	andl	$-32, %eax
	leal	(%rax,%rax,2), %ebp
	movslq	%ebp, %r12
	movl	$1536, %edx
	movq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	1536(%r15), %rdi
	movl	$1536, %edx
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	3072(%r15), %rdi
	movl	$1536, %edx
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	4608(%r15), %rdi
	movl	$1536, %edx
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	6144(%r15), %rdi
	movl	$1536, %edx
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	7680(%r15), %rdi
	movl	$1536, %edx
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	9216(%r15), %rdi
	movl	$1536, %edx
	xorl	%esi, %esi
	callq	memset@PLT
	movq	%r15, %rdi
	addq	$10752, %rdi
	movl	$1536, %edx
	movq	%rdi, 56(%rsp)
	xorl	%esi, %esi
	callq	memset@PLT
	movq	%rbp, %rax
	movq	%rbp, 8(%rsp)
	xorl	%ecx, %ecx
.LBB41_4:
	movq	%rbx, %rdx
	xorl	%esi, %esi
	.p2align	4
.LBB41_5:
	movq	%rsi, %rdi
	shlq	$7, %rdi
	leaq	(%rdi,%rdi,2), %rdi
	movl	%eax, %r8d
	xorl	%r9d, %r9d
	.p2align	4
.LBB41_6:
	leaq	(%rdi,%r9,8), %r10
	vmovups	(%r15,%r10,4), %ymm7
	vmovups	192(%r15,%r10,4), %ymm6
	vmovups	384(%r15,%r10,4), %ymm5
	vmovups	576(%r15,%r10,4), %ymm4
	vmovups	768(%r15,%r10,4), %ymm3
	vmovups	960(%r15,%r10,4), %ymm2
	vmovups	1152(%r15,%r10,4), %ymm1
	vmovups	1344(%r15,%r10,4), %ymm0
	movl	%r8d, %r11d
	xorl	%ebp, %ebp
	.p2align	4
.LBB41_7:
	movslq	%r11d, %r11
	vmovaps	(%r13,%r11,4), %ymm8
	vbroadcastss	-21504(%rdx,%rbp,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm7
	vbroadcastss	-18432(%rdx,%rbp,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm6
	vbroadcastss	-15360(%rdx,%rbp,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm5
	vbroadcastss	-12288(%rdx,%rbp,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm4
	vbroadcastss	-9216(%rdx,%rbp,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm3
	vbroadcastss	-6144(%rdx,%rbp,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm2
	vbroadcastss	-3072(%rdx,%rbp,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm1
	vbroadcastss	(%rdx,%rbp,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm0
	incq	%rbp
	addl	$3072, %r11d
	cmpq	$16, %rbp
	jne	.LBB41_7
	vmovups	%ymm7, (%r15,%r10,4)
	vmovups	%ymm6, 192(%r15,%r10,4)
	vmovups	%ymm5, 384(%r15,%r10,4)
	vmovups	%ymm4, 576(%r15,%r10,4)
	vmovups	%ymm3, 768(%r15,%r10,4)
	vmovups	%ymm2, 960(%r15,%r10,4)
	vmovups	%ymm1, 1152(%r15,%r10,4)
	vmovups	%ymm0, 1344(%r15,%r10,4)
	incq	%r9
	addl	$8, %r8d
	cmpq	$6, %r9
	jne	.LBB41_6
	incq	%rsi
	addq	$24576, %rdx
	cmpq	$8, %rsi
	jne	.LBB41_5
	.p2align	4
	incq	%rcx
	addl	$49152, %eax
	addq	$64, %rbx
	cmpq	$48, %rcx
	jne	.LBB41_4
	.p2align	4
	vmovss	188(%r14,%r12,4), %xmm0
	vmovss	184(%r14,%r12,4), %xmm1
	vmovss	180(%r14,%r12,4), %xmm2
	vmovss	176(%r14,%r12,4), %xmm3
	vinsertps	$16, %xmm2, %xmm3, %xmm2
	vinsertps	$32, %xmm1, %xmm2, %xmm1
	vinsertps	$48, %xmm0, %xmm1, %xmm0
	vmovss	172(%r14,%r12,4), %xmm1
	vmovss	168(%r14,%r12,4), %xmm2
	vmovss	164(%r14,%r12,4), %xmm3
	vmovss	160(%r14,%r12,4), %xmm4
	vinsertps	$16, %xmm3, %xmm4, %xmm3
	vinsertps	$32, %xmm2, %xmm3, %xmm2
	vinsertps	$48, %xmm1, %xmm2, %xmm1
	vmovss	156(%r14,%r12,4), %xmm2
	vmovss	152(%r14,%r12,4), %xmm3
	vmovss	148(%r14,%r12,4), %xmm4
	vmovss	144(%r14,%r12,4), %xmm5
	vinsertps	$16, %xmm4, %xmm5, %xmm4
	vinsertps	$32, %xmm3, %xmm4, %xmm3
	vinsertps	$48, %xmm2, %xmm3, %xmm2
	vmovss	140(%r14,%r12,4), %xmm3
	vmovss	136(%r14,%r12,4), %xmm4
	vmovss	132(%r14,%r12,4), %xmm5
	vmovss	128(%r14,%r12,4), %xmm6
	vinsertps	$16, %xmm5, %xmm6, %xmm5
	vinsertps	$32, %xmm4, %xmm5, %xmm4
	vinsertps	$48, %xmm3, %xmm4, %xmm3
	vmovss	124(%r14,%r12,4), %xmm4
	vmovss	120(%r14,%r12,4), %xmm5
	vmovss	116(%r14,%r12,4), %xmm6
	vmovss	112(%r14,%r12,4), %xmm7
	vinsertps	$16, %xmm6, %xmm7, %xmm6
	vinsertps	$32, %xmm5, %xmm6, %xmm5
	vinsertps	$48, %xmm4, %xmm5, %xmm4
	vmovss	108(%r14,%r12,4), %xmm5
	vmovss	104(%r14,%r12,4), %xmm6
	vmovss	100(%r14,%r12,4), %xmm7
	vmovss	96(%r14,%r12,4), %xmm8
	vinsertps	$16, %xmm7, %xmm8, %xmm7
	vinsertps	$32, %xmm6, %xmm7, %xmm6
	vinsertps	$48, %xmm5, %xmm6, %xmm6
	vmovss	92(%r14,%r12,4), %xmm5
	vmovss	88(%r14,%r12,4), %xmm7
	vmovss	84(%r14,%r12,4), %xmm8
	vmovss	80(%r14,%r12,4), %xmm9
	vinsertps	$16, %xmm8, %xmm9, %xmm8
	vinsertps	$32, %xmm7, %xmm8, %xmm7
	vinsertps	$48, %xmm5, %xmm7, %xmm8
	vmovss	76(%r14,%r12,4), %xmm5
	vmovss	72(%r14,%r12,4), %xmm7
	vmovss	68(%r14,%r12,4), %xmm9
	vmovss	64(%r14,%r12,4), %xmm10
	vinsertps	$16, %xmm9, %xmm10, %xmm9
	vinsertps	$32, %xmm7, %xmm9, %xmm7
	vinsertps	$48, %xmm5, %xmm7, %xmm9
	vmovss	60(%r14,%r12,4), %xmm5
	vmovss	56(%r14,%r12,4), %xmm7
	vmovss	52(%r14,%r12,4), %xmm10
	vmovss	48(%r14,%r12,4), %xmm11
	vinsertps	$16, %xmm10, %xmm11, %xmm10
	vinsertps	$32, %xmm7, %xmm10, %xmm7
	vinsertps	$48, %xmm5, %xmm7, %xmm7
	vmovss	44(%r14,%r12,4), %xmm5
	vmovss	40(%r14,%r12,4), %xmm10
	vmovss	36(%r14,%r12,4), %xmm11
	vmovss	32(%r14,%r12,4), %xmm12
	vinsertps	$16, %xmm11, %xmm12, %xmm11
	vinsertps	$32, %xmm10, %xmm11, %xmm10
	vinsertps	$48, %xmm5, %xmm10, %xmm10
	vmovss	28(%r14,%r12,4), %xmm5
	vmovss	24(%r14,%r12,4), %xmm11
	vmovss	20(%r14,%r12,4), %xmm12
	vmovss	16(%r14,%r12,4), %xmm13
	vinsertps	$16, %xmm12, %xmm13, %xmm12
	vinsertps	$32, %xmm11, %xmm12, %xmm11
	vinsertps	$48, %xmm5, %xmm11, %xmm5
	vmovss	12(%r14,%r12,4), %xmm11
	vmovss	8(%r14,%r12,4), %xmm12
	vmovss	(%r14,%r12,4), %xmm13
	vmovss	4(%r14,%r12,4), %xmm14
	vinsertps	$16, %xmm14, %xmm13, %xmm13
	vinsertps	$32, %xmm12, %xmm13, %xmm12
	vinsertps	$48, %xmm11, %xmm12, %xmm11
	movq	40(%rsp), %rax
	movq	8(%rsp), %rcx
	addl	%ecx, %eax
	movl	$192, %ecx
	vinsertf128	$1, %xmm5, %ymm11, %ymm5
	vinsertf128	$1, %xmm7, %ymm10, %ymm7
	vinsertf128	$1, %xmm8, %ymm9, %ymm8
	vinsertf128	$1, %xmm4, %ymm6, %ymm4
	vinsertf128	$1, %xmm2, %ymm3, %ymm2
	vinsertf128	$1, %xmm0, %ymm1, %ymm0
	movl	28(%rsp), %ebp
.LBB41_12:
	vaddps	-192(%r15,%rcx), %ymm5, %ymm1
	vaddps	-160(%r15,%rcx), %ymm7, %ymm3
	vaddps	-128(%r15,%rcx), %ymm8, %ymm6
	vaddps	-96(%r15,%rcx), %ymm4, %ymm9
	vaddps	-64(%r15,%rcx), %ymm2, %ymm10
	vaddps	-32(%r15,%rcx), %ymm0, %ymm11
	cltq
	movq	48(%rsp), %rsi
	vmovaps	%ymm11, 160(%rsi,%rax,4)
	vmovaps	%ymm10, 128(%rsi,%rax,4)
	vmovaps	%ymm9, 96(%rsi,%rax,4)
	vmovaps	%ymm6, 64(%rsi,%rax,4)
	vmovaps	%ymm3, 32(%rsi,%rax,4)
	vmovaps	%ymm1, (%rsi,%rax,4)
	vaddps	(%r15,%rcx), %ymm5, %ymm1
	vaddps	32(%r15,%rcx), %ymm7, %ymm3
	vaddps	64(%r15,%rcx), %ymm8, %ymm6
	vaddps	96(%r15,%rcx), %ymm4, %ymm9
	vaddps	128(%r15,%rcx), %ymm2, %ymm10
	vaddps	160(%r15,%rcx), %ymm0, %ymm11
	leal	3072(%rax), %edx
	movslq	%edx, %rdx
	vmovaps	%ymm11, 160(%rsi,%rdx,4)
	vmovaps	%ymm10, 128(%rsi,%rdx,4)
	vmovaps	%ymm9, 96(%rsi,%rdx,4)
	vmovaps	%ymm6, 64(%rsi,%rdx,4)
	vmovaps	%ymm3, 32(%rsi,%rdx,4)
	vmovaps	%ymm1, (%rsi,%rdx,4)
	addq	$384, %rcx
	addl	$6144, %eax
	cmpq	$12480, %rcx
	jne	.LBB41_12
	.p2align	4
	movl	$1536, %edx
	movq	%r15, %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	movl	$1536, %edx
	leaq	1536(%r15), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1536, %edx
	leaq	3072(%r15), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1536, %edx
	leaq	4608(%r15), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1536, %edx
	leaq	6144(%r15), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1536, %edx
	leaq	7680(%r15), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1536, %edx
	leaq	9216(%r15), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1536, %edx
	movq	56(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movq	8(%rsp), %rax
	addl	$48, %eax
	xorl	%ecx, %ecx
.LBB41_14:
	movq	32(%rsp), %rdx
	xorl	%esi, %esi
	.p2align	4
.LBB41_15:
	movq	%rsi, %rdi
	shlq	$7, %rdi
	leaq	(%rdi,%rdi,2), %rdi
	movl	%eax, %r8d
	xorl	%r9d, %r9d
	.p2align	4
.LBB41_16:
	leaq	(%rdi,%r9,8), %r10
	vmovups	(%r15,%r10,4), %ymm7
	vmovups	192(%r15,%r10,4), %ymm6
	vmovups	384(%r15,%r10,4), %ymm5
	vmovups	576(%r15,%r10,4), %ymm4
	vmovups	768(%r15,%r10,4), %ymm3
	vmovups	960(%r15,%r10,4), %ymm2
	vmovups	1152(%r15,%r10,4), %ymm1
	vmovups	1344(%r15,%r10,4), %ymm0
	movl	%r8d, %r11d
	xorl	%ebx, %ebx
	.p2align	4
.LBB41_17:
	movslq	%r11d, %r11
	vmovaps	(%r13,%r11,4), %ymm8
	vbroadcastss	-21504(%rdx,%rbx,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm7
	vbroadcastss	-18432(%rdx,%rbx,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm6
	vbroadcastss	-15360(%rdx,%rbx,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm5
	vbroadcastss	-12288(%rdx,%rbx,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm4
	vbroadcastss	-9216(%rdx,%rbx,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm3
	vbroadcastss	-6144(%rdx,%rbx,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm2
	vbroadcastss	-3072(%rdx,%rbx,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm1
	vbroadcastss	(%rdx,%rbx,4), %ymm9
	vfmadd231ps	%ymm9, %ymm8, %ymm0
	incq	%rbx
	addl	$3072, %r11d
	cmpq	$16, %rbx
	jne	.LBB41_17
	vmovups	%ymm7, (%r15,%r10,4)
	vmovups	%ymm6, 192(%r15,%r10,4)
	vmovups	%ymm5, 384(%r15,%r10,4)
	vmovups	%ymm4, 576(%r15,%r10,4)
	vmovups	%ymm3, 768(%r15,%r10,4)
	vmovups	%ymm2, 960(%r15,%r10,4)
	vmovups	%ymm1, 1152(%r15,%r10,4)
	vmovups	%ymm0, 1344(%r15,%r10,4)
	incq	%r9
	addl	$8, %r8d
	cmpq	$6, %r9
	jne	.LBB41_16
	incq	%rsi
	addq	$24576, %rdx
	cmpq	$8, %rsi
	jne	.LBB41_15
	.p2align	4
	incq	%rcx
	addl	$49152, %eax
	addq	$64, 32(%rsp)
	cmpq	$48, %rcx
	jne	.LBB41_14
	.p2align	4
	vmovss	380(%r14,%r12,4), %xmm0
	vmovss	376(%r14,%r12,4), %xmm1
	vmovss	372(%r14,%r12,4), %xmm2
	vmovss	368(%r14,%r12,4), %xmm3
	vinsertps	$16, %xmm2, %xmm3, %xmm2
	vinsertps	$32, %xmm1, %xmm2, %xmm1
	vinsertps	$48, %xmm0, %xmm1, %xmm0
	vmovss	364(%r14,%r12,4), %xmm1
	vmovss	360(%r14,%r12,4), %xmm2
	vmovss	356(%r14,%r12,4), %xmm3
	vmovss	352(%r14,%r12,4), %xmm4
	vinsertps	$16, %xmm3, %xmm4, %xmm3
	vinsertps	$32, %xmm2, %xmm3, %xmm2
	vinsertps	$48, %xmm1, %xmm2, %xmm1
	vmovss	348(%r14,%r12,4), %xmm2
	vmovss	344(%r14,%r12,4), %xmm3
	vmovss	340(%r14,%r12,4), %xmm4
	vmovss	336(%r14,%r12,4), %xmm5
	vinsertps	$16, %xmm4, %xmm5, %xmm4
	vinsertps	$32, %xmm3, %xmm4, %xmm3
	vinsertps	$48, %xmm2, %xmm3, %xmm2
	vmovss	332(%r14,%r12,4), %xmm3
	vmovss	328(%r14,%r12,4), %xmm4
	vmovss	324(%r14,%r12,4), %xmm5
	vmovss	320(%r14,%r12,4), %xmm6
	vinsertps	$16, %xmm5, %xmm6, %xmm5
	vinsertps	$32, %xmm4, %xmm5, %xmm4
	vinsertps	$48, %xmm3, %xmm4, %xmm3
	vmovss	316(%r14,%r12,4), %xmm4
	vmovss	312(%r14,%r12,4), %xmm5
	vmovss	308(%r14,%r12,4), %xmm6
	vmovss	304(%r14,%r12,4), %xmm7
	vinsertps	$16, %xmm6, %xmm7, %xmm6
	vinsertps	$32, %xmm5, %xmm6, %xmm5
	vinsertps	$48, %xmm4, %xmm5, %xmm4
	vmovss	300(%r14,%r12,4), %xmm5
	vmovss	296(%r14,%r12,4), %xmm6
	vmovss	292(%r14,%r12,4), %xmm7
	vmovss	288(%r14,%r12,4), %xmm8
	vinsertps	$16, %xmm7, %xmm8, %xmm7
	vinsertps	$32, %xmm6, %xmm7, %xmm6
	vinsertps	$48, %xmm5, %xmm6, %xmm5
	vmovss	284(%r14,%r12,4), %xmm6
	vmovss	280(%r14,%r12,4), %xmm7
	vmovss	276(%r14,%r12,4), %xmm8
	vmovss	272(%r14,%r12,4), %xmm9
	vinsertps	$16, %xmm8, %xmm9, %xmm8
	vinsertps	$32, %xmm7, %xmm8, %xmm7
	vinsertps	$48, %xmm6, %xmm7, %xmm8
	vmovss	268(%r14,%r12,4), %xmm6
	vmovss	264(%r14,%r12,4), %xmm7
	vmovss	260(%r14,%r12,4), %xmm9
	vmovss	256(%r14,%r12,4), %xmm10
	vinsertps	$16, %xmm9, %xmm10, %xmm9
	vinsertps	$32, %xmm7, %xmm9, %xmm7
	vinsertps	$48, %xmm6, %xmm7, %xmm9
	vmovss	252(%r14,%r12,4), %xmm6
	vmovss	248(%r14,%r12,4), %xmm7
	vmovss	244(%r14,%r12,4), %xmm10
	vmovss	240(%r14,%r12,4), %xmm11
	vinsertps	$16, %xmm10, %xmm11, %xmm10
	vinsertps	$32, %xmm7, %xmm10, %xmm7
	vinsertps	$48, %xmm6, %xmm7, %xmm7
	vmovss	236(%r14,%r12,4), %xmm6
	vmovss	232(%r14,%r12,4), %xmm10
	vmovss	228(%r14,%r12,4), %xmm11
	vmovss	224(%r14,%r12,4), %xmm12
	vinsertps	$16, %xmm11, %xmm12, %xmm11
	vinsertps	$32, %xmm10, %xmm11, %xmm10
	vinsertps	$48, %xmm6, %xmm10, %xmm10
	vmovss	220(%r14,%r12,4), %xmm6
	vmovss	216(%r14,%r12,4), %xmm11
	vmovss	212(%r14,%r12,4), %xmm12
	vmovss	208(%r14,%r12,4), %xmm13
	vinsertps	$16, %xmm12, %xmm13, %xmm12
	vinsertps	$32, %xmm11, %xmm12, %xmm11
	vinsertps	$48, %xmm6, %xmm11, %xmm6
	vmovss	204(%r14,%r12,4), %xmm11
	vmovss	200(%r14,%r12,4), %xmm12
	vmovss	192(%r14,%r12,4), %xmm13
	vmovss	196(%r14,%r12,4), %xmm14
	vinsertps	$16, %xmm14, %xmm13, %xmm13
	vinsertps	$32, %xmm12, %xmm13, %xmm12
	vinsertps	$48, %xmm11, %xmm12, %xmm11
	movq	40(%rsp), %rax
	movq	8(%rsp), %rcx
	leal	3120(%rax,%rcx), %eax
	movl	$192, %ecx
	vinsertf128	$1, %xmm6, %ymm11, %ymm6
	vinsertf128	$1, %xmm7, %ymm10, %ymm7
	vinsertf128	$1, %xmm8, %ymm9, %ymm8
	vinsertf128	$1, %xmm4, %ymm5, %ymm4
	vinsertf128	$1, %xmm2, %ymm3, %ymm2
	vinsertf128	$1, %xmm0, %ymm1, %ymm0
.LBB41_22:
	vaddps	-192(%r15,%rcx), %ymm6, %ymm1
	vaddps	-160(%r15,%rcx), %ymm7, %ymm3
	vaddps	-128(%r15,%rcx), %ymm8, %ymm5
	vaddps	-96(%r15,%rcx), %ymm4, %ymm9
	vaddps	-64(%r15,%rcx), %ymm2, %ymm10
	vaddps	-32(%r15,%rcx), %ymm0, %ymm11
	leal	-3072(%rax), %edx
	movslq	%edx, %rdx
	movq	48(%rsp), %rsi
	vmovaps	%ymm11, 160(%rsi,%rdx,4)
	vmovaps	%ymm10, 128(%rsi,%rdx,4)
	vmovaps	%ymm9, 96(%rsi,%rdx,4)
	vmovaps	%ymm5, 64(%rsi,%rdx,4)
	vmovaps	%ymm3, 32(%rsi,%rdx,4)
	vmovaps	%ymm1, (%rsi,%rdx,4)
	vaddps	(%r15,%rcx), %ymm6, %ymm1
	vaddps	32(%r15,%rcx), %ymm7, %ymm3
	vaddps	64(%r15,%rcx), %ymm8, %ymm5
	vaddps	96(%r15,%rcx), %ymm4, %ymm9
	vaddps	128(%r15,%rcx), %ymm2, %ymm10
	vaddps	160(%r15,%rcx), %ymm0, %ymm11
	cltq
	vmovaps	%ymm11, 160(%rsi,%rax,4)
	vmovaps	%ymm10, 128(%rsi,%rax,4)
	vmovaps	%ymm9, 96(%rsi,%rax,4)
	vmovaps	%ymm5, 64(%rsi,%rax,4)
	vmovaps	%ymm3, 32(%rsi,%rax,4)
	vmovaps	%ymm1, (%rsi,%rax,4)
	addq	$384, %rcx
	addl	$6144, %eax
	cmpq	$12480, %rcx
	jne	.LBB41_22
	.p2align	4
	movl	$1, %edi
	movl	20(%rsp), %ebx
	movl	%ebx, %esi
	movq	%r15, %rdx
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rax
	vzeroupper
	callq	*(%rax)
	testl	%eax, %eax
	movl	$-1, %eax
	jne	.LBB41_27
	.p2align	4
	incl	%ebp
	cmpl	24(%rsp), %ebp
	jne	.LBB41_2
.LBB41_26:
	xorl	%eax, %eax
.LBB41_27:
	addq	$72, %rsp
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
.Lfunc_end41:
	.size	.L__tvm_parallel_lambda.138, .Lfunc_end41-.L__tvm_parallel_lambda.138
	.cfi_endproc

	.p2align	4
	.type	fused_matmul5_add4_compute_,@function