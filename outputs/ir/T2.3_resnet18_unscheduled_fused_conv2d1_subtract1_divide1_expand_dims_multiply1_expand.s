fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_:
.Lfunc_begin24:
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
	subq	$344, %rsp
	.cfi_def_cfa_offset 400
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
.Ltmp7360:
	movq	%r9, %r15
	movq	%r8, %r12
	movq	%rcx, %r13
	movq	%rdx, %r14
	movq	%rsi, %rbx
	movl	%edi, %ebp
.Ltmp7361:
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	movl	$861184, %edx
.Ltmp7362:
	movl	$1, %edi
.Ltmp7363:
	movl	%ebp, %esi
.Ltmp7364:
	movl	$2, %ecx
.Ltmp7365:
	movl	$32, %r8d
.Ltmp7366:
	callq	*(%rax)
.Ltmp7367:
	movq	%rax, %rcx
.Ltmp7368:
	movl	$-1, %eax
	testq	%rcx, %rcx
	jne	.LBB24_1
.Ltmp7369:
.LBB24_38:
	addq	$344, %rsp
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
.Ltmp7370:
	.cfi_def_cfa_offset 8
	retq
.Ltmp7371:
.LBB24_1:
	.cfi_def_cfa_offset 400
	movq	%r14, 16(%rsp)
.Ltmp7372:
	movq	%r13, 56(%rsp)
.Ltmp7373:
	movq	%r12, 64(%rsp)
.Ltmp7374:
	movq	%r15, 72(%rsp)
.Ltmp7375:
	movq	%rcx, 32(%rsp)
.Ltmp7376:
	movl	$802816, %edx
	movl	$1, %edi
	movl	%ebp, 12(%rsp)
.Ltmp7377:
	movl	%ebp, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	callq	*(%rax)
.Ltmp7378:
	movq	%rax, 24(%rsp)
.Ltmp7379:
	testq	%rax, %rax
	jne	.LBB24_3
.Ltmp7380:
	movl	$-1, %eax
	jmp	.LBB24_38
.Ltmp7381:
.LBB24_3:
	movq	408(%rsp), %rcx
	addq	$-4, %rbx
.Ltmp7382:
	xorl	%eax, %eax
	vmovaps	.LCPI24_0(%rip), %ymm0
	vxorps	%xmm1, %xmm1, %xmm1
	movq	32(%rsp), %rsi
	movq	%rsi, %rdx
.Ltmp7383:
.LBB24_4:
	movq	%rbx, %rdi
	xorl	%r8d, %r8d
	jmp	.LBB24_5
.Ltmp7384:
	.p2align	4
.LBB24_39:
	vmaskmovps	-224(%rdi), %ymm0, %ymm2
	vmovups	-192(%rdi), %ymm3
	vmovups	%ymm2, (%rdx,%r8)
	vmovups	%ymm3, 32(%rdx,%r8)
	vmovups	-160(%rdi), %ymm2
	vmovups	-128(%rdi), %ymm3
	vmovups	%ymm2, 64(%rdx,%r8)
	vmovups	%ymm3, 96(%rdx,%r8)
	vmovups	-96(%rdi), %ymm2
	vmovups	-64(%rdi), %ymm3
	vmovups	%ymm2, 128(%rdx,%r8)
	vmovups	%ymm3, 160(%rdx,%r8)
	vmovups	-32(%rdi), %ymm2
	vmovups	%ymm2, 192(%rdx,%r8)
.Ltmp7385:
	vmovss	(%rdi), %xmm2
	vmovss	%xmm2, 224(%rdx,%r8)
.Ltmp7386:
	movl	$0, 228(%rdx,%r8)
.Ltmp7387:
.LBB24_40:
	addq	$232, %r8
.Ltmp7388:
	addq	$224, %rdi
	cmpq	$13456, %r8
	je	.LBB24_7
.Ltmp7389:
.LBB24_5:
	cmpq	$13224, %r8
	setne	%r9b
	testq	%r8, %r8
	setne	%r10b
.Ltmp7390:
	testb	%r9b, %r10b
	jne	.LBB24_39
