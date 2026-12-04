fused_matmul4_add5_compute_:
.Lfunc_begin39:
	.loc	1 0 0
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%r13
	.cfi_def_cfa_offset 32
	pushq	%r12
	.cfi_def_cfa_offset 40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -48
	.cfi_offset %r12, -40
	.cfi_offset %r13, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	movq	%r8, %r14
	movq	%rcx, %r15
	movq	%rdx, %r12
	movq	%rsi, %r13
	movl	%edi, %ebx
.Ltmp6551:
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	movl	$1572864, %edx
.Ltmp6552:
	movl	$1, %edi
.Ltmp6553:
	movl	%ebx, %esi
.Ltmp6554:
	movl	$2, %ecx
.Ltmp6555:
	movl	$32, %r8d
.Ltmp6556:
	callq	*(%rax)
.Ltmp6557:
	movl	$-1, %ecx
	testq	%rax, %rax
	jne	.LBB39_1
.Ltmp6558:
.LBB39_13:
	movl	%ecx, %eax
	popq	%rbx
.Ltmp6559:
	.cfi_def_cfa_offset 40
	popq	%r12
.Ltmp6560:
	.cfi_def_cfa_offset 32
	popq	%r13
.Ltmp6561:
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
.Ltmp6562:
	.cfi_def_cfa_offset 8
	retq
.Ltmp6563:
.LBB39_1:
	.cfi_def_cfa_offset 48
	leaq	12288(%r12), %rcx
	xorl	%edx, %edx
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%r13, %rsi
	jmp	.LBB39_2
.Ltmp6564:
	.p2align	4
.LBB39_7:
	incq	%rdx
.Ltmp6565:
	addq	$3072, %rsi
	cmpq	$128, %rdx
	je	.LBB39_8
.Ltmp6566:
.LBB39_2:
	leaq	(%rdx,%rdx,2), %rdi
	movq	%rdi, %r8
	shlq	$10, %r8
	vmovss	(%r13,%r8), %xmm1
	shlq	$12, %rdi
	addq	%rax, %rdi
	movq	%rcx, %r8
	xorl	%r9d, %r9d
	jmp	.LBB39_3
.Ltmp6567:
	.p2align	4
.LBB39_6:
	vmovss	%xmm2, (%rdi,%r9,4)
	incq	%r9
.Ltmp6568:
	addq	$4, %r8
.Ltmp6569:
	cmpq	$3072, %r9
	je	.LBB39_7
.Ltmp6570:
.LBB39_3:
	vmovss	(%r12,%r9,4), %xmm2
	vfmadd213ss	%xmm0, %xmm1, %xmm2
	movl	$8, %r10d
	movq	%r8, %r11
.Ltmp6571:
	.p2align	4
.LBB39_4:
	vmovss	-28(%rsi,%r10,4), %xmm3
.Ltmp6572:
	vmovss	-24(%rsi,%r10,4), %xmm4
	vfmadd132ss	(%r11), %xmm2, %xmm3
	vfmadd231ss	12288(%r11), %xmm4, %xmm3
.Ltmp6573:
	vmovss	-20(%rsi,%r10,4), %xmm2
	vfmadd132ss	24576(%r11), %xmm3, %xmm2
.Ltmp6574:
	vmovss	-16(%rsi,%r10,4), %xmm3
	vfmadd132ss	36864(%r11), %xmm2, %xmm3
.Ltmp6575:
	vmovss	-12(%rsi,%r10,4), %xmm2
	vfmadd132ss	49152(%r11), %xmm3, %xmm2
.Ltmp6576:
	vmovss	-8(%rsi,%r10,4), %xmm3
	vfmadd132ss	61440(%r11), %xmm2, %xmm3
.Ltmp6577:
	vmovss	-4(%rsi,%r10,4), %xmm2
	vfmadd132ss	73728(%r11), %xmm3, %xmm2
.Ltmp6578:
	cmpq	$768, %r10
	je	.LBB39_6
.Ltmp6579:
	vmovss	(%rsi,%r10,4), %xmm3
	vfmadd231ss	86016(%r11), %xmm3, %xmm2
.Ltmp6580:
	addq	$98304, %r11
	addq	$8, %r10
	jmp	.LBB39_4
.Ltmp6581:
.LBB39_8:
	xorl	%ecx, %ecx
	movq	%rax, %rdx
.Ltmp6582:
	.p2align	4
.LBB39_9:
	movl	$56, %esi
.Ltmp6583:
	.p2align	4
.LBB39_10:
	vmovups	-224(%rdx,%rsi,4), %ymm0
	vmovups	-192(%rdx,%rsi,4), %ymm1
	vmovups	-160(%rdx,%rsi,4), %ymm2
	vmovups	-128(%rdx,%rsi,4), %ymm3
	vaddps	-224(%r15,%rsi,4), %ymm0, %ymm0
	vaddps	-192(%r15,%rsi,4), %ymm1, %ymm1
	vaddps	-160(%r15,%rsi,4), %ymm2, %ymm2
	vaddps	-128(%r15,%rsi,4), %ymm3, %ymm3
	vmovaps	%ymm0, -224(%r14,%rsi,4)
	vmovaps	%ymm1, -192(%r14,%rsi,4)
	vmovaps	%ymm2, -160(%r14,%rsi,4)
	vmovaps	%ymm3, -128(%r14,%rsi,4)
	vmovups	-96(%rdx,%rsi,4), %ymm0
	vmovups	-64(%rdx,%rsi,4), %ymm1
	vmovups	-32(%rdx,%rsi,4), %ymm2
	vmovups	(%rdx,%rsi,4), %ymm3
	vaddps	-96(%r15,%rsi,4), %ymm0, %ymm0
	vaddps	-64(%r15,%rsi,4), %ymm1, %ymm1
	vaddps	-32(%r15,%rsi,4), %ymm2, %ymm2
	vaddps	(%r15,%rsi,4), %ymm3, %ymm3
	vmovaps	%ymm0, -96(%r14,%rsi,4)
	vmovaps	%ymm1, -64(%r14,%rsi,4)
	vmovaps	%ymm2, -32(%r14,%rsi,4)
	vmovaps	%ymm3, (%r14,%rsi,4)
	addq	$64, %rsi
	cmpq	$3128, %rsi
	jne	.LBB39_10
.Ltmp6584:
	incq	%rcx
.Ltmp6585:
	addq	$12288, %r14
	addq	$12288, %rdx
	cmpq	$128, %rcx
	jne	.LBB39_9
.Ltmp6586:
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rcx
.Ltmp6587:
	movl	$1, %edi
	movl	%ebx, %esi
	movq	%rax, %rdx
	vzeroupper
	callq	*(%rcx)
.Ltmp6588:
	xorl	%ecx, %ecx
	negl	%eax
	sbbl	%ecx, %ecx
	jmp	.LBB39_13
.Ltmp6589:
.Lfunc_end39:
	.size	fused_matmul4_add5_compute_, .Lfunc_end39-fused_matmul4_add5_compute_
	.cfi_endproc

	.p2align	4
	.type	fused_matmul5_add4_compute_,@function