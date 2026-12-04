fused_matmul4_add5_compute_:
.Lfunc_begin40:
	.loc	1 0 0
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
.Ltmp6472:
	movq	%rdi, 8(%rsp)
	movq	%rsi, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%rdx, 32(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda.138(%rip), %rdi
.Ltmp6473:
	leaq	8(%rsp), %rsi
.Ltmp6474:
	xorl	%edx, %edx
.Ltmp6475:
	callq	*(%rax)
.Ltmp6476:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp6477:
.Lfunc_end40:
	.size	fused_matmul4_add5_compute_, .Lfunc_end40-fused_matmul4_add5_compute_
	.cfi_endproc

	.p2align	4
	.type	.L__tvm_parallel_lambda.138,@function
.L__tvm_parallel_lambda.138:
.Lfunc_begin41:
	.cfi_startproc
	movq	%rdx, %rcx
	movl	8(%rsi), %esi
	leal	393215(%rsi), %eax
	cltd
	idivl	%esi
	leal	1(%rdi), %esi
	imull	%eax, %esi
	cmpl	$393216, %esi
	movl	$393216, %edx
	cmovll	%esi, %edx
	imull	%edi, %eax
	cmpl	%edx, %eax
	jge	.LBB41_6
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	movq	(%rcx), %rsi
	movq	8(%rcx), %rdi
	movq	16(%rcx), %r8
	movq	24(%rcx), %rcx
	cltq
	leaq	380928(%rdi), %r9
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4
.LBB41_2:
	imulq	$715827883, %rax, %r10
	movq	%r10, %r11
	shrq	$63, %r11
	sarq	$41, %r10
	addl	%r11d, %r10d
	movl	%r10d, %r11d
	shll	$10, %r11d
	leal	(%r11,%r11,2), %r11d
	movl	%eax, %ebx
	subl	%r11d, %ebx
	shll	$8, %r10d
	leal	(%r10,%r10,2), %r11d
	movslq	%ebx, %r10
	movslq	%r11d, %r11
	vmovss	(%rsi,%r11,4), %xmm1
	vmovss	4(%rsi,%r11,4), %xmm2
	vfmadd132ss	(%rdi,%r10,4), %xmm0, %xmm1
	vfmadd231ss	12288(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	8(%rsi,%r11,4), %xmm2
	vfmadd231ss	24576(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	12(%rsi,%r11,4), %xmm2
	vfmadd231ss	36864(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	16(%rsi,%r11,4), %xmm2
	vfmadd231ss	49152(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	20(%rsi,%r11,4), %xmm2
	vfmadd231ss	61440(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	24(%rsi,%r11,4), %xmm2
	vfmadd231ss	73728(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	28(%rsi,%r11,4), %xmm2
	vfmadd231ss	86016(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	32(%rsi,%r11,4), %xmm2
	vfmadd231ss	98304(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	36(%rsi,%r11,4), %xmm2
	vfmadd231ss	110592(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	40(%rsi,%r11,4), %xmm2
	vfmadd231ss	122880(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	44(%rsi,%r11,4), %xmm2
	vfmadd231ss	135168(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	48(%rsi,%r11,4), %xmm2
	vfmadd231ss	147456(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	52(%rsi,%r11,4), %xmm2
	vfmadd231ss	159744(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	56(%rsi,%r11,4), %xmm2
	vfmadd231ss	172032(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	60(%rsi,%r11,4), %xmm2
	vfmadd231ss	184320(%rdi,%r10,4), %xmm2, %xmm1
	leaq	(%rsi,%r11,4), %r11
	leaq	(%r9,%r10,4), %rbx
	movl	$124, %r14d
	.p2align	4
.LBB41_3:
	vmovss	-60(%r11,%r14), %xmm2
	vmovss	-56(%r11,%r14), %xmm3
	vfmadd132ss	-184320(%rbx), %xmm1, %xmm2
	vfmadd231ss	-172032(%rbx), %xmm3, %xmm2
	vmovss	-52(%r11,%r14), %xmm1
	vfmadd132ss	-159744(%rbx), %xmm2, %xmm1
	vmovss	-48(%r11,%r14), %xmm2
	vfmadd132ss	-147456(%rbx), %xmm1, %xmm2
	vmovss	-44(%r11,%r14), %xmm1
	vfmadd132ss	-135168(%rbx), %xmm2, %xmm1
	vmovss	-40(%r11,%r14), %xmm2
	vfmadd132ss	-122880(%rbx), %xmm1, %xmm2
	vmovss	-36(%r11,%r14), %xmm1
	vfmadd132ss	-110592(%rbx), %xmm2, %xmm1
	vmovss	-32(%r11,%r14), %xmm2
	vfmadd132ss	-98304(%rbx), %xmm1, %xmm2
	vmovss	-28(%r11,%r14), %xmm1
	vfmadd132ss	-86016(%rbx), %xmm2, %xmm1
	vmovss	-24(%r11,%r14), %xmm2
	vfmadd132ss	-73728(%rbx), %xmm1, %xmm2
	vmovss	-20(%r11,%r14), %xmm1
	vfmadd132ss	-61440(%rbx), %xmm2, %xmm1
	vmovss	-16(%r11,%r14), %xmm2
	vfmadd132ss	-49152(%rbx), %xmm1, %xmm2
	vmovss	-12(%r11,%r14), %xmm1
	vfmadd132ss	-36864(%rbx), %xmm2, %xmm1
	vmovss	-8(%r11,%r14), %xmm2
	vfmadd132ss	-24576(%rbx), %xmm1, %xmm2
	vmovss	-4(%r11,%r14), %xmm3
	vfmadd132ss	-12288(%rbx), %xmm2, %xmm3
	vmovss	(%r11,%r14), %xmm1
	vfmadd132ss	(%rbx), %xmm3, %xmm1
	addq	$64, %r14
	addq	$196608, %rbx
	cmpq	$3132, %r14
	jne	.LBB41_3
	vaddss	(%rcx,%r10,4), %xmm1, %xmm1
	vmovss	%xmm1, (%r8,%rax,4)
	incq	%rax
	cmpl	%eax, %edx
	jne	.LBB41_2
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	.cfi_restore %rbx
	.cfi_restore %r14
.LBB41_6:
	xorl	%eax, %eax
	retq
.Lfunc_end41:
	.size	.L__tvm_parallel_lambda.138, .Lfunc_end41-.L__tvm_parallel_lambda.138
	.cfi_endproc

	.p2align	4
	.type	fused_matmul5_add4_compute_,@function