.Ltmp7391:
	vmovups	%ymm1, 192(%rdx,%r8)
	vmovups	%ymm1, 160(%rdx,%r8)
	vmovups	%ymm1, 128(%rdx,%r8)
	vmovups	%ymm1, 96(%rdx,%r8)
	vmovups	%ymm1, 64(%rdx,%r8)
	vmovups	%ymm1, 32(%rdx,%r8)
	vmovups	%ymm1, (%rdx,%r8)
	movq	$0, 224(%rdx,%r8)
.Ltmp7392:
	jmp	.LBB24_40
.Ltmp7393:
.LBB24_7:
	incq	%rax
.Ltmp7394:
	addq	$13456, %rdx
	addq	$12544, %rbx
	cmpq	$64, %rax
	jne	.LBB24_4
.Ltmp7395:
	movq	%rsi, %rax
.Ltmp7396:
	addq	$13928, %rax
	movq	%rax, 48(%rsp)
	xorl	%edi, %edi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	16(%rsp), %r9
.Ltmp7397:
.LBB24_9:
	leaq	(%rdi,%rdi,8), %rax
	shlq	$8, %rax
	movq	16(%rsp), %rdx
	vmovss	(%rdx,%rax), %xmm1
	vmovss	4(%rdx,%rax), %xmm2
	movq	%rdi, 40(%rsp)
.Ltmp7398:
	imulq	$12544, %rdi, %r10
	addq	24(%rsp), %r10
	vmovss	32(%rdx,%rax), %xmm3
	vmovss	28(%rdx,%rax), %xmm4
	vmovss	24(%rdx,%rax), %xmm5
	vmovss	20(%rdx,%rax), %xmm6
	vmovss	16(%rdx,%rax), %xmm7
	vmovss	12(%rdx,%rax), %xmm8
	vmovss	8(%rdx,%rax), %xmm9
	movq	48(%rsp), %rbx
	xorl	%r14d, %r14d
.Ltmp7399:
	.p2align	4
.LBB24_10:
	imulq	$224, %r14, %rdx
	addq	%r10, %rdx
	imulq	$58, %r14, %rdi
	incq	%r14
.Ltmp7400:
	leaq	58(%rdi), %rax
	leaq	116(%rdi), %r8
	movq	%rbx, %r15
	xorl	%r12d, %r12d
.Ltmp7401:
	.p2align	4
.LBB24_11:
	leaq	(%r12,%r8), %r11
	leaq	(%r12,%rax), %r13
	leaq	(%r12,%rdi), %rbp
	vmovss	(%rsi,%rbp,4), %xmm10
	vfmadd132ss	%xmm1, %xmm0, %xmm10
	vfmadd231ss	4(%rsi,%rbp,4), %xmm2, %xmm10
	vfmadd231ss	8(%rsi,%rbp,4), %xmm9, %xmm10
	vfmadd231ss	(%rsi,%r13,4), %xmm8, %xmm10
	vfmadd231ss	4(%rsi,%r13,4), %xmm7, %xmm10
	vfmadd231ss	8(%rsi,%r13,4), %xmm6, %xmm10
	vfmadd231ss	(%rsi,%r11,4), %xmm5, %xmm10
	vfmadd231ss	4(%rsi,%r11,4), %xmm4, %xmm10
	vfmadd231ss	8(%rsi,%r11,4), %xmm3, %xmm10
	movl	$68, %r13d
	movq	%r15, %r11
.Ltmp7402:
	.p2align	4
.LBB24_12:
	vmovss	-472(%r11), %xmm11
.Ltmp7403:
	vmovss	-468(%r11), %xmm12
	vfmadd132ss	-32(%r9,%r13), %xmm10, %xmm11
	vfmadd231ss	-28(%r9,%r13), %xmm12, %xmm11
.Ltmp7404:
	vmovss	-464(%r11), %xmm10
	vfmadd132ss	-24(%r9,%r13), %xmm11, %xmm10
.Ltmp7405:
	vmovss	-240(%r11), %xmm11
	vfmadd132ss	-20(%r9,%r13), %xmm10, %xmm11
.Ltmp7406:
	vmovss	-236(%r11), %xmm10
	vfmadd132ss	-16(%r9,%r13), %xmm11, %xmm10
.Ltmp7407:
	vmovss	-232(%r11), %xmm11
	vfmadd132ss	-12(%r9,%r13), %xmm10, %xmm11
.Ltmp7408:
	vmovss	-8(%r11), %xmm10
	vfmadd132ss	-8(%r9,%r13), %xmm11, %xmm10
.Ltmp7409:
	vmovss	-4(%r11), %xmm11
	vfmadd132ss	-4(%r9,%r13), %xmm10, %xmm11
.Ltmp7410:
	vmovss	(%r11), %xmm10
	vfmadd132ss	(%r9,%r13), %xmm11, %xmm10
.Ltmp7411:
	addq	$36, %r13
.Ltmp7412:
	addq	$13456, %r11
	cmpq	$2336, %r13
	jne	.LBB24_12
.Ltmp7413:
	vmovss	%xmm10, (%rdx,%r12,4)
	incq	%r12
.Ltmp7414:
	addq	$4, %r15
	cmpq	$56, %r12
	jne	.LBB24_11
.Ltmp7415:
	addq	$232, %rbx
	cmpq	$56, %r14
	jne	.LBB24_10
.Ltmp7416:
	movq	40(%rsp), %rdi
	incq	%rdi
.Ltmp7417:
	addq	$2304, %r9
	cmpq	$64, %rdi
	jne	.LBB24_9
.Ltmp7418:
	xorl	%eax, %eax
	movq	24(%rsp), %rdx
	movq	%rdx, %rdi
.Ltmp7419:
.LBB24_17:
	movq	56(%rsp), %rsi
	vbroadcastss	(%rsi,%rax,4), %ymm0
	movl	$192, %esi
.Ltmp7420:
	.p2align	4
.LBB24_18:
	vmovups	-192(%rdi,%rsi), %ymm1
	vmovups	-160(%rdi,%rsi), %ymm2
	vmovups	-128(%rdi,%rsi), %ymm3
	vmovups	-96(%rdi,%rsi), %ymm4
	vsubps	%ymm0, %ymm1, %ymm1
	vsubps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -192(%rdi,%rsi)
	vmovups	%ymm2, -160(%rdi,%rsi)
	vsubps	%ymm0, %ymm3, %ymm1
	vsubps	%ymm0, %ymm4, %ymm2
	vmovups	%ymm1, -128(%rdi,%rsi)
	vmovups	%ymm2, -96(%rdi,%rsi)
	vmovups	-64(%rdi,%rsi), %ymm1
	vmovups	-32(%rdi,%rsi), %ymm2
	vsubps	%ymm0, %ymm1, %ymm1
	vsubps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -64(%rdi,%rsi)
	vmovups	%ymm2, -32(%rdi,%rsi)
	vmovups	(%rdi,%rsi), %ymm1
	vsubps	%ymm0, %ymm1, %ymm1
	vmovups	%ymm1, (%rdi,%rsi)
.Ltmp7421:
	addq	$224, %rsi
.Ltmp7422:
	cmpq	$12736, %rsi
	jne	.LBB24_18
.Ltmp7423:
	incq	%rax
.Ltmp7424:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_17
.Ltmp7425:
	xorl	%eax, %eax
.Ltmp7426:
	movq	%rdx, %rdi
.Ltmp7427:
.LBB24_21:
	movq	64(%rsp), %rsi
	vbroadcastss	(%rsi,%rax,4), %ymm0
	movl	$192, %esi
.Ltmp7428:
	.p2align	4
.LBB24_22:
	vmovups	-192(%rdi,%rsi), %ymm1
	vmovups	-160(%rdi,%rsi), %ymm2
	vmovups	-128(%rdi,%rsi), %ymm3
	vdivps	%ymm0, %ymm1, %ymm1
	vmovups	-96(%rdi,%rsi), %ymm4
	vdivps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -192(%rdi,%rsi)
	vmovups	%ymm2, -160(%rdi,%rsi)
	vdivps	%ymm0, %ymm3, %ymm1
	vdivps	%ymm0, %ymm4, %ymm2
	vmovups	%ymm1, -128(%rdi,%rsi)
	vmovups	%ymm2, -96(%rdi,%rsi)
	vmovups	-64(%rdi,%rsi), %ymm1
	vdivps	%ymm0, %ymm1, %ymm1
	vmovups	-32(%rdi,%rsi), %ymm2
	vdivps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -64(%rdi,%rsi)
	vmovups	%ymm2, -32(%rdi,%rsi)
	vmovups	(%rdi,%rsi), %ymm1
	vdivps	%ymm0, %ymm1, %ymm1
	vmovups	%ymm1, (%rdi,%rsi)
.Ltmp7429:
	addq	$224, %rsi
.Ltmp7430:
	cmpq	$12736, %rsi
	jne	.LBB24_22
.Ltmp7431:
	incq	%rax
.Ltmp7432:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_21
.Ltmp7433:
	movq	72(%rsp), %rax
.Ltmp7434:
	vmovups	224(%rax), %ymm0
	vmovups	%ymm0, 304(%rsp)
	vmovups	192(%rax), %ymm0
	vmovups	%ymm0, 272(%rsp)
	vmovups	160(%rax), %ymm0
	vmovups	%ymm0, 240(%rsp)
	vmovups	128(%rax), %ymm0
	vmovups	%ymm0, 208(%rsp)
	vmovups	(%rax), %ymm0
	vmovups	32(%rax), %ymm1
	vmovups	64(%rax), %ymm2
	vmovups	96(%rax), %ymm3
	vmovups	%ymm3, 176(%rsp)
	vmovups	%ymm2, 144(%rsp)
	vmovups	%ymm1, 112(%rsp)
	vmovups	%ymm0, 80(%rsp)
	xorl	%eax, %eax
.Ltmp7435:
	movq	%rdx, %rdi
.Ltmp7436:
.LBB24_25:
	vbroadcastss	80(%rsp,%rax,4), %ymm0
	movl	$192, %esi
.Ltmp7437:
	.p2align	4
.LBB24_26:
	vmulps	-192(%rdi,%rsi), %ymm0, %ymm1
	vmulps	-160(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -192(%rdi,%rsi)
	vmovups	%ymm2, -160(%rdi,%rsi)
	vmulps	-128(%rdi,%rsi), %ymm0, %ymm1
	vmulps	-96(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -128(%rdi,%rsi)
	vmovups	%ymm2, -96(%rdi,%rsi)
	vmulps	-64(%rdi,%rsi), %ymm0, %ymm1
	vmulps	-32(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -64(%rdi,%rsi)
	vmovups	%ymm2, -32(%rdi,%rsi)
	vmulps	(%rdi,%rsi), %ymm0, %ymm1
	vmovups	%ymm1, (%rdi,%rsi)
.Ltmp7438:
	addq	$224, %rsi
.Ltmp7439:
	cmpq	$12736, %rsi
	jne	.LBB24_26
.Ltmp7440:
	incq	%rax
.Ltmp7441:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_25
.Ltmp7442:
	movq	400(%rsp), %rax
.Ltmp7443:
	vmovups	224(%rax), %ymm0
	vmovups	%ymm0, 304(%rsp)
	vmovups	192(%rax), %ymm0
	vmovups	%ymm0, 272(%rsp)
	vmovups	160(%rax), %ymm0
	vmovups	%ymm0, 240(%rsp)
	vmovups	128(%rax), %ymm0
	vmovups	%ymm0, 208(%rsp)
	vmovups	(%rax), %ymm0
	vmovups	32(%rax), %ymm1
	vmovups	64(%rax), %ymm2
	vmovups	96(%rax), %ymm3
	vmovups	%ymm3, 176(%rsp)
	vmovups	%ymm2, 144(%rsp)
	vmovups	%ymm1, 112(%rsp)
	vmovups	%ymm0, 80(%rsp)
	xorl	%eax, %eax
.Ltmp7444:
	movq	%rdx, %rdi
.Ltmp7445:
.LBB24_29:
	vbroadcastss	80(%rsp,%rax,4), %ymm0
	movl	$192, %esi
.Ltmp7446:
	.p2align	4
.LBB24_30:
	vaddps	-192(%rdi,%rsi), %ymm0, %ymm1
	vaddps	-160(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -192(%rdi,%rsi)
	vmovups	%ymm2, -160(%rdi,%rsi)
	vaddps	-128(%rdi,%rsi), %ymm0, %ymm1
	vaddps	-96(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -128(%rdi,%rsi)
	vmovups	%ymm2, -96(%rdi,%rsi)
	vaddps	-64(%rdi,%rsi), %ymm0, %ymm1
	vaddps	-32(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -64(%rdi,%rsi)
	vmovups	%ymm2, -32(%rdi,%rsi)
	vaddps	(%rdi,%rsi), %ymm0, %ymm1
	vmovups	%ymm1, (%rdi,%rsi)
.Ltmp7447:
	addq	$224, %rsi
.Ltmp7448:
	cmpq	$12736, %rsi
	jne	.LBB24_30
.Ltmp7449:
	incq	%rax
.Ltmp7450:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_29
.Ltmp7451:
	xorl	%eax, %eax
.Ltmp7452:
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rdx, %rdi
.Ltmp7453:
.LBB24_33:
	movl	$192, %esi
.Ltmp7454:
	.p2align	4
.LBB24_34:
	vmovups	-192(%rdi,%rsi), %ymm1
	vmovups	-160(%rdi,%rsi), %ymm2
	vmaxps	%ymm0, %ymm1, %ymm1
	vmaxps	%ymm0, %ymm2, %ymm2
	vmovaps	%ymm1, -192(%rcx,%rsi)
	vmovaps	%ymm2, -160(%rcx,%rsi)
	vmovups	-128(%rdi,%rsi), %ymm1
	vmovups	-96(%rdi,%rsi), %ymm2
	vmaxps	%ymm0, %ymm1, %ymm1
	vmaxps	%ymm0, %ymm2, %ymm2
	vmovaps	%ymm1, -128(%rcx,%rsi)
	vmovaps	%ymm2, -96(%rcx,%rsi)
	vmovups	-64(%rdi,%rsi), %ymm1
	vmovups	-32(%rdi,%rsi), %ymm2
	vmaxps	%ymm0, %ymm1, %ymm1
	vmaxps	%ymm0, %ymm2, %ymm2
	vmovaps	%ymm1, -64(%rcx,%rsi)
	vmovaps	%ymm2, -32(%rcx,%rsi)
	vmovups	(%rdi,%rsi), %ymm1
	vmaxps	%ymm0, %ymm1, %ymm1
	vmovaps	%ymm1, (%rcx,%rsi)
.Ltmp7455:
	addq	$224, %rsi
.Ltmp7456:
	cmpq	$12736, %rsi
	jne	.LBB24_34
.Ltmp7457:
	incq	%rax
.Ltmp7458:
	addq	$12544, %rcx
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_33
.Ltmp7459:
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rbx
	movl	$1, %edi
	movl	12(%rsp), %ebp
	movl	%ebp, %esi
	vzeroupper
	callq	*(%rbx)
.Ltmp7460:
	testl	%eax, %eax
	movl	$-1, %eax
	jne	.LBB24_38
.Ltmp7461:
	movl	$1, %edi
	movl	%ebp, %esi
	movq	32(%rsp), %rdx
	callq	*(%rbx)
	movl	%eax, %ecx
	xorl	%eax, %eax
	negl	%ecx
	sbbl	%eax, %eax
	jmp	.LBB24_38
.Ltmp7462:
.Lfunc_end24:
	.size	fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_, .Lfunc_end24-fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_
	.cfi_endproc

	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI25_0:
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
	.type	fused_conv2d2_subtract2_divide2_expand_dims1_multiply2_expand_dims1_add5_relu2_compute_,@function