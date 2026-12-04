	.file	"TVMMod"
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.quad	27
	.quad	9
	.quad	3
	.quad	1
	.text
	.globl	__tvm_ffi_fused_conv2d_add_relu
	.p2align	4
	.type	__tvm_ffi_fused_conv2d_add_relu,@function
__tvm_ffi_fused_conv2d_add_relu:
.Lfunc_begin0:
	.file	1 "." "IRModule.CodeGenLLVM"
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	cmpl	$4, %edx
	jne	.LBB0_83
.Ltmp0:
	testq	%rsi, %rsi
	je	.LBB0_84
.Ltmp1:
	movl	(%rsi), %eax
.Ltmp2:
	cmpl	$63, %eax
	jg	.LBB0_5
.Ltmp3:
	cmpl	$7, %eax
	ja	.LBB0_78
.Ltmp4:
	movl	$145, %ecx
.Ltmp5:
	btl	%eax, %ecx
	jae	.LBB0_78
.Ltmp6:
.LBB0_5:
	movq	8(%rsi), %r9
	xorl	%ebx, %ebx
	cmpl	$70, %eax
	movl	$24, %eax
.Ltmp7:
	cmoveq	%rax, %rbx
	movl	16(%rsi), %ecx
.Ltmp8:
	cmpl	$63, %ecx
	jg	.LBB0_8
.Ltmp9:
	cmpl	$7, %ecx
	ja	.LBB0_79
.Ltmp10:
	movl	$145, %edx
.Ltmp11:
	btl	%ecx, %edx
	jae	.LBB0_79
.Ltmp12:
.LBB0_8:
	movq	24(%rsi), %r10
	xorl	%r14d, %r14d
	cmpl	$70, %ecx
	cmoveq	%rax, %r14
	movl	32(%rsi), %ecx
.Ltmp13:
	cmpl	$63, %ecx
	jg	.LBB0_11
.Ltmp14:
	cmpl	$7, %ecx
	ja	.LBB0_80
.Ltmp15:
	movl	$145, %eax
	btl	%ecx, %eax
	jae	.LBB0_80
.Ltmp16:
.LBB0_11:
	movq	40(%rsi), %rax
	xorl	%r11d, %r11d
	cmpl	$70, %ecx
	movl	$24, %ecx
.Ltmp17:
	cmoveq	%rcx, %r11
	movl	48(%rsi), %edx
.Ltmp18:
	cmpl	$63, %edx
	jg	.LBB0_14
.Ltmp19:
	cmpl	$7, %edx
	ja	.LBB0_81
.Ltmp20:
	movl	$145, %edi
.Ltmp21:
	btl	%edx, %edi
	jae	.LBB0_81
.Ltmp22:
.LBB0_14:
	xorl	%r8d, %r8d
	cmpl	$70, %edx
	cmoveq	%rcx, %r8
	testq	%r9, %r9
	je	.LBB0_78
.Ltmp23:
	cmpl	$4, 16(%r9,%rbx)
	jne	.LBB0_85
.Ltmp24:
	cmpw	$1, 22(%r9,%rbx)
	jne	.LBB0_86
.Ltmp25:
	cmpb	$32, 21(%r9,%rbx)
	jne	.LBB0_86
.Ltmp26:
	cmpb	$2, 20(%r9,%rbx)
	jne	.LBB0_86
.Ltmp27:
	cmpl	$1, 8(%r9,%rbx)
	jne	.LBB0_87
.Ltmp28:
	testq	%r10, %r10
	je	.LBB0_79
.Ltmp29:
	cmpl	$4, 16(%r10,%r14)
	jne	.LBB0_88
.Ltmp30:
	cmpw	$1, 22(%r10,%r14)
	jne	.LBB0_89
.Ltmp31:
	cmpb	$32, 21(%r10,%r14)
	jne	.LBB0_89
.Ltmp32:
	cmpb	$2, 20(%r10,%r14)
	jne	.LBB0_89
.Ltmp33:
	cmpl	$1, 8(%r10,%r14)
	jne	.LBB0_90
.Ltmp34:
	testq	%rax, %rax
	je	.LBB0_80
.Ltmp35:
	cmpl	$4, 16(%rax,%r11)
	jne	.LBB0_91
.Ltmp36:
	cmpw	$1, 22(%rax,%r11)
	jne	.LBB0_92
.Ltmp37:
	cmpb	$32, 21(%rax,%r11)
	jne	.LBB0_92
.Ltmp38:
	cmpb	$2, 20(%rax,%r11)
	jne	.LBB0_92
.Ltmp39:
	cmpl	$1, 8(%rax,%r11)
	jne	.LBB0_93
.Ltmp40:
	movq	56(%rsi), %r15
.Ltmp41:
	testq	%r15, %r15
	je	.LBB0_81
.Ltmp42:
	cmpl	$4, 16(%r15,%r8)
	jne	.LBB0_94
.Ltmp43:
	cmpw	$1, 22(%r15,%r8)
	jne	.LBB0_95
.Ltmp44:
	cmpb	$32, 21(%r15,%r8)
	jne	.LBB0_95
.Ltmp45:
	cmpb	$2, 20(%r15,%r8)
	jne	.LBB0_95
.Ltmp46:
	cmpl	$1, 8(%r15,%r8)
	jne	.LBB0_96
.Ltmp47:
	movq	24(%r9,%rbx), %rsi
.Ltmp48:
	movq	32(%r9,%rbx), %r13
.Ltmp49:
	movl	12(%r9,%rbx), %ecx
.Ltmp50:
	movl	%ecx, 4(%rsp)
	movq	(%r9,%rbx), %rdi
.Ltmp51:
	movq	24(%r10,%r14), %rcx
.Ltmp52:
	movq	%rcx, 24(%rsp)
	movq	32(%r10,%r14), %rcx
.Ltmp53:
	movq	(%r10,%r14), %rdx
.Ltmp54:
	movq	%rdx, 48(%rsp)
	movq	24(%rax,%r11), %rdx
.Ltmp55:
	movq	%rdx, 16(%rsp)
	movq	32(%rax,%r11), %rdx
.Ltmp56:
	movq	(%rax,%r11), %rbp
.Ltmp57:
	movq	%rbp, 40(%rsp)
	movq	24(%r15,%r8), %r12
.Ltmp58:
	movq	%r12, 8(%rsp)
	movq	32(%r15,%r8), %rbp
.Ltmp59:
	movq	(%r15,%r8), %r12
.Ltmp60:
	movq	%r12, 32(%rsp)
.Ltmp61:
	testq	%r13, %r13
	je	.LBB0_42
.Ltmp62:
	cmpq	$256, 8(%r13)
	jne	.LBB0_98
.Ltmp63:
	cmpq	$16, 16(%r13)
	jne	.LBB0_98
.Ltmp64:
	cmpq	$1, 24(%r13)
	jne	.LBB0_98
.Ltmp65:
.LBB0_42:
	testq	%rdi, %rdi
	je	.LBB0_97
.Ltmp66:
	testq	%rcx, %rcx
	je	.LBB0_45
.Ltmp67:
	vmovdqu	(%rcx), %ymm0
	vpxor	.LCPI0_0(%rip), %ymm0, %ymm0
	vptest	%ymm0, %ymm0
	jne	.LBB0_99
.Ltmp68:
.LBB0_45:
	movl	4(%rsp), %ecx
.Ltmp69:
	cmpl	12(%r10,%r14), %ecx
	jne	.LBB0_100
.Ltmp70:
	movq	48(%rsp), %r12
	testq	%r12, %r12
	je	.LBB0_101
.Ltmp71:
	testq	%rdx, %rdx
	je	.LBB0_49
.Ltmp72:
	cmpq	$1, 8(%rdx)
	jne	.LBB0_102
.Ltmp73:
.LBB0_49:
	cmpl	12(%rax,%r11), %ecx
	jne	.LBB0_103
.Ltmp74:
	movq	40(%rsp), %rdx
.Ltmp75:
	testq	%rdx, %rdx
	je	.LBB0_104
.Ltmp76:
	testq	%rbp, %rbp
	je	.LBB0_55
.Ltmp77:
	cmpq	$256, 8(%rbp)
	jne	.LBB0_106
.Ltmp78:
	cmpq	$16, 16(%rbp)
	jne	.LBB0_106
.Ltmp79:
	cmpq	$1, 24(%rbp)
	jne	.LBB0_106
.Ltmp80:
.LBB0_55:
	cmpl	12(%r15,%r8), %ecx
	jne	.LBB0_105
.Ltmp81:
	movq	32(%rsp), %rcx
	testq	%rcx, %rcx
	je	.LBB0_109
.Ltmp82:
	cmpq	$1, (%rsi)
	jne	.LBB0_113
.Ltmp83:
	cmpq	$3, 8(%rsi)
	jne	.LBB0_114
.Ltmp84:
	cmpq	$16, 16(%rsi)
	jne	.LBB0_115
.Ltmp85:
	cmpq	$16, 24(%rsi)
	jne	.LBB0_116
.Ltmp86:
	cmpq	$0, 40(%r9,%rbx)
	jne	.LBB0_118
.Ltmp87:
	movq	24(%rsp), %rsi
.Ltmp88:
	cmpq	$8, (%rsi)
	jne	.LBB0_119
.Ltmp89:
	cmpq	$3, 8(%rsi)
	jne	.LBB0_120
.Ltmp90:
	cmpq	$3, 16(%rsi)
	jne	.LBB0_121
.Ltmp91:
	cmpq	$3, 24(%rsi)
	jne	.LBB0_122
.Ltmp92:
	cmpq	$0, 40(%r10,%r14)
	jne	.LBB0_123
.Ltmp93:
	movq	16(%rsp), %rsi
	cmpq	$1, (%rsi)
	jne	.LBB0_126
.Ltmp94:
	cmpq	$8, 8(%rsi)
	jne	.LBB0_127
.Ltmp95:
	cmpq	$1, 16(%rsi)
	jne	.LBB0_128
.Ltmp96:
	cmpq	$1, 24(%rsi)
	jne	.LBB0_129
.Ltmp97:
	cmpq	$0, 40(%rax,%r11)
	jne	.LBB0_130
.Ltmp98:
	movq	8(%rsp), %rax
	cmpq	$1, (%rax)
	jne	.LBB0_132
.Ltmp99:
	cmpq	$8, 8(%rax)
	jne	.LBB0_133
.Ltmp100:
	cmpq	$16, 16(%rax)
	jne	.LBB0_134
.Ltmp101:
	cmpq	$16, 24(%rax)
	jne	.LBB0_135
.Ltmp102:
	cmpq	$0, 40(%r15,%r8)
	jne	.LBB0_136
.Ltmp103:
	movq	%r12, %rsi
	addq	$56, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
.Ltmp104:
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
.Ltmp105:
	.cfi_def_cfa_offset 8
	vzeroupper
	jmp	fused_conv2d_add_relu_compute_
.Ltmp106:
.LBB0_78:
	.cfi_def_cfa_offset 112
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.9(%rip), %rcx
	jmp	.LBB0_82
.Ltmp107:
.LBB0_79:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.12(%rip), %rcx
	jmp	.LBB0_82
.Ltmp108:
.LBB0_80:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.13(%rip), %rcx
	jmp	.LBB0_82
.Ltmp109:
.LBB0_81:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
.Ltmp110:
	leaq	.L.str.14(%rip), %rcx
.Ltmp111:
.LBB0_82:
	leaq	.L.str.4(%rip), %r8
	leaq	.L.str.5(%rip), %r9
	jmp	.LBB0_111
.Ltmp112:
.LBB0_83:
	leaq	.L.str.6(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str(%rip), %rdi
.Ltmp113:
	leaq	.L.str.1(%rip), %rdx
.Ltmp114:
	leaq	.L.str.2(%rip), %rcx
.Ltmp115:
	leaq	.L.str.3(%rip), %r8
	jmp	.LBB0_110
.Ltmp116:
.LBB0_84:
	subq	$16, %rsp
	.cfi_adjust_cfa_offset 16
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rsp)
	leaq	.L.str(%rip), %rdi
.Ltmp117:
	leaq	.L.str.7(%rip), %rdx
.Ltmp118:
	leaq	.L.str.4(%rip), %rcx
.Ltmp119:
	leaq	.L.str.5(%rip), %r8
	leaq	.L.str.6(%rip), %r9
	movl	$4, %esi
.Ltmp120:
	jmp	.LBB0_112
.Ltmp121:
.LBB0_85:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp122:
	leaq	.L.str.17(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_139
.Ltmp123:
.LBB0_86:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp124:
	leaq	.L.str.17(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_139
.Ltmp125:
.LBB0_87:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp126:
	leaq	.L.str.17(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_139
.Ltmp127:
.LBB0_88:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp128:
	leaq	.L.str.23(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	jmp	.LBB0_125
.Ltmp129:
.LBB0_89:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp130:
	leaq	.L.str.23(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	jmp	.LBB0_125
.Ltmp131:
.LBB0_90:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp132:
	leaq	.L.str.23(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	jmp	.LBB0_125
.Ltmp133:
.LBB0_91:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp134:
	leaq	.L.str.24(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_139
.Ltmp135:
.LBB0_92:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp136:
	leaq	.L.str.24(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_139
.Ltmp137:
.LBB0_93:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp138:
	leaq	.L.str.24(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_139
.Ltmp139:
.LBB0_94:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp140:
	leaq	.L.str.25(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	jmp	.LBB0_138
.Ltmp141:
.LBB0_95:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp142:
	leaq	.L.str.25(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	jmp	.LBB0_138
.Ltmp143:
.LBB0_96:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp144:
	leaq	.L.str.25(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	jmp	.LBB0_138
.Ltmp145:
.LBB0_97:
	.cfi_def_cfa_offset 112
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp146:
	leaq	.L.str.17(%rip), %rdx
.Ltmp147:
	leaq	.L.str.28(%rip), %rcx
.Ltmp148:
	leaq	.L.str.9(%rip), %r8
	jmp	.LBB0_110
.Ltmp149:
.LBB0_98:
	subq	$8, %rsp
.Ltmp150:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp151:
	leaq	.L.str.16(%rip), %rdx
.Ltmp152:
	leaq	.L.str.17(%rip), %rcx
.Ltmp153:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_107
.Ltmp154:
.LBB0_99:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp155:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp156:
	leaq	.L.str.16(%rip), %rdx
.Ltmp157:
	leaq	.L.str.23(%rip), %rcx
.Ltmp158:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.12(%rip), %r9
	jmp	.LBB0_107
.Ltmp159:
.LBB0_100:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp160:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.33(%rip), %rax
	leaq	.L.str.32(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp161:
	leaq	.L.str.16(%rip), %rdx
.Ltmp162:
	leaq	.L.str.30(%rip), %rcx
	jmp	.LBB0_124
.Ltmp163:
.LBB0_101:
	.cfi_def_cfa_offset 112
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp164:
	leaq	.L.str.23(%rip), %rdx
.Ltmp165:
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.12(%rip), %r8
	jmp	.LBB0_110
.Ltmp166:
.LBB0_102:
	subq	$8, %rsp
.Ltmp167:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp168:
	leaq	.L.str.16(%rip), %rdx
.Ltmp169:
	leaq	.L.str.24(%rip), %rcx
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_107
.Ltmp170:
.LBB0_103:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp171:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.33(%rip), %rax
	leaq	.L.str.32(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp172:
	leaq	.L.str.16(%rip), %rdx
.Ltmp173:
	leaq	.L.str.34(%rip), %rcx
	jmp	.LBB0_131
.Ltmp174:
.LBB0_104:
	.cfi_def_cfa_offset 112
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp175:
	leaq	.L.str.24(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.13(%rip), %r8
	jmp	.LBB0_110
.Ltmp176:
.LBB0_105:
	subq	$8, %rsp
.Ltmp177:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.33(%rip), %rax
	leaq	.L.str.32(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp178:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.35(%rip), %rcx
	jmp	.LBB0_137
.Ltmp179:
.LBB0_106:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp180:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp181:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.25(%rip), %rcx
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.14(%rip), %r9
.Ltmp182:
.LBB0_107:
	movl	$7, %esi
.Ltmp183:
	pushq	$0
.Ltmp184:
	.cfi_adjust_cfa_offset 8
.LBB0_108:
	pushq	%rax
.Ltmp185:
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	jmp	.LBB0_140
.Ltmp186:
.LBB0_109:
	.cfi_def_cfa_offset 112
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp187:
	leaq	.L.str.25(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.14(%rip), %r8
.Ltmp188:
.LBB0_110:
	leaq	.L.str.4(%rip), %r9
.Ltmp189:
.LBB0_111:
	movl	$6, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
.Ltmp190:
.LBB0_112:
	vzeroupper
	callq	__tvm_set_raised_6
	addq	$16, %rsp
	.cfi_adjust_cfa_offset -16
	jmp	.LBB0_141
.Ltmp191:
.LBB0_113:
	subq	$8, %rsp
.Ltmp192:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp193:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.37(%rip), %rcx
	jmp	.LBB0_117
.Ltmp194:
.LBB0_114:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp195:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.14(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp196:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.38(%rip), %rcx
	jmp	.LBB0_117
.Ltmp197:
.LBB0_115:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp198:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.40(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp199:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.39(%rip), %rcx
	jmp	.LBB0_117
.Ltmp200:
.LBB0_116:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp201:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.40(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp202:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.41(%rip), %rcx
.Ltmp203:
.LBB0_117:
	leaq	.L.str.31(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_139
.Ltmp204:
.LBB0_118:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp205:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %r9
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp206:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.42(%rip), %rcx
	leaq	.L.str.31(%rip), %r8
	movl	$8, %esi
.Ltmp207:
	pushq	%r9
	.cfi_adjust_cfa_offset 8
	jmp	.LBB0_108
.Ltmp208:
.LBB0_119:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp209:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp210:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.43(%rip), %rcx
	jmp	.LBB0_124
.Ltmp211:
.LBB0_120:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp212:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.14(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp213:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.45(%rip), %rcx
	jmp	.LBB0_124
.Ltmp214:
.LBB0_121:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp215:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.14(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp216:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.46(%rip), %rcx
	jmp	.LBB0_124
.Ltmp217:
.LBB0_122:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp218:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.14(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp219:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.47(%rip), %rcx
	jmp	.LBB0_124
.Ltmp220:
.LBB0_123:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp221:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp222:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.48(%rip), %rcx
.Ltmp223:
.LBB0_124:
	leaq	.L.str.31(%rip), %r8
.Ltmp224:
.LBB0_125:
	leaq	.L.str.12(%rip), %r9
	jmp	.LBB0_139
.Ltmp225:
.LBB0_126:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp226:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp227:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.49(%rip), %rcx
	jmp	.LBB0_131
.Ltmp228:
.LBB0_127:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp229:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp230:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.50(%rip), %rcx
	jmp	.LBB0_131
.Ltmp231:
.LBB0_128:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp232:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp233:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.51(%rip), %rcx
	jmp	.LBB0_131
.Ltmp234:
.LBB0_129:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp235:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp236:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.52(%rip), %rcx
	jmp	.LBB0_131
.Ltmp237:
.LBB0_130:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp238:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp239:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.53(%rip), %rcx
.Ltmp240:
.LBB0_131:
	leaq	.L.str.31(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_139
.Ltmp241:
.LBB0_132:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp242:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp243:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.54(%rip), %rcx
	jmp	.LBB0_137
.Ltmp244:
.LBB0_133:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp245:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp246:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.55(%rip), %rcx
	jmp	.LBB0_137
.Ltmp247:
.LBB0_134:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp248:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.40(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp249:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.56(%rip), %rcx
	jmp	.LBB0_137
.Ltmp250:
.LBB0_135:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp251:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.40(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp252:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.57(%rip), %rcx
	jmp	.LBB0_137
.Ltmp253:
.LBB0_136:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp254:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.5(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp255:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.58(%rip), %rcx
.Ltmp256:
.LBB0_137:
	leaq	.L.str.31(%rip), %r8
.Ltmp257:
.LBB0_138:
	leaq	.L.str.14(%rip), %r9
.Ltmp258:
.LBB0_139:
	movl	$8, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	pushq	%r11
	.cfi_adjust_cfa_offset 8
.Ltmp259:
.LBB0_140:
	vzeroupper
	callq	__tvm_set_raised_12
	addq	$32, %rsp
	.cfi_adjust_cfa_offset -32
.Ltmp260:
.LBB0_141:
	movl	$-1, %eax
	addq	$56, %rsp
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
.Ltmp261:
.Lfunc_end0:
	.size	__tvm_ffi_fused_conv2d_add_relu, .Lfunc_end0-__tvm_ffi_fused_conv2d_add_relu
	.cfi_endproc

	.globl	__tvm_ffi_fused_matmul_add1_gelu
	.p2align	4
	.type	__tvm_ffi_fused_matmul_add1_gelu,@function
__tvm_ffi_fused_matmul_add1_gelu:
.Lfunc_begin1:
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	cmpl	$4, %edx
	jne	.LBB1_71
.Ltmp262:
	testq	%rsi, %rsi
	je	.LBB1_72
.Ltmp263:
	movl	(%rsi), %ecx
.Ltmp264:
	cmpl	$63, %ecx
	jg	.LBB1_5
.Ltmp265:
	cmpl	$7, %ecx
	ja	.LBB1_66
.Ltmp266:
	movl	$145, %eax
	btl	%ecx, %eax
	jae	.LBB1_66
.Ltmp267:
.LBB1_5:
	movq	8(%rsi), %rax
	xorl	%r8d, %r8d
	cmpl	$70, %ecx
	movl	$24, %ecx
.Ltmp268:
	cmoveq	%rcx, %r8
	movl	16(%rsi), %edx
.Ltmp269:
	cmpl	$63, %edx
	jg	.LBB1_8
.Ltmp270:
	cmpl	$7, %edx
	ja	.LBB1_67
.Ltmp271:
	movl	$145, %edi
.Ltmp272:
	btl	%edx, %edi
	jae	.LBB1_67
.Ltmp273:
.LBB1_8:
	movq	24(%rsi), %r9
	xorl	%r10d, %r10d
	cmpl	$70, %edx
	cmoveq	%rcx, %r10
	movl	32(%rsi), %ecx
.Ltmp274:
	cmpl	$63, %ecx
	jg	.LBB1_11
.Ltmp275:
	cmpl	$7, %ecx
	ja	.LBB1_68
.Ltmp276:
	movl	$145, %edx
.Ltmp277:
	btl	%ecx, %edx
	jae	.LBB1_68
.Ltmp278:
.LBB1_11:
	movq	40(%rsi), %r11
	xorl	%ebx, %ebx
	cmpl	$70, %ecx
	movl	$24, %ecx
.Ltmp279:
	cmoveq	%rcx, %rbx
	movl	48(%rsi), %edx
.Ltmp280:
	cmpl	$63, %edx
	jg	.LBB1_14
.Ltmp281:
	cmpl	$7, %edx
	ja	.LBB1_69
.Ltmp282:
	movl	$145, %edi
	btl	%edx, %edi
	jae	.LBB1_69
.Ltmp283:
.LBB1_14:
	xorl	%r14d, %r14d
	cmpl	$70, %edx
	cmoveq	%rcx, %r14
	testq	%rax, %rax
	je	.LBB1_66
.Ltmp284:
	cmpl	$2, 16(%rax,%r8)
	jne	.LBB1_73
.Ltmp285:
	cmpw	$1, 22(%rax,%r8)
	jne	.LBB1_74
.Ltmp286:
	cmpb	$32, 21(%rax,%r8)
	jne	.LBB1_74
.Ltmp287:
	cmpb	$2, 20(%rax,%r8)
	jne	.LBB1_74
.Ltmp288:
	cmpl	$1, 8(%rax,%r8)
	jne	.LBB1_75
.Ltmp289:
	testq	%r9, %r9
	je	.LBB1_67
.Ltmp290:
	cmpl	$2, 16(%r9,%r10)
	jne	.LBB1_76
.Ltmp291:
	cmpw	$1, 22(%r9,%r10)
	jne	.LBB1_77
.Ltmp292:
	cmpb	$32, 21(%r9,%r10)
	jne	.LBB1_77
.Ltmp293:
	cmpb	$2, 20(%r9,%r10)
	jne	.LBB1_77
.Ltmp294:
	cmpl	$1, 8(%r9,%r10)
	jne	.LBB1_78
.Ltmp295:
	testq	%r11, %r11
	je	.LBB1_68
.Ltmp296:
	cmpl	$1, 16(%r11,%rbx)
	jne	.LBB1_79
.Ltmp297:
	cmpw	$1, 22(%r11,%rbx)
	jne	.LBB1_80
.Ltmp298:
	cmpb	$32, 21(%r11,%rbx)
	jne	.LBB1_80
.Ltmp299:
	cmpb	$2, 20(%r11,%rbx)
	jne	.LBB1_80
.Ltmp300:
	cmpl	$1, 8(%r11,%rbx)
	jne	.LBB1_81
.Ltmp301:
	movq	56(%rsi), %r15
.Ltmp302:
	testq	%r15, %r15
	je	.LBB1_69
.Ltmp303:
	cmpl	$2, 16(%r15,%r14)
	jne	.LBB1_82
.Ltmp304:
	cmpw	$1, 22(%r15,%r14)
	jne	.LBB1_83
.Ltmp305:
	cmpb	$32, 21(%r15,%r14)
	jne	.LBB1_83
.Ltmp306:
	cmpb	$2, 20(%r15,%r14)
	jne	.LBB1_83
.Ltmp307:
	cmpl	$1, 8(%r15,%r14)
	jne	.LBB1_84
.Ltmp308:
	movq	24(%rax,%r8), %rcx
.Ltmp309:
	movq	%rcx, 24(%rsp)
	movq	32(%rax,%r8), %rcx
.Ltmp310:
	movl	12(%rax,%r8), %r12d
.Ltmp311:
	movq	(%rax,%r8), %rdi
.Ltmp312:
	movq	24(%r9,%r10), %rdx
.Ltmp313:
	movq	%rdx, 16(%rsp)
	movq	32(%r9,%r10), %rdx
.Ltmp314:
	movq	(%r9,%r10), %rsi
.Ltmp315:
	movq	%rsi, 48(%rsp)
	movq	24(%r11,%rbx), %rsi
.Ltmp316:
	movq	%rsi, 8(%rsp)
	movq	32(%r11,%rbx), %r13
.Ltmp317:
	movq	(%r11,%rbx), %rbp
.Ltmp318:
	movq	%rbp, 40(%rsp)
	movq	24(%r15,%r14), %rsi
.Ltmp319:
	movq	%rsi, (%rsp)
	movq	32(%r15,%r14), %rsi
.Ltmp320:
	movq	(%r15,%r14), %rbp
.Ltmp321:
	movq	%rbp, 32(%rsp)
.Ltmp322:
	testq	%rcx, %rcx
	je	.LBB1_40
.Ltmp323:
	cmpq	$1, 8(%rcx)
	jne	.LBB1_85
.Ltmp324:
.LBB1_40:
	testq	%rdi, %rdi
	je	.LBB1_86
.Ltmp325:
	testq	%rdx, %rdx
	je	.LBB1_44
.Ltmp326:
	cmpq	$4, (%rdx)
	jne	.LBB1_88
.Ltmp327:
	cmpq	$1, 8(%rdx)
	jne	.LBB1_88
.Ltmp328:
.LBB1_44:
	cmpl	12(%r9,%r10), %r12d
	jne	.LBB1_87
.Ltmp329:
	movq	48(%rsp), %rbp
	testq	%rbp, %rbp
	je	.LBB1_89
.Ltmp330:
	testq	%r13, %r13
	je	.LBB1_48
.Ltmp331:
	cmpq	$1, (%r13)
	jne	.LBB1_90
.Ltmp332:
.LBB1_48:
	cmpl	12(%r11,%rbx), %r12d
	jne	.LBB1_91
.Ltmp333:
	movq	40(%rsp), %rdx
.Ltmp334:
	testq	%rdx, %rdx
	je	.LBB1_92
.Ltmp335:
	testq	%rsi, %rsi
	je	.LBB1_52
.Ltmp336:
	cmpq	$1, 8(%rsi)
	jne	.LBB1_93
.Ltmp337:
.LBB1_52:
	cmpl	12(%r15,%r14), %r12d
	jne	.LBB1_96
.Ltmp338:
	movq	32(%rsp), %rcx
.Ltmp339:
	testq	%rcx, %rcx
	movq	24(%rsp), %rsi
.Ltmp340:
	je	.LBB1_97
.Ltmp341:
	cmpq	$1, (%rsi)
	jne	.LBB1_101
.Ltmp342:
	cmpq	$8, 8(%rsi)
	jne	.LBB1_102
.Ltmp343:
	cmpq	$0, 40(%rax,%r8)
	jne	.LBB1_104
.Ltmp344:
	movq	16(%rsp), %rax
	cmpq	$8, (%rax)
	jne	.LBB1_105
.Ltmp345:
	cmpq	$4, 8(%rax)
	jne	.LBB1_106
.Ltmp346:
	cmpq	$0, 40(%r9,%r10)
	jne	.LBB1_107
.Ltmp347:
	movq	8(%rsp), %rax
	cmpq	$4, (%rax)
	jne	.LBB1_110
.Ltmp348:
	cmpq	$0, 40(%r11,%rbx)
	jne	.LBB1_111
.Ltmp349:
	movq	(%rsp), %rax
	cmpq	$1, (%rax)
	jne	.LBB1_113
.Ltmp350:
	cmpq	$4, 8(%rax)
	jne	.LBB1_114
.Ltmp351:
	cmpq	$0, 40(%r15,%r14)
	jne	.LBB1_115
.Ltmp352:
	movq	%rbp, %rsi
	addq	$56, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
.Ltmp353:
	.cfi_def_cfa_offset 40
	popq	%r13
.Ltmp354:
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	fused_matmul_add1_gelu_compute_
.Ltmp355:
.LBB1_66:
	.cfi_def_cfa_offset 112
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.9(%rip), %rcx
	jmp	.LBB1_70
.Ltmp356:
.LBB1_67:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.12(%rip), %rcx
	jmp	.LBB1_70
.Ltmp357:
.LBB1_68:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.13(%rip), %rcx
	jmp	.LBB1_70
.Ltmp358:
.LBB1_69:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
.Ltmp359:
	leaq	.L.str.14(%rip), %rcx
.Ltmp360:
.LBB1_70:
	leaq	.L.str.4(%rip), %r8
	leaq	.L.str.59(%rip), %r9
	jmp	.LBB1_99
.Ltmp361:
.LBB1_71:
	leaq	.L.str.6(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str(%rip), %rdi
.Ltmp362:
	leaq	.L.str.1(%rip), %rdx
.Ltmp363:
	leaq	.L.str.2(%rip), %rcx
.Ltmp364:
	leaq	.L.str.3(%rip), %r8
	jmp	.LBB1_98
.Ltmp365:
.LBB1_72:
	subq	$16, %rsp
	.cfi_adjust_cfa_offset 16
	vxorps	%xmm0, %xmm0, %xmm0
	vmovups	%xmm0, (%rsp)
	leaq	.L.str(%rip), %rdi
.Ltmp366:
	leaq	.L.str.7(%rip), %rdx
.Ltmp367:
	leaq	.L.str.4(%rip), %rcx
.Ltmp368:
	leaq	.L.str.59(%rip), %r8
	leaq	.L.str.6(%rip), %r9
	movl	$4, %esi
.Ltmp369:
	jmp	.LBB1_100
.Ltmp370:
.LBB1_73:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp371:
	leaq	.L.str.60(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB1_118
.Ltmp372:
.LBB1_74:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp373:
	leaq	.L.str.60(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB1_118
.Ltmp374:
.LBB1_75:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp375:
	leaq	.L.str.60(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB1_118
.Ltmp376:
.LBB1_76:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp377:
	leaq	.L.str.61(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	jmp	.LBB1_109
.Ltmp378:
.LBB1_77:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp379:
	leaq	.L.str.61(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	jmp	.LBB1_109
.Ltmp380:
.LBB1_78:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp381:
	leaq	.L.str.61(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	jmp	.LBB1_109
.Ltmp382:
.LBB1_79:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp383:
	leaq	.L.str.62(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB1_118
.Ltmp384:
.LBB1_80:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp385:
	leaq	.L.str.62(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB1_118
.Ltmp386:
.LBB1_81:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp387:
	leaq	.L.str.62(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB1_118
.Ltmp388:
.LBB1_82:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp389:
	leaq	.L.str.63(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	jmp	.LBB1_117
.Ltmp390:
.LBB1_83:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp391:
	leaq	.L.str.63(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	jmp	.LBB1_117
.Ltmp392:
.LBB1_84:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp393:
	leaq	.L.str.63(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	jmp	.LBB1_117
.Ltmp394:
.LBB1_85:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp395:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp396:
	leaq	.L.str.16(%rip), %rdx
.Ltmp397:
	leaq	.L.str.60(%rip), %rcx
.Ltmp398:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB1_94
.Ltmp399:
.LBB1_86:
	.cfi_def_cfa_offset 112
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp400:
	leaq	.L.str.60(%rip), %rdx
.Ltmp401:
	leaq	.L.str.28(%rip), %rcx
.Ltmp402:
	leaq	.L.str.9(%rip), %r8
	jmp	.LBB1_98
.Ltmp403:
.LBB1_87:
	subq	$8, %rsp
.Ltmp404:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.65(%rip), %rax
	leaq	.L.str.32(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp405:
	leaq	.L.str.16(%rip), %rdx
.Ltmp406:
	leaq	.L.str.64(%rip), %rcx
.Ltmp407:
	jmp	.LBB1_108
.Ltmp408:
.LBB1_88:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp409:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp410:
	leaq	.L.str.16(%rip), %rdx
.Ltmp411:
	leaq	.L.str.61(%rip), %rcx
.Ltmp412:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.12(%rip), %r9
	jmp	.LBB1_94
.Ltmp413:
.LBB1_89:
	.cfi_def_cfa_offset 112
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp414:
	leaq	.L.str.61(%rip), %rdx
.Ltmp415:
	leaq	.L.str.28(%rip), %rcx
.Ltmp416:
	leaq	.L.str.12(%rip), %r8
	jmp	.LBB1_98
.Ltmp417:
.LBB1_90:
	subq	$8, %rsp
.Ltmp418:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp419:
	leaq	.L.str.16(%rip), %rdx
.Ltmp420:
	leaq	.L.str.62(%rip), %rcx
.Ltmp421:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB1_94
.Ltmp422:
.LBB1_91:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp423:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.65(%rip), %rax
	leaq	.L.str.32(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp424:
	leaq	.L.str.16(%rip), %rdx
.Ltmp425:
	leaq	.L.str.66(%rip), %rcx
.Ltmp426:
	jmp	.LBB1_112
.Ltmp427:
.LBB1_92:
	.cfi_def_cfa_offset 112
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp428:
	leaq	.L.str.62(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
.Ltmp429:
	leaq	.L.str.13(%rip), %r8
	jmp	.LBB1_98
.Ltmp430:
.LBB1_93:
	subq	$8, %rsp
.Ltmp431:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp432:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.63(%rip), %rcx
.Ltmp433:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.14(%rip), %r9
.Ltmp434:
.LBB1_94:
	movl	$7, %esi
.Ltmp435:
	pushq	$0
.Ltmp436:
	.cfi_adjust_cfa_offset 8
.LBB1_95:
	pushq	%rax
.Ltmp437:
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	jmp	.LBB1_119
.Ltmp438:
.LBB1_96:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp439:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.65(%rip), %rax
	leaq	.L.str.32(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp440:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.67(%rip), %rcx
.Ltmp441:
	jmp	.LBB1_116
.Ltmp442:
.LBB1_97:
	.cfi_def_cfa_offset 112
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp443:
	leaq	.L.str.63(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.14(%rip), %r8
.Ltmp444:
.LBB1_98:
	leaq	.L.str.4(%rip), %r9
.Ltmp445:
.LBB1_99:
	movl	$6, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
.Ltmp446:
.LBB1_100:
	callq	__tvm_set_raised_6
	addq	$16, %rsp
	.cfi_adjust_cfa_offset -16
	jmp	.LBB1_120
.Ltmp447:
.LBB1_101:
	subq	$8, %rsp
.Ltmp448:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp449:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.68(%rip), %rcx
	jmp	.LBB1_103
.Ltmp450:
.LBB1_102:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp451:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp452:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.69(%rip), %rcx
.Ltmp453:
.LBB1_103:
	leaq	.L.str.31(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB1_118
.Ltmp454:
.LBB1_104:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp455:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %r9
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.59(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp456:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.70(%rip), %rcx
	leaq	.L.str.31(%rip), %r8
	movl	$8, %esi
	pushq	%r9
	.cfi_adjust_cfa_offset 8
	jmp	.LBB1_95
.Ltmp457:
.LBB1_105:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp458:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp459:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.71(%rip), %rcx
	jmp	.LBB1_108
.Ltmp460:
.LBB1_106:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp461:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp462:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.72(%rip), %rcx
	jmp	.LBB1_108
.Ltmp463:
.LBB1_107:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp464:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp465:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.73(%rip), %rcx
.Ltmp466:
.LBB1_108:
	leaq	.L.str.31(%rip), %r8
.Ltmp467:
.LBB1_109:
	leaq	.L.str.12(%rip), %r9
	jmp	.LBB1_118
.Ltmp468:
.LBB1_110:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp469:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp470:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.74(%rip), %rcx
	jmp	.LBB1_112
.Ltmp471:
.LBB1_111:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp472:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp473:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.75(%rip), %rcx
.Ltmp474:
.LBB1_112:
	leaq	.L.str.31(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB1_118
.Ltmp475:
.LBB1_113:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp476:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp477:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.76(%rip), %rcx
	jmp	.LBB1_116
.Ltmp478:
.LBB1_114:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp479:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp480:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.77(%rip), %rcx
	jmp	.LBB1_116
.Ltmp481:
.LBB1_115:
	.cfi_def_cfa_offset 112
	subq	$8, %rsp
.Ltmp482:
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.59(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
.Ltmp483:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.78(%rip), %rcx
.Ltmp484:
.LBB1_116:
	leaq	.L.str.31(%rip), %r8
.Ltmp485:
.LBB1_117:
	leaq	.L.str.14(%rip), %r9
.Ltmp486:
.LBB1_118:
	movl	$8, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	pushq	%r11
	.cfi_adjust_cfa_offset 8
.Ltmp487:
.LBB1_119:
	callq	__tvm_set_raised_12
	addq	$32, %rsp
	.cfi_adjust_cfa_offset -32
.Ltmp488:
.LBB1_120:
	movl	$-1, %eax
	addq	$56, %rsp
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
.Ltmp489:
.Lfunc_end1:
	.size	__tvm_ffi_fused_matmul_add1_gelu, .Lfunc_end1-__tvm_ffi_fused_matmul_add1_gelu
	.cfi_endproc

	.globl	__tvm_ffi_mean
	.p2align	4
	.type	__tvm_ffi_mean,@function
__tvm_ffi_mean:
.Lfunc_begin2:
	.loc	1 0 0
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	cmpl	$2, %edx
	jne	.LBB2_1
.Ltmp490:
	testq	%rsi, %rsi
	je	.LBB2_6
.Ltmp491:
	movl	(%rsi), %edx
.Ltmp492:
	cmpl	$63, %edx
	jg	.LBB2_12
.Ltmp493:
	cmpl	$7, %edx
	ja	.LBB2_10
.Ltmp494:
	movl	$145, %eax
	btl	%edx, %eax
	jae	.LBB2_10
.Ltmp495:
.LBB2_12:
	movq	8(%rsi), %rax
	xorl	%ecx, %ecx
.Ltmp496:
	cmpl	$70, %edx
	movl	$24, %edi
.Ltmp497:
	cmoveq	%rdi, %rcx
	movl	16(%rsi), %r8d
.Ltmp498:
	cmpl	$63, %r8d
	jg	.LBB2_16
.Ltmp499:
	cmpl	$7, %r8d
	ja	.LBB2_15
.Ltmp500:
	movl	$145, %edx
.Ltmp501:
	btl	%r8d, %edx
	jae	.LBB2_15
.Ltmp502:
.LBB2_16:
	xorl	%edx, %edx
	cmpl	$70, %r8d
	cmoveq	%rdi, %rdx
	testq	%rax, %rax
	je	.LBB2_10
.Ltmp503:
	cmpl	$4, 16(%rax,%rcx)
	jne	.LBB2_18
.Ltmp504:
	cmpw	$1, 22(%rax,%rcx)
	jne	.LBB2_22
.Ltmp505:
	cmpb	$32, 21(%rax,%rcx)
	jne	.LBB2_22
.Ltmp506:
	cmpb	$2, 20(%rax,%rcx)
	jne	.LBB2_22
.Ltmp507:
	cmpl	$1, 8(%rax,%rcx)
	jne	.LBB2_24
.Ltmp508:
	movq	24(%rsi), %r8
.Ltmp509:
	testq	%r8, %r8
	je	.LBB2_15
.Ltmp510:
	cmpl	$2, 16(%r8,%rdx)
	jne	.LBB2_27
.Ltmp511:
	cmpw	$1, 22(%r8,%rdx)
	jne	.LBB2_31
.Ltmp512:
	cmpb	$32, 21(%r8,%rdx)
	jne	.LBB2_31
.Ltmp513:
	cmpb	$2, 20(%r8,%rdx)
	jne	.LBB2_31
.Ltmp514:
	cmpl	$1, 8(%r8,%rdx)
	jne	.LBB2_33
.Ltmp515:
	movq	24(%rax,%rcx), %r10
.Ltmp516:
	movq	32(%rax,%rcx), %r14
.Ltmp517:
	movl	12(%rax,%rcx), %r11d
.Ltmp518:
	movq	(%rax,%rcx), %rdi
.Ltmp519:
	movq	24(%r8,%rdx), %r9
.Ltmp520:
	movq	32(%r8,%rdx), %rbx
.Ltmp521:
	movq	(%r8,%rdx), %rsi
.Ltmp522:
	testq	%r14, %r14
	je	.LBB2_38
.Ltmp523:
	cmpq	$256, 8(%r14)
	jne	.LBB2_40
.Ltmp524:
	cmpq	$16, 16(%r14)
	jne	.LBB2_40
.Ltmp525:
	cmpq	$1, 24(%r14)
	jne	.LBB2_40
.Ltmp526:
.LBB2_38:
	testq	%rdi, %rdi
	je	.LBB2_39
.Ltmp527:
	testq	%rbx, %rbx
	je	.LBB2_47
.Ltmp528:
	cmpq	$1, 8(%rbx)
	jne	.LBB2_74
.Ltmp529:
.LBB2_47:
	cmpl	12(%r8,%rdx), %r11d
	jne	.LBB2_48
.Ltmp530:
	testq	%rsi, %rsi
	je	.LBB2_53
.Ltmp531:
	cmpq	$1, (%r10)
	jne	.LBB2_55
.Ltmp532:
	cmpq	$8, 8(%r10)
	jne	.LBB2_59
.Ltmp533:
	cmpq	$16, 16(%r10)
	jne	.LBB2_61
.Ltmp534:
	cmpq	$16, 24(%r10)
	jne	.LBB2_63
.Ltmp535:
	cmpq	$0, 40(%rax,%rcx)
	jne	.LBB2_65
.Ltmp536:
	cmpq	$1, (%r9)
	jne	.LBB2_68
.Ltmp537:
	cmpq	$8, 8(%r9)
	jne	.LBB2_70
.Ltmp538:
	cmpq	$0, 40(%r8,%rdx)
	jne	.LBB2_72
.Ltmp539:
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
.Ltmp540:
	.cfi_def_cfa_offset 16
	popq	%r14
.Ltmp541:
	.cfi_def_cfa_offset 8
	jmp	mean_compute_
.Ltmp542:
.LBB2_10:
	.cfi_def_cfa_offset 32
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.9(%rip), %rcx
	jmp	.LBB2_11
.Ltmp543:
.LBB2_15:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.12(%rip), %rcx
.Ltmp544:
.LBB2_11:
	leaq	.L.str.4(%rip), %r8
	leaq	.L.str.80(%rip), %r9
	jmp	.LBB2_3
.Ltmp545:
.LBB2_1:
	leaq	.L.str.6(%rip), %rax
	leaq	.L.str.80(%rip), %r10
	leaq	.L.str(%rip), %rdi
.Ltmp546:
	leaq	.L.str.1(%rip), %rdx
.Ltmp547:
	leaq	.L.str.13(%rip), %rcx
.Ltmp548:
	leaq	.L.str.3(%rip), %r8
	jmp	.LBB2_2
.Ltmp549:
.LBB2_6:
	subq	$16, %rsp
	.cfi_adjust_cfa_offset 16
	vxorps	%xmm0, %xmm0, %xmm0
	vmovups	%xmm0, (%rsp)
	leaq	.L.str(%rip), %rdi
.Ltmp550:
	leaq	.L.str.7(%rip), %rdx
.Ltmp551:
	leaq	.L.str.4(%rip), %rcx
.Ltmp552:
	leaq	.L.str.80(%rip), %r8
	leaq	.L.str.6(%rip), %r9
	movl	$4, %esi
.Ltmp553:
	jmp	.LBB2_4
.Ltmp554:
.LBB2_18:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.80(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.81(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
.Ltmp555:
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB2_51
.Ltmp556:
.LBB2_22:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.80(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.81(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
.Ltmp557:
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB2_51
.Ltmp558:
.LBB2_24:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.80(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.81(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
.Ltmp559:
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB2_51
.Ltmp560:
.LBB2_27:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.80(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.82(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	jmp	.LBB2_50
.Ltmp561:
.LBB2_31:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.80(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.82(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	jmp	.LBB2_50
.Ltmp562:
.LBB2_33:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.80(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.82(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	jmp	.LBB2_50
.Ltmp563:
.LBB2_39:
	.cfi_def_cfa_offset 32
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.80(%rip), %r10
.Ltmp564:
	leaq	.L.str.15(%rip), %rdi
.Ltmp565:
	leaq	.L.str.81(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.9(%rip), %r8
	jmp	.LBB2_2
.Ltmp566:
.LBB2_40:
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.80(%rip), %r10
.Ltmp567:
	leaq	.L.str.15(%rip), %rdi
.Ltmp568:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.81(%rip), %rcx
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.9(%rip), %r9
.Ltmp569:
	jmp	.LBB2_41
.Ltmp570:
.LBB2_74:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.80(%rip), %r10
.Ltmp571:
	leaq	.L.str.15(%rip), %rdi
.Ltmp572:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.82(%rip), %rcx
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.12(%rip), %r9
.Ltmp573:
.LBB2_41:
	movl	$7, %esi
.Ltmp574:
	pushq	$0
	.cfi_adjust_cfa_offset 8
	jmp	.LBB2_42
.Ltmp575:
.LBB2_48:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.84(%rip), %rax
	leaq	.L.str.32(%rip), %r10
.Ltmp576:
	leaq	.L.str.80(%rip), %r11
.Ltmp577:
	leaq	.L.str.15(%rip), %rdi
.Ltmp578:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.83(%rip), %rcx
	jmp	.LBB2_49
.Ltmp579:
.LBB2_53:
	.cfi_def_cfa_offset 32
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.80(%rip), %r10
.Ltmp580:
	leaq	.L.str.15(%rip), %rdi
.Ltmp581:
	leaq	.L.str.82(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.12(%rip), %r8
.Ltmp582:
.LBB2_2:
	leaq	.L.str.4(%rip), %r9
.Ltmp583:
.LBB2_3:
	movl	$6, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
.Ltmp584:
.LBB2_4:
	callq	__tvm_set_raised_6
	addq	$16, %rsp
	.cfi_adjust_cfa_offset -16
	jmp	.LBB2_44
.Ltmp585:
.LBB2_55:
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp586:
	leaq	.L.str.80(%rip), %r11
.Ltmp587:
	leaq	.L.str.15(%rip), %rdi
.Ltmp588:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.85(%rip), %rcx
	jmp	.LBB2_56
.Ltmp589:
.LBB2_59:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp590:
	leaq	.L.str.80(%rip), %r11
.Ltmp591:
	leaq	.L.str.15(%rip), %rdi
.Ltmp592:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.86(%rip), %rcx
	jmp	.LBB2_56
.Ltmp593:
.LBB2_61:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.40(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp594:
	leaq	.L.str.80(%rip), %r11
.Ltmp595:
	leaq	.L.str.15(%rip), %rdi
.Ltmp596:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.87(%rip), %rcx
	jmp	.LBB2_56
.Ltmp597:
.LBB2_63:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.40(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp598:
	leaq	.L.str.80(%rip), %r11
.Ltmp599:
	leaq	.L.str.15(%rip), %rdi
.Ltmp600:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.88(%rip), %rcx
.Ltmp601:
.LBB2_56:
	leaq	.L.str.31(%rip), %r8
	leaq	.L.str.9(%rip), %r9
.Ltmp602:
	jmp	.LBB2_51
.Ltmp603:
.LBB2_65:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %r9
.Ltmp604:
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.80(%rip), %r10
.Ltmp605:
	leaq	.L.str.15(%rip), %rdi
.Ltmp606:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.89(%rip), %rcx
	jmp	.LBB2_66
.Ltmp607:
.LBB2_68:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %r9
.Ltmp608:
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.80(%rip), %r10
.Ltmp609:
	leaq	.L.str.15(%rip), %rdi
.Ltmp610:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.90(%rip), %rcx
.Ltmp611:
.LBB2_66:
	leaq	.L.str.31(%rip), %r8
	movl	$8, %esi
.Ltmp612:
	pushq	%r9
	.cfi_adjust_cfa_offset 8
.Ltmp613:
.LBB2_42:
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	jmp	.LBB2_43
.Ltmp614:
.LBB2_70:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp615:
	leaq	.L.str.80(%rip), %r11
.Ltmp616:
	leaq	.L.str.15(%rip), %rdi
.Ltmp617:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.91(%rip), %rcx
	jmp	.LBB2_49
.Ltmp618:
.LBB2_72:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp619:
	leaq	.L.str.80(%rip), %r11
.Ltmp620:
	leaq	.L.str.15(%rip), %rdi
.Ltmp621:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.92(%rip), %rcx
.Ltmp622:
.LBB2_49:
	leaq	.L.str.31(%rip), %r8
.Ltmp623:
.LBB2_50:
	leaq	.L.str.12(%rip), %r9
.Ltmp624:
.LBB2_51:
	movl	$8, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	pushq	%r11
	.cfi_adjust_cfa_offset 8
.Ltmp625:
.LBB2_43:
	callq	__tvm_set_raised_12
	addq	$32, %rsp
	.cfi_adjust_cfa_offset -32
.Ltmp626:
.LBB2_44:
	movl	$-1, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Ltmp627:
.Lfunc_end2:
	.size	__tvm_ffi_mean, .Lfunc_end2-__tvm_ffi_mean
	.cfi_endproc

	.globl	__tvm_ffi_reshape
	.p2align	4
	.type	__tvm_ffi_reshape,@function
__tvm_ffi_reshape:
.Lfunc_begin3:
	.loc	1 0 0
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	cmpl	$2, %edx
	jne	.LBB3_38
.Ltmp628:
	testq	%rsi, %rsi
	je	.LBB3_39
.Ltmp629:
	movl	(%rsi), %ecx
.Ltmp630:
	cmpl	$63, %ecx
	jg	.LBB3_5
.Ltmp631:
	cmpl	$7, %ecx
	ja	.LBB3_35
.Ltmp632:
	movl	$145, %eax
	btl	%ecx, %eax
	jae	.LBB3_35
.Ltmp633:
.LBB3_5:
	movq	8(%rsi), %rax
	xorl	%edx, %edx
.Ltmp634:
	cmpl	$70, %ecx
	movl	$24, %edi
.Ltmp635:
	cmoveq	%rdi, %rdx
	movl	16(%rsi), %r8d
.Ltmp636:
	cmpl	$63, %r8d
	jg	.LBB3_8
.Ltmp637:
	cmpl	$7, %r8d
	ja	.LBB3_36
.Ltmp638:
	movl	$145, %ecx
.Ltmp639:
	btl	%r8d, %ecx
	jae	.LBB3_36
.Ltmp640:
.LBB3_8:
	xorl	%ecx, %ecx
	cmpl	$70, %r8d
	cmoveq	%rdi, %rcx
	testq	%rax, %rax
	je	.LBB3_35
.Ltmp641:
	cmpl	$1, 16(%rax,%rdx)
	jne	.LBB3_40
.Ltmp642:
	cmpw	$1, 22(%rax,%rdx)
	jne	.LBB3_41
.Ltmp643:
	cmpb	$32, 21(%rax,%rdx)
	jne	.LBB3_41
.Ltmp644:
	cmpb	$2, 20(%rax,%rdx)
	jne	.LBB3_41
.Ltmp645:
	cmpl	$1, 8(%rax,%rdx)
	jne	.LBB3_42
.Ltmp646:
	movq	24(%rsi), %r8
.Ltmp647:
	testq	%r8, %r8
	je	.LBB3_36
.Ltmp648:
	cmpl	$4, 16(%r8,%rcx)
	jne	.LBB3_43
.Ltmp649:
	cmpw	$1, 22(%r8,%rcx)
	jne	.LBB3_44
.Ltmp650:
	cmpb	$32, 21(%r8,%rcx)
	jne	.LBB3_44
.Ltmp651:
	cmpb	$2, 20(%r8,%rcx)
	jne	.LBB3_44
.Ltmp652:
	cmpl	$1, 8(%r8,%rcx)
	jne	.LBB3_45
.Ltmp653:
	movq	24(%rax,%rdx), %r10
.Ltmp654:
	movq	32(%rax,%rdx), %r14
.Ltmp655:
	movl	12(%rax,%rdx), %r11d
.Ltmp656:
	movq	(%rax,%rdx), %rdi
.Ltmp657:
	movq	24(%r8,%rcx), %r9
.Ltmp658:
	movq	32(%r8,%rcx), %rbx
.Ltmp659:
	movq	(%r8,%rcx), %rsi
.Ltmp660:
	testq	%r14, %r14
	je	.LBB3_22
.Ltmp661:
	cmpq	$1, (%r14)
	jne	.LBB3_46
.Ltmp662:
.LBB3_22:
	testq	%rdi, %rdi
	je	.LBB3_47
.Ltmp663:
	testq	%rbx, %rbx
	je	.LBB3_25
.Ltmp664:
	cmpq	$1, 8(%rbx)
	jne	.LBB3_48
.Ltmp665:
.LBB3_25:
	cmpl	12(%r8,%rcx), %r11d
	jne	.LBB3_50
.Ltmp666:
	testq	%rsi, %rsi
	je	.LBB3_51
.Ltmp667:
	cmpq	$8, (%r10)
	jne	.LBB3_56
.Ltmp668:
	cmpq	$0, 40(%rax,%rdx)
	jne	.LBB3_58
.Ltmp669:
	cmpq	$1, (%r9)
	jne	.LBB3_59
.Ltmp670:
	cmpq	$8, 8(%r9)
	jne	.LBB3_60
.Ltmp671:
	cmpq	$1, 16(%r9)
	jne	.LBB3_61
.Ltmp672:
	cmpq	$1, 24(%r9)
	jne	.LBB3_62
.Ltmp673:
	cmpq	$0, 40(%r8,%rcx)
	jne	.LBB3_65
.Ltmp674:
	callq	reshape_compute_
.Ltmp675:
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
.Ltmp676:
	.cfi_def_cfa_offset 16
	popq	%r14
.Ltmp677:
	.cfi_def_cfa_offset 8
	retq
.Ltmp678:
.LBB3_35:
	.cfi_def_cfa_offset 32
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.9(%rip), %rcx
	jmp	.LBB3_37
.Ltmp679:
.LBB3_36:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.12(%rip), %rcx
.Ltmp680:
.LBB3_37:
	leaq	.L.str.4(%rip), %r8
	leaq	.L.str.94(%rip), %r9
	jmp	.LBB3_53
.Ltmp681:
.LBB3_38:
	leaq	.L.str.6(%rip), %rax
	leaq	.L.str.94(%rip), %r10
	leaq	.L.str(%rip), %rdi
.Ltmp682:
	leaq	.L.str.1(%rip), %rdx
.Ltmp683:
	leaq	.L.str.13(%rip), %rcx
.Ltmp684:
	leaq	.L.str.3(%rip), %r8
	jmp	.LBB3_52
.Ltmp685:
.LBB3_39:
	subq	$16, %rsp
	.cfi_adjust_cfa_offset 16
	vxorps	%xmm0, %xmm0, %xmm0
	vmovups	%xmm0, (%rsp)
	leaq	.L.str(%rip), %rdi
.Ltmp686:
	leaq	.L.str.7(%rip), %rdx
.Ltmp687:
	leaq	.L.str.4(%rip), %rcx
.Ltmp688:
	leaq	.L.str.94(%rip), %r8
	leaq	.L.str.6(%rip), %r9
	movl	$4, %esi
.Ltmp689:
	jmp	.LBB3_54
.Ltmp690:
.LBB3_40:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.94(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.95(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
.Ltmp691:
	jmp	.LBB3_57
.Ltmp692:
.LBB3_41:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.94(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.95(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
.Ltmp693:
	jmp	.LBB3_57
.Ltmp694:
.LBB3_42:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.94(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.95(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
.Ltmp695:
	jmp	.LBB3_57
.Ltmp696:
.LBB3_43:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.94(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.96(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	jmp	.LBB3_67
.Ltmp697:
.LBB3_44:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.94(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.96(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	jmp	.LBB3_67
.Ltmp698:
.LBB3_45:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.94(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.96(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	jmp	.LBB3_67
.Ltmp699:
.LBB3_46:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.94(%rip), %r10
.Ltmp700:
	leaq	.L.str.15(%rip), %rdi
.Ltmp701:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.95(%rip), %rcx
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.9(%rip), %r9
.Ltmp702:
	jmp	.LBB3_49
.Ltmp703:
.LBB3_47:
	.cfi_def_cfa_offset 32
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.94(%rip), %r10
.Ltmp704:
	leaq	.L.str.15(%rip), %rdi
.Ltmp705:
	leaq	.L.str.95(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.9(%rip), %r8
	jmp	.LBB3_52
.Ltmp706:
.LBB3_48:
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.94(%rip), %r10
.Ltmp707:
	leaq	.L.str.15(%rip), %rdi
.Ltmp708:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.96(%rip), %rcx
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.12(%rip), %r9
.Ltmp709:
.LBB3_49:
	movl	$7, %esi
.Ltmp710:
	pushq	$0
	.cfi_adjust_cfa_offset 8
	jmp	.LBB3_64
.Ltmp711:
.LBB3_50:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.98(%rip), %rax
	leaq	.L.str.32(%rip), %r10
.Ltmp712:
	leaq	.L.str.94(%rip), %r11
.Ltmp713:
	leaq	.L.str.15(%rip), %rdi
.Ltmp714:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.97(%rip), %rcx
	jmp	.LBB3_66
.Ltmp715:
.LBB3_51:
	.cfi_def_cfa_offset 32
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.94(%rip), %r10
.Ltmp716:
	leaq	.L.str.15(%rip), %rdi
.Ltmp717:
	leaq	.L.str.96(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.12(%rip), %r8
.Ltmp718:
.LBB3_52:
	leaq	.L.str.4(%rip), %r9
.Ltmp719:
.LBB3_53:
	movl	$6, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
.Ltmp720:
.LBB3_54:
	callq	__tvm_set_raised_6
	addq	$16, %rsp
	.cfi_adjust_cfa_offset -16
	jmp	.LBB3_55
.Ltmp721:
.LBB3_56:
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp722:
	leaq	.L.str.94(%rip), %r11
.Ltmp723:
	leaq	.L.str.15(%rip), %rdi
.Ltmp724:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.99(%rip), %rcx
	leaq	.L.str.31(%rip), %r8
.Ltmp725:
.LBB3_57:
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB3_68
.Ltmp726:
.LBB3_58:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %r9
.Ltmp727:
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.94(%rip), %r10
.Ltmp728:
	leaq	.L.str.15(%rip), %rdi
.Ltmp729:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.100(%rip), %rcx
	jmp	.LBB3_63
.Ltmp730:
.LBB3_59:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %r9
.Ltmp731:
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.94(%rip), %r10
.Ltmp732:
	leaq	.L.str.15(%rip), %rdi
.Ltmp733:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.101(%rip), %rcx
	jmp	.LBB3_63
.Ltmp734:
.LBB3_60:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp735:
	leaq	.L.str.94(%rip), %r11
.Ltmp736:
	leaq	.L.str.15(%rip), %rdi
.Ltmp737:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.102(%rip), %rcx
	jmp	.LBB3_66
.Ltmp738:
.LBB3_61:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %r9
.Ltmp739:
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.94(%rip), %r10
.Ltmp740:
	leaq	.L.str.15(%rip), %rdi
.Ltmp741:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.103(%rip), %rcx
	jmp	.LBB3_63
.Ltmp742:
.LBB3_62:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.12(%rip), %r9
.Ltmp743:
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.94(%rip), %r10
.Ltmp744:
	leaq	.L.str.15(%rip), %rdi
.Ltmp745:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.104(%rip), %rcx
.Ltmp746:
.LBB3_63:
	leaq	.L.str.31(%rip), %r8
	movl	$8, %esi
.Ltmp747:
	pushq	%r9
	.cfi_adjust_cfa_offset 8
.Ltmp748:
.LBB3_64:
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	jmp	.LBB3_69
.Ltmp749:
.LBB3_65:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp750:
	leaq	.L.str.94(%rip), %r11
.Ltmp751:
	leaq	.L.str.15(%rip), %rdi
.Ltmp752:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.105(%rip), %rcx
.Ltmp753:
.LBB3_66:
	leaq	.L.str.31(%rip), %r8
.Ltmp754:
.LBB3_67:
	leaq	.L.str.12(%rip), %r9
.Ltmp755:
.LBB3_68:
	movl	$8, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	pushq	%r11
	.cfi_adjust_cfa_offset 8
.Ltmp756:
.LBB3_69:
	callq	__tvm_set_raised_12
	addq	$32, %rsp
	.cfi_adjust_cfa_offset -32
.Ltmp757:
.LBB3_55:
	movl	$-1, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Ltmp758:
.Lfunc_end3:
	.size	__tvm_ffi_reshape, .Lfunc_end3-__tvm_ffi_reshape
	.cfi_endproc

	.globl	__tvm_ffi_transpose
	.p2align	4
	.type	__tvm_ffi_transpose,@function
__tvm_ffi_transpose:
.Lfunc_begin4:
	.loc	1 0 0
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	cmpl	$2, %edx
	jne	.LBB4_39
.Ltmp759:
	testq	%rsi, %rsi
	je	.LBB4_40
.Ltmp760:
	movl	(%rsi), %edx
.Ltmp761:
	cmpl	$63, %edx
	jg	.LBB4_5
.Ltmp762:
	cmpl	$7, %edx
	ja	.LBB4_36
.Ltmp763:
	movl	$145, %eax
	btl	%edx, %eax
	jae	.LBB4_36
.Ltmp764:
.LBB4_5:
	movq	8(%rsi), %rax
	xorl	%ecx, %ecx
.Ltmp765:
	cmpl	$70, %edx
	movl	$24, %edi
.Ltmp766:
	cmoveq	%rdi, %rcx
	movl	16(%rsi), %r8d
.Ltmp767:
	cmpl	$63, %r8d
	jg	.LBB4_8
.Ltmp768:
	cmpl	$7, %r8d
	ja	.LBB4_37
.Ltmp769:
	movl	$145, %edx
.Ltmp770:
	btl	%r8d, %edx
	jae	.LBB4_37
.Ltmp771:
.LBB4_8:
	xorl	%edx, %edx
	cmpl	$70, %r8d
	cmoveq	%rdi, %rdx
	testq	%rax, %rax
	je	.LBB4_36
.Ltmp772:
	cmpl	$2, 16(%rax,%rcx)
	jne	.LBB4_41
.Ltmp773:
	cmpw	$1, 22(%rax,%rcx)
	jne	.LBB4_42
.Ltmp774:
	cmpb	$32, 21(%rax,%rcx)
	jne	.LBB4_42
.Ltmp775:
	cmpb	$2, 20(%rax,%rcx)
	jne	.LBB4_42
.Ltmp776:
	cmpl	$1, 8(%rax,%rcx)
	jne	.LBB4_43
.Ltmp777:
	movq	24(%rsi), %r8
.Ltmp778:
	testq	%r8, %r8
	je	.LBB4_37
.Ltmp779:
	cmpl	$2, 16(%r8,%rdx)
	jne	.LBB4_44
.Ltmp780:
	cmpw	$1, 22(%r8,%rdx)
	jne	.LBB4_45
.Ltmp781:
	cmpb	$32, 21(%r8,%rdx)
	jne	.LBB4_45
.Ltmp782:
	cmpb	$2, 20(%r8,%rdx)
	jne	.LBB4_45
.Ltmp783:
	cmpl	$1, 8(%r8,%rdx)
	jne	.LBB4_46
.Ltmp784:
	movq	24(%rax,%rcx), %r10
.Ltmp785:
	movq	32(%rax,%rcx), %r14
.Ltmp786:
	movl	12(%rax,%rcx), %r11d
.Ltmp787:
	movq	(%rax,%rcx), %rdi
.Ltmp788:
	movq	24(%r8,%rdx), %r9
.Ltmp789:
	movq	32(%r8,%rdx), %rbx
.Ltmp790:
	movq	(%r8,%rdx), %rsi
.Ltmp791:
	testq	%r14, %r14
	je	.LBB4_23
.Ltmp792:
	cmpq	$8, (%r14)
	jne	.LBB4_48
.Ltmp793:
	cmpq	$1, 8(%r14)
	jne	.LBB4_48
.Ltmp794:
.LBB4_23:
	testq	%rdi, %rdi
	je	.LBB4_47
.Ltmp795:
	testq	%rbx, %rbx
	je	.LBB4_27
.Ltmp796:
	cmpq	$4, (%rbx)
	jne	.LBB4_50
.Ltmp797:
	cmpq	$1, 8(%rbx)
	jne	.LBB4_50
.Ltmp798:
.LBB4_27:
	cmpl	12(%r8,%rdx), %r11d
	jne	.LBB4_49
.Ltmp799:
	testq	%rsi, %rsi
	je	.LBB4_52
.Ltmp800:
	cmpq	$4, (%r10)
	jne	.LBB4_57
.Ltmp801:
	cmpq	$8, 8(%r10)
	jne	.LBB4_58
.Ltmp802:
	cmpq	$0, 40(%rax,%rcx)
	jne	.LBB4_60
.Ltmp803:
	cmpq	$8, (%r9)
	jne	.LBB4_62
.Ltmp804:
	cmpq	$4, 8(%r9)
	jne	.LBB4_63
.Ltmp805:
	cmpq	$0, 40(%r8,%rdx)
	jne	.LBB4_64
.Ltmp806:
	callq	transpose_compute_
.Ltmp807:
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
.Ltmp808:
	.cfi_def_cfa_offset 16
	popq	%r14
.Ltmp809:
	.cfi_def_cfa_offset 8
	retq
.Ltmp810:
.LBB4_36:
	.cfi_def_cfa_offset 32
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.9(%rip), %rcx
	jmp	.LBB4_38
.Ltmp811:
.LBB4_37:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.12(%rip), %rcx
.Ltmp812:
.LBB4_38:
	leaq	.L.str.4(%rip), %r8
	leaq	.L.str.106(%rip), %r9
	jmp	.LBB4_54
.Ltmp813:
.LBB4_39:
	leaq	.L.str.6(%rip), %rax
	leaq	.L.str.106(%rip), %r10
	leaq	.L.str(%rip), %rdi
.Ltmp814:
	leaq	.L.str.1(%rip), %rdx
.Ltmp815:
	leaq	.L.str.13(%rip), %rcx
.Ltmp816:
	leaq	.L.str.3(%rip), %r8
	jmp	.LBB4_53
.Ltmp817:
.LBB4_40:
	subq	$16, %rsp
	.cfi_adjust_cfa_offset 16
	vxorps	%xmm0, %xmm0, %xmm0
	vmovups	%xmm0, (%rsp)
	leaq	.L.str(%rip), %rdi
.Ltmp818:
	leaq	.L.str.7(%rip), %rdx
.Ltmp819:
	leaq	.L.str.4(%rip), %rcx
.Ltmp820:
	leaq	.L.str.106(%rip), %r8
	leaq	.L.str.6(%rip), %r9
	movl	$4, %esi
.Ltmp821:
	jmp	.LBB4_55
.Ltmp822:
.LBB4_41:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.106(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.107(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
.Ltmp823:
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB4_67
.Ltmp824:
.LBB4_42:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.106(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.107(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
.Ltmp825:
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB4_67
.Ltmp826:
.LBB4_43:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.106(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.107(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
.Ltmp827:
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB4_67
.Ltmp828:
.LBB4_44:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.106(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.108(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	jmp	.LBB4_66
.Ltmp829:
.LBB4_45:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.106(%rip), %r11
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.108(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	jmp	.LBB4_66
.Ltmp830:
.LBB4_46:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.106(%rip), %r11
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.108(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	jmp	.LBB4_66
.Ltmp831:
.LBB4_47:
	.cfi_def_cfa_offset 32
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.106(%rip), %r10
.Ltmp832:
	leaq	.L.str.15(%rip), %rdi
.Ltmp833:
	leaq	.L.str.107(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.9(%rip), %r8
	jmp	.LBB4_53
.Ltmp834:
.LBB4_48:
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.106(%rip), %r10
.Ltmp835:
	leaq	.L.str.15(%rip), %rdi
.Ltmp836:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.107(%rip), %rcx
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.9(%rip), %r9
.Ltmp837:
	jmp	.LBB4_51
.Ltmp838:
.LBB4_49:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.110(%rip), %rax
	leaq	.L.str.32(%rip), %r10
.Ltmp839:
	leaq	.L.str.106(%rip), %r11
.Ltmp840:
	leaq	.L.str.15(%rip), %rdi
.Ltmp841:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.109(%rip), %rcx
	jmp	.LBB4_65
.Ltmp842:
.LBB4_50:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.106(%rip), %r10
.Ltmp843:
	leaq	.L.str.15(%rip), %rdi
.Ltmp844:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.108(%rip), %rcx
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.12(%rip), %r9
.Ltmp845:
.LBB4_51:
	movl	$7, %esi
.Ltmp846:
	pushq	$0
	.cfi_adjust_cfa_offset 8
	jmp	.LBB4_61
.Ltmp847:
.LBB4_52:
	.cfi_def_cfa_offset 32
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.106(%rip), %r10
.Ltmp848:
	leaq	.L.str.15(%rip), %rdi
.Ltmp849:
	leaq	.L.str.108(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.12(%rip), %r8
.Ltmp850:
.LBB4_53:
	leaq	.L.str.4(%rip), %r9
.Ltmp851:
.LBB4_54:
	movl	$6, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
.Ltmp852:
.LBB4_55:
	callq	__tvm_set_raised_6
	addq	$16, %rsp
	.cfi_adjust_cfa_offset -16
	jmp	.LBB4_56
.Ltmp853:
.LBB4_57:
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp854:
	leaq	.L.str.106(%rip), %r11
.Ltmp855:
	leaq	.L.str.15(%rip), %rdi
.Ltmp856:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.111(%rip), %rcx
	jmp	.LBB4_59
.Ltmp857:
.LBB4_58:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp858:
	leaq	.L.str.106(%rip), %r11
.Ltmp859:
	leaq	.L.str.15(%rip), %rdi
.Ltmp860:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.112(%rip), %rcx
.Ltmp861:
.LBB4_59:
	leaq	.L.str.31(%rip), %r8
	leaq	.L.str.9(%rip), %r9
.Ltmp862:
	jmp	.LBB4_67
.Ltmp863:
.LBB4_60:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %r9
.Ltmp864:
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.106(%rip), %r10
.Ltmp865:
	leaq	.L.str.15(%rip), %rdi
.Ltmp866:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.113(%rip), %rcx
	leaq	.L.str.31(%rip), %r8
	movl	$8, %esi
.Ltmp867:
	pushq	%r9
	.cfi_adjust_cfa_offset 8
.Ltmp868:
.LBB4_61:
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	jmp	.LBB4_68
.Ltmp869:
.LBB4_62:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.44(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp870:
	leaq	.L.str.106(%rip), %r11
.Ltmp871:
	leaq	.L.str.15(%rip), %rdi
.Ltmp872:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.114(%rip), %rcx
	jmp	.LBB4_65
.Ltmp873:
.LBB4_63:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp874:
	leaq	.L.str.106(%rip), %r11
.Ltmp875:
	leaq	.L.str.15(%rip), %rdi
.Ltmp876:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.115(%rip), %rcx
	jmp	.LBB4_65
.Ltmp877:
.LBB4_64:
	.cfi_def_cfa_offset 32
	subq	$8, %rsp
	.cfi_adjust_cfa_offset 8
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
.Ltmp878:
	leaq	.L.str.106(%rip), %r11
.Ltmp879:
	leaq	.L.str.15(%rip), %rdi
.Ltmp880:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.116(%rip), %rcx
.Ltmp881:
.LBB4_65:
	leaq	.L.str.31(%rip), %r8
.Ltmp882:
.LBB4_66:
	leaq	.L.str.12(%rip), %r9
.Ltmp883:
.LBB4_67:
	movl	$8, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
	pushq	%r11
	.cfi_adjust_cfa_offset 8
.Ltmp884:
.LBB4_68:
	callq	__tvm_set_raised_12
	addq	$32, %rsp
	.cfi_adjust_cfa_offset -32
.Ltmp885:
.LBB4_56:
	movl	$-1, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Ltmp886:
.Lfunc_end4:
	.size	__tvm_ffi_transpose, .Lfunc_end4-__tvm_ffi_transpose
	.cfi_endproc

	.p2align	4
	.type	__tvm_set_raised_6,@function
__tvm_set_raised_6:
.Lfunc_begin5:
	.cfi_startproc
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	movl	%esi, %eax
	vmovaps	64(%rsp), %xmm0
	movq	%rdx, 8(%rsp)
	movq	%rcx, 16(%rsp)
	movq	%r8, 24(%rsp)
	movq	%r9, 32(%rsp)
	vmovups	%xmm0, 40(%rsp)
	leaq	8(%rsp), %rsi
	movl	%eax, %edx
	callq	TVMFFIErrorSetRaisedFromCStrParts@PLT
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end5:
	.size	__tvm_set_raised_6, .Lfunc_end5-__tvm_set_raised_6
	.cfi_endproc

	.p2align	4
	.type	__tvm_set_raised_12,@function
__tvm_set_raised_12:
.Lfunc_begin6:
	.cfi_startproc
	subq	$104, %rsp
	.cfi_def_cfa_offset 112
	movl	%esi, %eax
	movq	128(%rsp), %rsi
	vmovaps	112(%rsp), %xmm0
	movq	%rdx, 8(%rsp)
	movq	%rcx, 16(%rsp)
	movq	%r8, 24(%rsp)
	movq	%r9, 32(%rsp)
	leaq	.L.str.4(%rip), %rcx
	movq	%rcx, 40(%rsp)
	vmovups	%xmm0, 48(%rsp)
	movq	%rsi, 64(%rsp)
	vxorps	%xmm0, %xmm0, %xmm0
	vmovups	%ymm0, 72(%rsp)
	leaq	8(%rsp), %rsi
	movl	%eax, %edx
	vzeroupper
	callq	TVMFFIErrorSetRaisedFromCStrParts@PLT
	addq	$104, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end6:
	.size	__tvm_set_raised_12, .Lfunc_end6-__tvm_set_raised_12
	.cfi_endproc

	.p2align	4
	.type	fused_conv2d_add_relu_compute_,@function
fused_conv2d_add_relu_compute_:
.Lfunc_begin7:
	.loc	1 0 0
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
.Ltmp887:
	movq	%rdi, 8(%rsp)
	movq	%rsi, 16(%rsp)
	movq	%rdx, 24(%rsp)
	movq	%rcx, 32(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda(%rip), %rdi
.Ltmp888:
	leaq	8(%rsp), %rsi
.Ltmp889:
	xorl	%edx, %edx
.Ltmp890:
	callq	*(%rax)
.Ltmp891:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp892:
.Lfunc_end7:
	.size	fused_conv2d_add_relu_compute_, .Lfunc_end7-fused_conv2d_add_relu_compute_
	.cfi_endproc

	.p2align	4
	.type	.L__tvm_parallel_lambda,@function
.L__tvm_parallel_lambda:
.Lfunc_begin8:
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
	leal	2047(%rsi), %eax
	cltd
	idivl	%esi
	leal	1(%rdi), %edx
	imull	%eax, %edx
	cmpl	$2048, %edx
	movl	$2048, %esi
	cmovll	%edx, %esi
	imull	%edi, %eax
	movl	%esi, -40(%rsp)
	cmpl	%esi, %eax
	jge	.LBB8_53
	movq	(%rcx), %rsi
	movq	8(%rcx), %rdi
	movq	16(%rcx), %r8
	movq	24(%rcx), %rcx
	cltq
	vxorps	%xmm12, %xmm12, %xmm12
	jmp	.LBB8_2
	.p2align	4
.LBB8_52:
	movl	%eax, %r9d
	sarl	$8, %r9d
	leal	(%r9,%r9,8), %edx
	leal	(%rdx,%rdx,2), %edx
	movslq	%edx, %r10
	vfmadd132ss	(%rdi,%r10,4), %xmm12, %xmm1
	vmovss	-44(%rsp), %xmm13
	vfmadd231ss	4(%rdi,%r10,4), %xmm13, %xmm1
	vmovss	-4(%rsp), %xmm13
	vfmadd231ss	8(%rdi,%r10,4), %xmm13, %xmm1
	vmovss	-52(%rsp), %xmm13
	vfmadd231ss	12(%rdi,%r10,4), %xmm13, %xmm1
	vmovss	-48(%rsp), %xmm13
	vfmadd231ss	16(%rdi,%r10,4), %xmm13, %xmm1
	vmovss	-56(%rsp), %xmm13
	vfmadd231ss	20(%rdi,%r10,4), %xmm13, %xmm1
	vmovss	-36(%rsp), %xmm13
	vfmadd231ss	24(%rdi,%r10,4), %xmm13, %xmm1
	vmovss	-8(%rsp), %xmm13
	vfmadd231ss	28(%rdi,%r10,4), %xmm13, %xmm1
	vmovss	-16(%rsp), %xmm13
	vfmadd231ss	32(%rdi,%r10,4), %xmm13, %xmm1
	vmovss	-12(%rsp), %xmm13
	vfmadd231ss	36(%rdi,%r10,4), %xmm13, %xmm1
	vfmadd231ss	40(%rdi,%r10,4), %xmm2, %xmm1
	vmovss	-20(%rsp), %xmm2
	vfmadd231ss	44(%rdi,%r10,4), %xmm2, %xmm1
	vfmadd231ss	48(%rdi,%r10,4), %xmm4, %xmm1
	vmovss	-24(%rsp), %xmm2
	vfmadd231ss	52(%rdi,%r10,4), %xmm2, %xmm1
	vfmadd231ss	56(%rdi,%r10,4), %xmm0, %xmm1
	vmovss	-32(%rsp), %xmm0
	vfmadd231ss	60(%rdi,%r10,4), %xmm0, %xmm1
	vmovss	-28(%rsp), %xmm0
	vfmadd231ss	64(%rdi,%r10,4), %xmm0, %xmm1
	vfmadd231ss	68(%rdi,%r10,4), %xmm5, %xmm1
	vfmadd231ss	72(%rdi,%r10,4), %xmm14, %xmm1
	vfmadd231ss	76(%rdi,%r10,4), %xmm3, %xmm1
	vfmadd231ss	80(%rdi,%r10,4), %xmm6, %xmm1
	vfmadd231ss	84(%rdi,%r10,4), %xmm8, %xmm1
	vfmadd231ss	88(%rdi,%r10,4), %xmm15, %xmm1
	vfmadd231ss	92(%rdi,%r10,4), %xmm7, %xmm1
	vfmadd231ss	96(%rdi,%r10,4), %xmm10, %xmm1
	vfmadd231ss	100(%rdi,%r10,4), %xmm9, %xmm1
	vfmadd231ss	104(%rdi,%r10,4), %xmm11, %xmm1
	movslq	%r9d, %rdx
	vaddss	(%r8,%rdx,4), %xmm1, %xmm0
	vmaxss	%xmm12, %xmm0, %xmm0
	vmovss	%xmm0, (%rcx,%rax,4)
	incq	%rax
	cmpl	%eax, -40(%rsp)
	je	.LBB8_53
.LBB8_2:
	movl	%eax, %r12d
	andl	$15, %r12d
	movl	%eax, %r10d
	shrl	$4, %r10d
	andl	$15, %r10d
	leal	-1(%r10), %ebp
	leal	-1(%r12), %r11d
	movzbl	%al, %r9d
	movl	%r11d, %r14d
	orl	%ebp, %r14d
	cmpl	$16, %r14d
	jae	.LBB8_5
	vmovss	-68(%rsi,%r9,4), %xmm1
	jmp	.LBB8_4
	.p2align	4
.LBB8_5:
	vxorps	%xmm1, %xmm1, %xmm1
	cmpl	$15, %ebp
	ja	.LBB8_6
.LBB8_4:
	vmovss	-64(%rsi,%r9,4), %xmm0
	vmovss	%xmm0, -44(%rsp)
	movb	$1, %r15b
	jmp	.LBB8_7
	.p2align	4
.LBB8_6:
	xorl	%r15d, %r15d
	vxorps	%xmm0, %xmm0, %xmm0
	vmovss	%xmm0, -44(%rsp)
.LBB8_7:
	leal	1(%r12), %ebx
	orl	%ebx, %ebp
	vxorps	%xmm0, %xmm0, %xmm0
	cmpl	$15, %ebp
	ja	.LBB8_9
	vmovss	-60(%rsi,%r9,4), %xmm0
.LBB8_9:
	cmpl	$16, %r11d
	jae	.LBB8_10
	vmovss	-4(%rsi,%r9,4), %xmm2
	vmovss	%xmm2, -52(%rsp)
	vmovss	(%rsi,%r9,4), %xmm2
	vmovss	%xmm2, -48(%rsp)
	cmpl	$15, %r12d
	jne	.LBB8_11
	vxorps	%xmm2, %xmm2, %xmm2
	vmovss	%xmm2, -56(%rsp)
	movb	$1, %r12b
	jmp	.LBB8_14
	.p2align	4
.LBB8_10:
	vmovss	(%rsi,%r9,4), %xmm2
	vmovss	%xmm2, -48(%rsp)
	vxorps	%xmm2, %xmm2, %xmm2
	vmovss	%xmm2, -52(%rsp)
.LBB8_11:
	vmovss	4(%rsi,%r9,4), %xmm2
	vmovss	%xmm2, -56(%rsp)
	xorl	%r12d, %r12d
.LBB8_14:
	leal	1(%r10), %edx
	movl	%r11d, %r13d
	orl	%edx, %r13d
	vxorps	%xmm2, %xmm2, %xmm2
	vxorps	%xmm3, %xmm3, %xmm3
	cmpl	$15, %r13d
	ja	.LBB8_16
	vmovss	60(%rsi,%r9,4), %xmm3
.LBB8_16:
	cmpl	$15, %r10d
	je	.LBB8_18
	vmovss	64(%rsi,%r9,4), %xmm2
.LBB8_18:
	orl	%edx, %ebx
	vxorps	%xmm4, %xmm4, %xmm4
	vxorps	%xmm5, %xmm5, %xmm5
	cmpl	$15, %ebx
	jbe	.LBB8_19
	cmpl	$15, %r14d
	jbe	.LBB8_21
.LBB8_22:
	vxorps	%xmm6, %xmm6, %xmm6
	vxorps	%xmm7, %xmm7, %xmm7
	testb	%r15b, %r15b
	jne	.LBB8_23
.LBB8_24:
	cmpl	$15, %ebp
	jbe	.LBB8_25
.LBB8_26:
	vxorps	%xmm8, %xmm8, %xmm8
	vxorps	%xmm9, %xmm9, %xmm9
	cmpl	$15, %r11d
	ja	.LBB8_28
.LBB8_27:
	vmovss	1020(%rsi,%r9,4), %xmm9
.LBB8_28:
	vmovss	%xmm2, -8(%rsp)
	vmovss	%xmm0, -4(%rsp)
	vmovss	1024(%rsi,%r9,4), %xmm0
	vmovss	%xmm0, -24(%rsp)
	testb	%r12b, %r12b
	je	.LBB8_29
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm2, %xmm2, %xmm2
	cmpl	$15, %r13d
	jbe	.LBB8_31
.LBB8_32:
	vmovss	%xmm5, -16(%rsp)
	vmovss	%xmm4, -12(%rsp)
	cmpl	$15, %r10d
	jne	.LBB8_33
.LBB8_34:
	vxorps	%xmm14, %xmm14, %xmm14
	vxorps	%xmm5, %xmm5, %xmm5
	cmpl	$15, %ebx
	jbe	.LBB8_35
.LBB8_36:
	vmovss	%xmm6, -20(%rsp)
	vmovss	%xmm3, -36(%rsp)
	cmpl	$15, %r14d
	ja	.LBB8_38
.LBB8_37:
	vmovss	1980(%rsi,%r9,4), %xmm14
.LBB8_38:
	vmovss	%xmm2, -32(%rsp)
	vmovss	%xmm0, -28(%rsp)
	vxorps	%xmm6, %xmm6, %xmm6
	vxorps	%xmm3, %xmm3, %xmm3
	testb	%r15b, %r15b
	jne	.LBB8_39
	vmovaps	%xmm8, %xmm0
	vmovaps	%xmm7, %xmm2
	cmpl	$15, %ebp
	jbe	.LBB8_41
.LBB8_42:
	vxorps	%xmm7, %xmm7, %xmm7
	vxorps	%xmm8, %xmm8, %xmm8
	cmpl	$15, %r11d
	jbe	.LBB8_43
.LBB8_44:
	vmovaps	%xmm9, %xmm4
	vmovss	2048(%rsi,%r9,4), %xmm15
	testb	%r12b, %r12b
	je	.LBB8_45
.LBB8_46:
	vxorps	%xmm9, %xmm9, %xmm9
	vxorps	%xmm10, %xmm10, %xmm10
	cmpl	$15, %r13d
	jbe	.LBB8_47
.LBB8_48:
	cmpl	$15, %r10d
	jne	.LBB8_49
.LBB8_50:
	vxorps	%xmm11, %xmm11, %xmm11
	cmpl	$15, %ebx
	ja	.LBB8_52
	jmp	.LBB8_51
	.p2align	4
.LBB8_19:
	vmovss	68(%rsi,%r9,4), %xmm5
	cmpl	$15, %r14d
	ja	.LBB8_22
.LBB8_21:
	vmovss	956(%rsi,%r9,4), %xmm4
	vxorps	%xmm6, %xmm6, %xmm6
	vxorps	%xmm7, %xmm7, %xmm7
	testb	%r15b, %r15b
	je	.LBB8_24
.LBB8_23:
	vmovss	960(%rsi,%r9,4), %xmm7
	cmpl	$15, %ebp
	ja	.LBB8_26
.LBB8_25:
	vmovss	964(%rsi,%r9,4), %xmm6
	vxorps	%xmm8, %xmm8, %xmm8
	vxorps	%xmm9, %xmm9, %xmm9
	cmpl	$15, %r11d
	jbe	.LBB8_27
	jmp	.LBB8_28
	.p2align	4
.LBB8_29:
	vmovss	1028(%rsi,%r9,4), %xmm8
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm2, %xmm2, %xmm2
	cmpl	$15, %r13d
	ja	.LBB8_32
.LBB8_31:
	vmovss	1084(%rsi,%r9,4), %xmm2
	vmovss	%xmm5, -16(%rsp)
	vmovss	%xmm4, -12(%rsp)
	cmpl	$15, %r10d
	je	.LBB8_34
.LBB8_33:
	vmovss	1088(%rsi,%r9,4), %xmm0
	vxorps	%xmm14, %xmm14, %xmm14
	vxorps	%xmm5, %xmm5, %xmm5
	cmpl	$15, %ebx
	ja	.LBB8_36
.LBB8_35:
	vmovss	1092(%rsi,%r9,4), %xmm5
	vmovss	%xmm6, -20(%rsp)
	vmovss	%xmm3, -36(%rsp)
	cmpl	$15, %r14d
	jbe	.LBB8_37
	jmp	.LBB8_38
	.p2align	4
.LBB8_39:
	vmovss	1984(%rsi,%r9,4), %xmm3
	vmovaps	%xmm8, %xmm0
	vmovaps	%xmm7, %xmm2
	cmpl	$15, %ebp
	ja	.LBB8_42
.LBB8_41:
	vmovss	1988(%rsi,%r9,4), %xmm6
	vxorps	%xmm7, %xmm7, %xmm7
	vxorps	%xmm8, %xmm8, %xmm8
	cmpl	$15, %r11d
	ja	.LBB8_44
.LBB8_43:
	vmovss	2044(%rsi,%r9,4), %xmm8
	vmovaps	%xmm9, %xmm4
	vmovss	2048(%rsi,%r9,4), %xmm15
	testb	%r12b, %r12b
	jne	.LBB8_46
.LBB8_45:
	vmovss	2052(%rsi,%r9,4), %xmm7
	vxorps	%xmm9, %xmm9, %xmm9
	vxorps	%xmm10, %xmm10, %xmm10
	cmpl	$15, %r13d
	ja	.LBB8_48
.LBB8_47:
	vmovss	2108(%rsi,%r9,4), %xmm10
	cmpl	$15, %r10d
	je	.LBB8_50
.LBB8_49:
	vmovss	2112(%rsi,%r9,4), %xmm9
	vxorps	%xmm11, %xmm11, %xmm11
	cmpl	$15, %ebx
	ja	.LBB8_52
.LBB8_51:
	vmovss	2116(%rsi,%r9,4), %xmm11
	jmp	.LBB8_52
.LBB8_53:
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
	retq
.Lfunc_end8:
	.size	.L__tvm_parallel_lambda, .Lfunc_end8-.L__tvm_parallel_lambda
	.cfi_endproc

	.p2align	4
	.type	fused_matmul_add1_gelu_compute_,@function
fused_matmul_add1_gelu_compute_:
.Lfunc_begin9:
	.loc	1 0 0
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
.Ltmp893:
	movq	%rdi, 8(%rsp)
	movq	%rsi, 16(%rsp)
	movq	%rdx, 24(%rsp)
	movq	%rcx, 32(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda.79(%rip), %rdi
.Ltmp894:
	leaq	8(%rsp), %rsi
.Ltmp895:
	xorl	%edx, %edx
.Ltmp896:
	callq	*(%rax)
.Ltmp897:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp898:
.Lfunc_end9:
	.size	fused_matmul_add1_gelu_compute_, .Lfunc_end9-fused_matmul_add1_gelu_compute_
	.cfi_endproc

	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI10_0:
	.long	0x3f3504f3
.LCPI10_1:
	.long	0x3f000000
	.text
	.p2align	4
	.type	.L__tvm_parallel_lambda.79,@function
.L__tvm_parallel_lambda.79:
.Lfunc_begin10:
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
	pushq	%rax
	.cfi_def_cfa_offset 64
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdx, %rcx
	movl	8(%rsi), %esi
	leal	3(%rsi), %eax
	cltd
	idivl	%esi
	leal	1(%rdi), %edx
	imull	%eax, %edx
	cmpl	$4, %edx
	movl	$4, %ebx
	cmovll	%edx, %ebx
	imull	%edi, %eax
	subl	%eax, %ebx
	jle	.LBB10_3
	movq	(%rcx), %r14
	movq	8(%rcx), %rdx
	movq	16(%rcx), %rsi
	movq	24(%rcx), %rcx
	cltq
	leaq	(%rcx,%rax,4), %r15
	leaq	(%rsi,%rax,4), %r12
	leaq	(%rdx,%rax,4), %r13
	addq	$112, %r13
	xorl	%ebp, %ebp
	.p2align	4
.LBB10_2:
	vmovss	(%r14), %xmm0
	vmovss	4(%r14), %xmm1
	vxorps	%xmm2, %xmm2, %xmm2
	vfmadd132ss	-112(%r13,%rbp,4), %xmm2, %xmm0
	vfmadd231ss	-96(%r13,%rbp,4), %xmm1, %xmm0
	vmovss	8(%r14), %xmm1
	vfmadd132ss	-80(%r13,%rbp,4), %xmm0, %xmm1
	vmovss	12(%r14), %xmm0
	vfmadd132ss	-64(%r13,%rbp,4), %xmm1, %xmm0
	vmovss	16(%r14), %xmm1
	vfmadd132ss	-48(%r13,%rbp,4), %xmm0, %xmm1
	vmovss	20(%r14), %xmm0
	vfmadd132ss	-32(%r13,%rbp,4), %xmm1, %xmm0
	vmovss	24(%r14), %xmm1
	vfmadd132ss	-16(%r13,%rbp,4), %xmm0, %xmm1
	vmovss	28(%r14), %xmm0
	vfmadd132ss	(%r13,%rbp,4), %xmm1, %xmm0
	vaddss	(%r12,%rbp,4), %xmm0, %xmm0
	vmovss	%xmm0, 4(%rsp)
	vmulss	.LCPI10_0(%rip), %xmm0, %xmm0
	callq	erff@PLT
	vmovss	.LCPI10_1(%rip), %xmm1
	vfmadd213ss	%xmm1, %xmm1, %xmm0
	vmulss	4(%rsp), %xmm0, %xmm0
	vmovss	%xmm0, (%r15,%rbp,4)
	incq	%rbp
	cmpl	%ebp, %ebx
	jne	.LBB10_2
.LBB10_3:
	xorl	%eax, %eax
	addq	$8, %rsp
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
.Lfunc_end10:
	.size	.L__tvm_parallel_lambda.79, .Lfunc_end10-.L__tvm_parallel_lambda.79
	.cfi_endproc

	.p2align	4
	.type	mean_compute_,@function
mean_compute_:
.Lfunc_begin11:
	.loc	1 0 0
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
.Ltmp899:
	movq	%rdi, 8(%rsp)
	movq	%rsi, 16(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda.93(%rip), %rdi
.Ltmp900:
	leaq	8(%rsp), %rsi
.Ltmp901:
	xorl	%edx, %edx
	callq	*(%rax)
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp902:
.Lfunc_end11:
	.size	mean_compute_, .Lfunc_end11-mean_compute_
	.cfi_endproc

	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI12_0:
	.long	0x3b800000
	.text
	.p2align	4
	.type	.L__tvm_parallel_lambda.93,@function
.L__tvm_parallel_lambda.93:
.Lfunc_begin12:
	.cfi_startproc
	movq	%rdx, %rcx
	movl	8(%rsi), %esi
	leal	7(%rsi), %eax
	cltd
	idivl	%esi
	leal	1(%rdi), %esi
	imull	%eax, %esi
	cmpl	$8, %esi
	movl	$8, %edx
	cmovll	%esi, %edx
	imull	%edi, %eax
	cmpl	%edx, %eax
	jge	.LBB12_5
	movq	(%rcx), %rsi
	movq	8(%rcx), %rcx
	cltq
	movq	%rax, %rdi
	shlq	$10, %rdi
	addq	%rsi, %rdi
	addq	$124, %rdi
	vxorps	%xmm0, %xmm0, %xmm0
	vmovss	.LCPI12_0(%rip), %xmm1
	.p2align	4
.LBB12_2:
	movq	%rax, %r8
	shlq	$10, %r8
	vaddss	(%rsi,%r8), %xmm0, %xmm2
	vaddss	4(%rsi,%r8), %xmm2, %xmm2
	vaddss	8(%rsi,%r8), %xmm2, %xmm2
	vaddss	12(%rsi,%r8), %xmm2, %xmm2
	vaddss	16(%rsi,%r8), %xmm2, %xmm2
	vaddss	20(%rsi,%r8), %xmm2, %xmm2
	vaddss	24(%rsi,%r8), %xmm2, %xmm2
	vaddss	28(%rsi,%r8), %xmm2, %xmm2
	vaddss	32(%rsi,%r8), %xmm2, %xmm2
	vaddss	36(%rsi,%r8), %xmm2, %xmm2
	vaddss	40(%rsi,%r8), %xmm2, %xmm2
	vaddss	44(%rsi,%r8), %xmm2, %xmm2
	vaddss	48(%rsi,%r8), %xmm2, %xmm2
	vaddss	52(%rsi,%r8), %xmm2, %xmm2
	vaddss	56(%rsi,%r8), %xmm2, %xmm2
	vaddss	60(%rsi,%r8), %xmm2, %xmm2
	xorl	%r8d, %r8d
	.p2align	4
.LBB12_3:
	vaddss	-60(%rdi,%r8), %xmm2, %xmm2
	vaddss	-56(%rdi,%r8), %xmm2, %xmm2
	vaddss	-52(%rdi,%r8), %xmm2, %xmm2
	vaddss	-48(%rdi,%r8), %xmm2, %xmm2
	vaddss	-44(%rdi,%r8), %xmm2, %xmm2
	vaddss	-40(%rdi,%r8), %xmm2, %xmm2
	vaddss	-36(%rdi,%r8), %xmm2, %xmm2
	vaddss	-32(%rdi,%r8), %xmm2, %xmm2
	vaddss	-28(%rdi,%r8), %xmm2, %xmm2
	vaddss	-24(%rdi,%r8), %xmm2, %xmm2
	vaddss	-20(%rdi,%r8), %xmm2, %xmm2
	vaddss	-16(%rdi,%r8), %xmm2, %xmm2
	vaddss	-12(%rdi,%r8), %xmm2, %xmm2
	vaddss	-8(%rdi,%r8), %xmm2, %xmm2
	vaddss	-4(%rdi,%r8), %xmm2, %xmm2
	vaddss	(%rdi,%r8), %xmm2, %xmm2
	addq	$64, %r8
	cmpq	$960, %r8
	jne	.LBB12_3
	vmulss	%xmm1, %xmm2, %xmm2
	vmovss	%xmm2, (%rcx,%rax,4)
	incq	%rax
	addq	$1024, %rdi
	cmpl	%eax, %edx
	jne	.LBB12_2
.LBB12_5:
	xorl	%eax, %eax
	retq
.Lfunc_end12:
	.size	.L__tvm_parallel_lambda.93, .Lfunc_end12-.L__tvm_parallel_lambda.93
	.cfi_endproc

	.p2align	4
	.type	reshape_compute_,@function
reshape_compute_:
.Lfunc_begin13:
	.loc	1 0 0
	.cfi_startproc
	vmovaps	(%rdi), %ymm0
	vmovaps	%ymm0, (%rsi)
.Ltmp903:
	vzeroupper
	retq
.Ltmp904:
.Lfunc_end13:
	.size	reshape_compute_, .Lfunc_end13-reshape_compute_
	.cfi_endproc

	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI14_0:
	.long	0
	.long	1
	.long	0
	.long	1
	.zero	4
	.zero	4
	.long	1
	.long	3
.LCPI14_1:
	.long	0
	.long	0
	.long	0
	.long	0
	.zero	4
	.zero	4
	.long	2
	.long	1
	.text
	.p2align	4
	.type	transpose_compute_,@function
transpose_compute_:
.Lfunc_begin14:
	.loc	1 0 0
	.cfi_startproc
	vmovsd	(%rdi), %xmm0
	vmovsd	32(%rdi), %xmm1
	vunpcklps	%xmm1, %xmm0, %xmm0
	vmovsd	64(%rdi), %xmm1
	vmovsd	96(%rdi), %xmm2
	vpermpd	$212, %ymm0, %ymm3
	vmovaps	.LCPI14_0(%rip), %ymm0
	vpermps	%ymm1, %ymm0, %ymm1
	vblendps	$204, %ymm1, %ymm3, %ymm3
	vmovaps	.LCPI14_1(%rip), %ymm1
	vpermps	%ymm2, %ymm1, %ymm2
	vblendps	$136, %ymm2, %ymm3, %ymm2
	vmovaps	%ymm2, (%rsi)
.Ltmp905:
	vmovsd	8(%rdi), %xmm2
	vmovsd	40(%rdi), %xmm3
	vunpcklps	%xmm3, %xmm2, %xmm2
	vmovsd	72(%rdi), %xmm3
	vmovsd	104(%rdi), %xmm4
	vpermpd	$212, %ymm2, %ymm2
	vpermps	%ymm3, %ymm0, %ymm3
	vblendps	$204, %ymm3, %ymm2, %ymm2
	vpermps	%ymm4, %ymm1, %ymm3
	vblendps	$136, %ymm3, %ymm2, %ymm2
	vmovaps	%ymm2, 32(%rsi)
.Ltmp906:
	vmovsd	16(%rdi), %xmm2
	vmovsd	48(%rdi), %xmm3
	vunpcklps	%xmm3, %xmm2, %xmm2
	vmovsd	80(%rdi), %xmm3
	vmovsd	112(%rdi), %xmm4
	vpermpd	$212, %ymm2, %ymm2
	vpermps	%ymm3, %ymm0, %ymm3
	vblendps	$204, %ymm3, %ymm2, %ymm2
	vpermps	%ymm4, %ymm1, %ymm3
	vblendps	$136, %ymm3, %ymm2, %ymm2
	vmovaps	%ymm2, 64(%rsi)
.Ltmp907:
	vmovsd	24(%rdi), %xmm2
	vmovsd	56(%rdi), %xmm3
	vunpcklps	%xmm3, %xmm2, %xmm2
	vmovsd	88(%rdi), %xmm3
	vmovsd	120(%rdi), %xmm4
	vpermpd	$212, %ymm2, %ymm2
	vpermps	%ymm3, %ymm0, %ymm0
	vblendps	$204, %ymm0, %ymm2, %ymm0
	vpermps	%ymm4, %ymm1, %ymm1
	vblendps	$136, %ymm1, %ymm0, %ymm0
	vmovaps	%ymm0, 96(%rsi)
.Ltmp908:
	vzeroupper
	retq
.Ltmp909:
.Lfunc_end14:
	.size	transpose_compute_, .Lfunc_end14-transpose_compute_
	.cfi_endproc

	.section	.text.tvm.fp16.conv,"ax",@progbits
	.weak	__truncsfhf2
	.p2align	4
	.type	__truncsfhf2,@function
__truncsfhf2:
.Lfunc_begin15:
	.cfi_startproc
	vmovd	%xmm0, %eax
	movl	%eax, %edx
	andl	$2147483647, %edx
	leal	-947912704(%rdx), %ecx
	leal	-1199570944(%rdx), %esi
	cmpl	%esi, %ecx
	jae	.LBB15_5
	movl	%eax, %edx
	shrl	$13, %edx
	movl	%eax, %esi
	andl	$8191, %esi
	cmpl	$4097, %esi
	jb	.LBB15_3
	addl	$-114687, %edx
	movl	%edx, %ecx
	jmp	.LBB15_13
.LBB15_5:
	cmpl	$2139095041, %edx
	jb	.LBB15_7
	movl	%eax, %ecx
	shrl	$13, %ecx
	andl	$511, %ecx
	orl	$32256, %ecx
	jmp	.LBB15_13
.LBB15_3:
	leal	-114688(%rdx), %ecx
	cmpl	$4096, %esi
	jne	.LBB15_13
	andl	$1, %edx
	addl	%edx, %ecx
	jmp	.LBB15_13
.LBB15_7:
	movl	$31744, %ecx
	cmpl	$1199570943, %edx
	ja	.LBB15_13
	xorl	%ecx, %ecx
	cmpl	$754974720, %edx
	jb	.LBB15_13
	shrl	$23, %edx
	movl	%eax, %ecx
	andl	$8388607, %ecx
	orl	$8388608, %ecx
	leal	-81(%rdx), %esi
	shlxl	%esi, %ecx, %esi
	xorl	%edi, %edi
	testl	%esi, %esi
	setne	%dil
	movb	$113, %sil
	subb	%dl, %sil
	shrxl	%esi, %ecx, %edx
	movl	%edx, %ecx
	shrl	$13, %ecx
	andl	$8191, %edx
	orl	%edi, %edx
	cmpl	$4097, %edx
	jb	.LBB15_11
	incl	%ecx
	jmp	.LBB15_13
.LBB15_11:
	cmpl	$4096, %edx
	jne	.LBB15_13
	movl	%ecx, %edx
	andl	$1, %edx
	addl	%edx, %ecx
.LBB15_13:
	shrl	$16, %eax
	andl	$32768, %eax
	orl	%ecx, %eax
	vpinsrw	$0, %eax, %xmm0, %xmm0
	retq
.Lfunc_end15:
	.size	__truncsfhf2, .Lfunc_end15-__truncsfhf2
	.cfi_endproc

	.weak	__extendhfsf2
	.p2align	4
	.type	__extendhfsf2,@function
__extendhfsf2:
.Lfunc_begin16:
	.cfi_startproc
	vpextrw	$0, %xmm0, %eax
	movl	%eax, %ecx
	andl	$32767, %ecx
	leal	-1024(%rcx), %edx
	movzwl	%dx, %edx
	cmpl	$30719, %edx
	ja	.LBB16_2
	shll	$13, %ecx
	addl	$939524096, %ecx
	jmp	.LBB16_7
.LBB16_2:
	cmpl	$31744, %ecx
	jb	.LBB16_4
	shll	$13, %ecx
	orl	$2139095040, %ecx
	jmp	.LBB16_7
.LBB16_4:
	testl	%ecx, %ecx
	je	.LBB16_5
	movl	%ecx, %edx
	shrl	$8, %edx
	xorl	%esi, %esi
	cmpl	$256, %ecx
	setb	%sil
	cmovbl	%ecx, %edx
	leal	24(,%rsi,8), %edi
	movl	%edx, %r8d
	shrl	$4, %r8d
	cmpl	$16, %edx
	leal	20(,%rsi,8), %esi
	cmovbl	%edx, %r8d
	cmovbl	%edi, %esi
	movl	%r8d, %edx
	shrl	$2, %edx
	leal	-2(%rsi), %edi
	cmpl	$4, %r8d
	cmovbl	%r8d, %edx
	cmovbl	%esi, %edi
	movl	%edx, %esi
	negl	%esi
	cmpl	$2, %edx
	movl	$-2, %edx
	cmovbl	%esi, %edx
	addl	%edi, %edx
	leal	-8(%rdx), %esi
	shlxl	%esi, %ecx, %esi
	xorl	$8388608, %esi
	shll	$23, %edx
	movl	$1124073472, %ecx
	subl	%edx, %ecx
	orl	%esi, %ecx
	jmp	.LBB16_7
.LBB16_5:
	xorl	%ecx, %ecx
.LBB16_7:
	andl	$32768, %eax
	shll	$16, %eax
	orl	%ecx, %eax
	vmovd	%eax, %xmm0
	retq
.Lfunc_end16:
	.size	__extendhfsf2, .Lfunc_end16-__extendhfsf2
	.cfi_endproc

	.type	__TVMBackendParallelLaunch,@object
	.bss
	.weak	__TVMBackendParallelLaunch
	.p2align	3, 0x0
__TVMBackendParallelLaunch:
	.quad	0
	.size	__TVMBackendParallelLaunch, 8

	.type	.L.str,@object
	.section	.rodata,"a",@progbits
.L.str:
	.asciz	"TypeError"
	.size	.L.str, 10

	.type	.L.str.1,@object
.L.str.1:
	.asciz	"Expected "
	.size	.L.str.1, 10

	.type	.L.str.2,@object
.L.str.2:
	.asciz	"4"
	.size	.L.str.2, 2

	.type	.L.str.3,@object
.L.str.3:
	.asciz	" arguments"
	.size	.L.str.3, 11

	.type	.L.str.4,@object
.L.str.4:
	.asciz	" when calling:\n  `"
	.size	.L.str.4, 19

	.type	.L.str.5,@object
.L.str.5:
	.asciz	"fused_conv2d_add_relu(x: Tensor([T.int64(1), T.int64(3), T.int64(16), T.int64(16)], float32), p_conv_weight: Tensor([T.int64(8), T.int64(3), T.int64(3), T.int64(3)], float32), lv1: Tensor([T.int64(1), T.int64(8), T.int64(1), T.int64(1)], float32), compute_intermediate: Tensor([T.int64(1), T.int64(8), T.int64(16), T.int64(16)], float32))"
	.size	.L.str.5, 339

	.type	.L.str.6,@object
.L.str.6:
	.asciz	"`"
	.size	.L.str.6, 2

	.type	.L.str.7,@object
.L.str.7:
	.asciz	"args pointer is NULL"
	.size	.L.str.7, 21

	.type	.L.str.8,@object
.L.str.8:
	.asciz	"Mismatched type on argument #"
	.size	.L.str.8, 30

	.type	.L.str.9,@object
.L.str.9:
	.asciz	"0"
	.size	.L.str.9, 2

	.type	.L.str.10,@object
.L.str.10:
	.asciz	"`,\n  expected "
	.size	.L.str.10, 15

	.type	.L.str.11,@object
.L.str.11:
	.asciz	"Tensor"
	.size	.L.str.11, 7

	.type	.L.str.12,@object
.L.str.12:
	.asciz	"1"
	.size	.L.str.12, 2

	.type	.L.str.13,@object
.L.str.13:
	.asciz	"2"
	.size	.L.str.13, 2

	.type	.L.str.14,@object
.L.str.14:
	.asciz	"3"
	.size	.L.str.14, 2

	.type	.L.str.15,@object
.L.str.15:
	.asciz	"ValueError"
	.size	.L.str.15, 11

	.type	.L.str.16,@object
.L.str.16:
	.asciz	"Mismatched "
	.size	.L.str.16, 12

	.type	.L.str.17,@object
.L.str.17:
	.asciz	"x"
	.size	.L.str.17, 2

	.type	.L.str.18,@object
.L.str.18:
	.asciz	".ndim on argument #"
	.size	.L.str.18, 20

	.type	.L.str.19,@object
.L.str.19:
	.asciz	".dtype on argument #"
	.size	.L.str.19, 21

	.type	.L.str.20,@object
.L.str.20:
	.asciz	"float32"
	.size	.L.str.20, 8

	.type	.L.str.21,@object
.L.str.21:
	.asciz	".device_type on argument #"
	.size	.L.str.21, 27

	.type	.L.str.22,@object
.L.str.22:
	.asciz	"cpu"
	.size	.L.str.22, 4

	.type	.L.str.23,@object
.L.str.23:
	.asciz	"p_conv_weight"
	.size	.L.str.23, 14

	.type	.L.str.24,@object
.L.str.24:
	.asciz	"lv1"
	.size	.L.str.24, 4

	.type	.L.str.25,@object
.L.str.25:
	.asciz	"compute_intermediate"
	.size	.L.str.25, 21

	.type	.L.str.26,@object
.L.str.26:
	.asciz	".strides on argument #"
	.size	.L.str.26, 23

	.type	.L.str.27,@object
.L.str.27:
	.asciz	"`,\n  expected to be compact array"
	.size	.L.str.27, 34

	.type	.L.str.28,@object
.L.str.28:
	.asciz	" data pointer is NULL on argument #"
	.size	.L.str.28, 36

	.type	.L.str.29,@object
.L.str.29:
	.asciz	"`,\n  expected non-NULL data pointer"
	.size	.L.str.29, 36

	.type	.L.str.30,@object
.L.str.30:
	.asciz	"p_conv_weight.device_id"
	.size	.L.str.30, 24

	.type	.L.str.31,@object
.L.str.31:
	.asciz	" on argument #"
	.size	.L.str.31, 15

	.type	.L.str.32,@object
.L.str.32:
	.asciz	"`,\n  expected to match "
	.size	.L.str.32, 24

	.type	.L.str.33,@object
.L.str.33:
	.asciz	"x.device_id"
	.size	.L.str.33, 12

	.type	.L.str.34,@object
.L.str.34:
	.asciz	"lv1.device_id"
	.size	.L.str.34, 14

	.type	.L.str.35,@object
.L.str.35:
	.asciz	"compute_intermediate.device_id"
	.size	.L.str.35, 31

	.type	.L.str.36,@object
.L.str.36:
	.asciz	"Invalid "
	.size	.L.str.36, 9

	.type	.L.str.37,@object
.L.str.37:
	.asciz	"x.shape[0]"
	.size	.L.str.37, 11

	.type	.L.str.38,@object
.L.str.38:
	.asciz	"x.shape[1]"
	.size	.L.str.38, 11

	.type	.L.str.39,@object
.L.str.39:
	.asciz	"x.shape[2]"
	.size	.L.str.39, 11

	.type	.L.str.40,@object
.L.str.40:
	.asciz	"16"
	.size	.L.str.40, 3

	.type	.L.str.41,@object
.L.str.41:
	.asciz	"x.shape[3]"
	.size	.L.str.41, 11

	.type	.L.str.42,@object
.L.str.42:
	.asciz	"x.byte_offset"
	.size	.L.str.42, 14

	.type	.L.str.43,@object
.L.str.43:
	.asciz	"p_conv_weight.shape[0]"
	.size	.L.str.43, 23

	.type	.L.str.44,@object
.L.str.44:
	.asciz	"8"
	.size	.L.str.44, 2

	.type	.L.str.45,@object
.L.str.45:
	.asciz	"p_conv_weight.shape[1]"
	.size	.L.str.45, 23

	.type	.L.str.46,@object
.L.str.46:
	.asciz	"p_conv_weight.shape[2]"
	.size	.L.str.46, 23

	.type	.L.str.47,@object
.L.str.47:
	.asciz	"p_conv_weight.shape[3]"
	.size	.L.str.47, 23

	.type	.L.str.48,@object
.L.str.48:
	.asciz	"p_conv_weight.byte_offset"
	.size	.L.str.48, 26

	.type	.L.str.49,@object
.L.str.49:
	.asciz	"lv1.shape[0]"
	.size	.L.str.49, 13

	.type	.L.str.50,@object
.L.str.50:
	.asciz	"lv1.shape[1]"
	.size	.L.str.50, 13

	.type	.L.str.51,@object
.L.str.51:
	.asciz	"lv1.shape[2]"
	.size	.L.str.51, 13

	.type	.L.str.52,@object
.L.str.52:
	.asciz	"lv1.shape[3]"
	.size	.L.str.52, 13

	.type	.L.str.53,@object
.L.str.53:
	.asciz	"lv1.byte_offset"
	.size	.L.str.53, 16

	.type	.L.str.54,@object
.L.str.54:
	.asciz	"compute_intermediate.shape[0]"
	.size	.L.str.54, 30

	.type	.L.str.55,@object
.L.str.55:
	.asciz	"compute_intermediate.shape[1]"
	.size	.L.str.55, 30

	.type	.L.str.56,@object
.L.str.56:
	.asciz	"compute_intermediate.shape[2]"
	.size	.L.str.56, 30

	.type	.L.str.57,@object
.L.str.57:
	.asciz	"compute_intermediate.shape[3]"
	.size	.L.str.57, 30

	.type	.L.str.58,@object
.L.str.58:
	.asciz	"compute_intermediate.byte_offset"
	.size	.L.str.58, 33

	.type	.L.str.59,@object
.L.str.59:
	.asciz	"fused_matmul_add1_gelu(lv4: Tensor([T.int64(1), T.int64(8)], float32), lv5: Tensor([T.int64(8), T.int64(4)], float32), p_fc_bias: Tensor([T.int64(4)], float32), T_multiply_intermediate: Tensor([T.int64(1), T.int64(4)], float32))"
	.size	.L.str.59, 229

	.type	.L.str.60,@object
.L.str.60:
	.asciz	"lv4"
	.size	.L.str.60, 4

	.type	.L.str.61,@object
.L.str.61:
	.asciz	"lv5"
	.size	.L.str.61, 4

	.type	.L.str.62,@object
.L.str.62:
	.asciz	"p_fc_bias"
	.size	.L.str.62, 10

	.type	.L.str.63,@object
.L.str.63:
	.asciz	"T_multiply_intermediate"
	.size	.L.str.63, 24

	.type	.L.str.64,@object
.L.str.64:
	.asciz	"lv5.device_id"
	.size	.L.str.64, 14

	.type	.L.str.65,@object
.L.str.65:
	.asciz	"lv4.device_id"
	.size	.L.str.65, 14

	.type	.L.str.66,@object
.L.str.66:
	.asciz	"p_fc_bias.device_id"
	.size	.L.str.66, 20

	.type	.L.str.67,@object
.L.str.67:
	.asciz	"T_multiply_intermediate.device_id"
	.size	.L.str.67, 34

	.type	.L.str.68,@object
.L.str.68:
	.asciz	"lv4.shape[0]"
	.size	.L.str.68, 13

	.type	.L.str.69,@object
.L.str.69:
	.asciz	"lv4.shape[1]"
	.size	.L.str.69, 13

	.type	.L.str.70,@object
.L.str.70:
	.asciz	"lv4.byte_offset"
	.size	.L.str.70, 16

	.type	.L.str.71,@object
.L.str.71:
	.asciz	"lv5.shape[0]"
	.size	.L.str.71, 13

	.type	.L.str.72,@object
.L.str.72:
	.asciz	"lv5.shape[1]"
	.size	.L.str.72, 13

	.type	.L.str.73,@object
.L.str.73:
	.asciz	"lv5.byte_offset"
	.size	.L.str.73, 16

	.type	.L.str.74,@object
.L.str.74:
	.asciz	"p_fc_bias.shape[0]"
	.size	.L.str.74, 19

	.type	.L.str.75,@object
.L.str.75:
	.asciz	"p_fc_bias.byte_offset"
	.size	.L.str.75, 22

	.type	.L.str.76,@object
.L.str.76:
	.asciz	"T_multiply_intermediate.shape[0]"
	.size	.L.str.76, 33

	.type	.L.str.77,@object
.L.str.77:
	.asciz	"T_multiply_intermediate.shape[1]"
	.size	.L.str.77, 33

	.type	.L.str.78,@object
.L.str.78:
	.asciz	"T_multiply_intermediate.byte_offset"
	.size	.L.str.78, 36

	.type	.L.str.80,@object
.L.str.80:
	.asciz	"mean(lv3: Tensor([T.int64(1), T.int64(8), T.int64(16), T.int64(16)], float32), T_divide: Tensor([T.int64(1), T.int64(8)], float32))"
	.size	.L.str.80, 132

	.type	.L.str.81,@object
.L.str.81:
	.asciz	"lv3"
	.size	.L.str.81, 4

	.type	.L.str.82,@object
.L.str.82:
	.asciz	"T_divide"
	.size	.L.str.82, 9

	.type	.L.str.83,@object
.L.str.83:
	.asciz	"T_divide.device_id"
	.size	.L.str.83, 19

	.type	.L.str.84,@object
.L.str.84:
	.asciz	"lv3.device_id"
	.size	.L.str.84, 14

	.type	.L.str.85,@object
.L.str.85:
	.asciz	"lv3.shape[0]"
	.size	.L.str.85, 13

	.type	.L.str.86,@object
.L.str.86:
	.asciz	"lv3.shape[1]"
	.size	.L.str.86, 13

	.type	.L.str.87,@object
.L.str.87:
	.asciz	"lv3.shape[2]"
	.size	.L.str.87, 13

	.type	.L.str.88,@object
.L.str.88:
	.asciz	"lv3.shape[3]"
	.size	.L.str.88, 13

	.type	.L.str.89,@object
.L.str.89:
	.asciz	"lv3.byte_offset"
	.size	.L.str.89, 16

	.type	.L.str.90,@object
.L.str.90:
	.asciz	"T_divide.shape[0]"
	.size	.L.str.90, 18

	.type	.L.str.91,@object
.L.str.91:
	.asciz	"T_divide.shape[1]"
	.size	.L.str.91, 18

	.type	.L.str.92,@object
.L.str.92:
	.asciz	"T_divide.byte_offset"
	.size	.L.str.92, 21

	.type	.L.str.94,@object
.L.str.94:
	.asciz	"reshape(p_conv_bias: Tensor([T.int64(8)], float32), T_reshape: Tensor([T.int64(1), T.int64(8), T.int64(1), T.int64(1)], float32))"
	.size	.L.str.94, 130

	.type	.L.str.95,@object
.L.str.95:
	.asciz	"p_conv_bias"
	.size	.L.str.95, 12

	.type	.L.str.96,@object
.L.str.96:
	.asciz	"T_reshape"
	.size	.L.str.96, 10

	.type	.L.str.97,@object
.L.str.97:
	.asciz	"T_reshape.device_id"
	.size	.L.str.97, 20

	.type	.L.str.98,@object
.L.str.98:
	.asciz	"p_conv_bias.device_id"
	.size	.L.str.98, 22

	.type	.L.str.99,@object
.L.str.99:
	.asciz	"p_conv_bias.shape[0]"
	.size	.L.str.99, 21

	.type	.L.str.100,@object
.L.str.100:
	.asciz	"p_conv_bias.byte_offset"
	.size	.L.str.100, 24

	.type	.L.str.101,@object
.L.str.101:
	.asciz	"T_reshape.shape[0]"
	.size	.L.str.101, 19

	.type	.L.str.102,@object
.L.str.102:
	.asciz	"T_reshape.shape[1]"
	.size	.L.str.102, 19

	.type	.L.str.103,@object
.L.str.103:
	.asciz	"T_reshape.shape[2]"
	.size	.L.str.103, 19

	.type	.L.str.104,@object
.L.str.104:
	.asciz	"T_reshape.shape[3]"
	.size	.L.str.104, 19

	.type	.L.str.105,@object
.L.str.105:
	.asciz	"T_reshape.byte_offset"
	.size	.L.str.105, 22

	.type	.L.str.106,@object
.L.str.106:
	.asciz	"transpose(p_fc_weight: Tensor([T.int64(4), T.int64(8)], float32), T_transpose: Tensor([T.int64(8), T.int64(4)], float32))"
	.size	.L.str.106, 122

	.type	.L.str.107,@object
.L.str.107:
	.asciz	"p_fc_weight"
	.size	.L.str.107, 12

	.type	.L.str.108,@object
.L.str.108:
	.asciz	"T_transpose"
	.size	.L.str.108, 12

	.type	.L.str.109,@object
.L.str.109:
	.asciz	"T_transpose.device_id"
	.size	.L.str.109, 22

	.type	.L.str.110,@object
.L.str.110:
	.asciz	"p_fc_weight.device_id"
	.size	.L.str.110, 22

	.type	.L.str.111,@object
.L.str.111:
	.asciz	"p_fc_weight.shape[0]"
	.size	.L.str.111, 21

	.type	.L.str.112,@object
.L.str.112:
	.asciz	"p_fc_weight.shape[1]"
	.size	.L.str.112, 21

	.type	.L.str.113,@object
.L.str.113:
	.asciz	"p_fc_weight.byte_offset"
	.size	.L.str.113, 24

	.type	.L.str.114,@object
.L.str.114:
	.asciz	"T_transpose.shape[0]"
	.size	.L.str.114, 21

	.type	.L.str.115,@object
.L.str.115:
	.asciz	"T_transpose.shape[1]"
	.size	.L.str.115, 21

	.type	.L.str.116,@object
.L.str.116:
	.asciz	"T_transpose.byte_offset"
	.size	.L.str.116, 24

	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin0-.Lfunc_begin0
	.quad	.Ltmp21-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp21-.Lfunc_begin0
	.quad	.Ltmp112-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp112-.Lfunc_begin0
	.quad	.Ltmp113-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp113-.Lfunc_begin0
	.quad	.Ltmp116-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp116-.Lfunc_begin0
	.quad	.Ltmp117-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp117-.Lfunc_begin0
	.quad	.Lfunc_end0-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc1:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin0-.Lfunc_begin0
	.quad	.Ltmp48-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp48-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp106-.Lfunc_begin0
	.quad	.Ltmp120-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp120-.Lfunc_begin0
	.quad	.Ltmp121-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp121-.Lfunc_begin0
	.quad	.Ltmp145-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Lfunc_end0-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc2:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin0-.Lfunc_begin0
	.quad	.Ltmp11-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp112-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp112-.Lfunc_begin0
	.quad	.Ltmp114-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp114-.Lfunc_begin0
	.quad	.Ltmp116-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp116-.Lfunc_begin0
	.quad	.Ltmp118-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp118-.Lfunc_begin0
	.quad	.Lfunc_end0-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc3:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin0-.Lfunc_begin0
	.quad	.Ltmp5-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp5-.Lfunc_begin0
	.quad	.Ltmp112-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp112-.Lfunc_begin0
	.quad	.Ltmp115-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp115-.Lfunc_begin0
	.quad	.Ltmp116-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp116-.Lfunc_begin0
	.quad	.Ltmp119-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp119-.Lfunc_begin0
	.quad	.Lfunc_end0-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc4:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp2-.Lfunc_begin0
	.quad	.Ltmp7-.Lfunc_begin0
	.short	1
	.byte	80
	.quad	0
	.quad	0
.Ldebug_loc5:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp8-.Lfunc_begin0
	.quad	.Ltmp13-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	0
	.quad	0
.Ldebug_loc6:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp13-.Lfunc_begin0
	.quad	.Ltmp17-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	0
	.quad	0
.Ldebug_loc7:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp18-.Lfunc_begin0
	.quad	.Ltmp54-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp109-.Lfunc_begin0
	.quad	.Ltmp110-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp121-.Lfunc_begin0
	.quad	.Ltmp122-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp123-.Lfunc_begin0
	.quad	.Ltmp124-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp125-.Lfunc_begin0
	.quad	.Ltmp126-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp127-.Lfunc_begin0
	.quad	.Ltmp128-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp130-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp131-.Lfunc_begin0
	.quad	.Ltmp132-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp133-.Lfunc_begin0
	.quad	.Ltmp134-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp135-.Lfunc_begin0
	.quad	.Ltmp136-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp137-.Lfunc_begin0
	.quad	.Ltmp138-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp139-.Lfunc_begin0
	.quad	.Ltmp140-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp141-.Lfunc_begin0
	.quad	.Ltmp142-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp143-.Lfunc_begin0
	.quad	.Ltmp144-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	0
	.quad	0
.Ldebug_loc8:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp48-.Lfunc_begin0
	.quad	.Ltmp88-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp183-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp186-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp207-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc9:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp49-.Lfunc_begin0
	.quad	.Ltmp104-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp224-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp257-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc10:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp50-.Lfunc_begin0
	.quad	.Ltmp52-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp62-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp150-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp155-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp159-.Lfunc_begin0
	.quad	.Ltmp160-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp167-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp171-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp174-.Lfunc_begin0
	.quad	.Ltmp177-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp179-.Lfunc_begin0
	.quad	.Ltmp180-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp182-.Lfunc_begin0
	.quad	.Ltmp185-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp186-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp192-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp194-.Lfunc_begin0
	.quad	.Ltmp195-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp197-.Lfunc_begin0
	.quad	.Ltmp198-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp200-.Lfunc_begin0
	.quad	.Ltmp201-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp203-.Lfunc_begin0
	.quad	.Ltmp205-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Ltmp209-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp211-.Lfunc_begin0
	.quad	.Ltmp212-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp214-.Lfunc_begin0
	.quad	.Ltmp215-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp217-.Lfunc_begin0
	.quad	.Ltmp218-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp220-.Lfunc_begin0
	.quad	.Ltmp221-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp223-.Lfunc_begin0
	.quad	.Ltmp224-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp226-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp228-.Lfunc_begin0
	.quad	.Ltmp229-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp231-.Lfunc_begin0
	.quad	.Ltmp232-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp234-.Lfunc_begin0
	.quad	.Ltmp235-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp237-.Lfunc_begin0
	.quad	.Ltmp238-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp240-.Lfunc_begin0
	.quad	.Ltmp242-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp244-.Lfunc_begin0
	.quad	.Ltmp245-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp247-.Lfunc_begin0
	.quad	.Ltmp248-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp250-.Lfunc_begin0
	.quad	.Ltmp251-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp253-.Lfunc_begin0
	.quad	.Ltmp254-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	.Ltmp256-.Lfunc_begin0
	.quad	.Ltmp257-.Lfunc_begin0
	.short	2
	.byte	119
	.byte	4
	.quad	0
	.quad	0
.Ldebug_loc11:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp51-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp146-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp149-.Lfunc_begin0
	.quad	.Ltmp151-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp156-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp159-.Lfunc_begin0
	.quad	.Ltmp161-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp164-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp166-.Lfunc_begin0
	.quad	.Ltmp168-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp174-.Lfunc_begin0
	.quad	.Ltmp175-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp176-.Lfunc_begin0
	.quad	.Ltmp178-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp179-.Lfunc_begin0
	.quad	.Ltmp181-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp186-.Lfunc_begin0
	.quad	.Ltmp187-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp193-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp194-.Lfunc_begin0
	.quad	.Ltmp196-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp197-.Lfunc_begin0
	.quad	.Ltmp199-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp200-.Lfunc_begin0
	.quad	.Ltmp202-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp204-.Lfunc_begin0
	.quad	.Ltmp206-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Ltmp210-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp211-.Lfunc_begin0
	.quad	.Ltmp213-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp214-.Lfunc_begin0
	.quad	.Ltmp216-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp217-.Lfunc_begin0
	.quad	.Ltmp219-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp220-.Lfunc_begin0
	.quad	.Ltmp222-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp227-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp228-.Lfunc_begin0
	.quad	.Ltmp230-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp231-.Lfunc_begin0
	.quad	.Ltmp233-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp234-.Lfunc_begin0
	.quad	.Ltmp236-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp237-.Lfunc_begin0
	.quad	.Ltmp239-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp241-.Lfunc_begin0
	.quad	.Ltmp243-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp244-.Lfunc_begin0
	.quad	.Ltmp246-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp247-.Lfunc_begin0
	.quad	.Ltmp249-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp250-.Lfunc_begin0
	.quad	.Ltmp252-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp253-.Lfunc_begin0
	.quad	.Ltmp255-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc12:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp52-.Lfunc_begin0
	.quad	.Ltmp53-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp62-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp150-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp155-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp159-.Lfunc_begin0
	.quad	.Ltmp160-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp167-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp171-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp174-.Lfunc_begin0
	.quad	.Ltmp177-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp179-.Lfunc_begin0
	.quad	.Ltmp180-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp182-.Lfunc_begin0
	.quad	.Ltmp185-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp186-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp192-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp194-.Lfunc_begin0
	.quad	.Ltmp195-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp197-.Lfunc_begin0
	.quad	.Ltmp198-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp200-.Lfunc_begin0
	.quad	.Ltmp201-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp203-.Lfunc_begin0
	.quad	.Ltmp205-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Ltmp209-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp211-.Lfunc_begin0
	.quad	.Ltmp212-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp214-.Lfunc_begin0
	.quad	.Ltmp215-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp217-.Lfunc_begin0
	.quad	.Ltmp218-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp220-.Lfunc_begin0
	.quad	.Ltmp221-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp223-.Lfunc_begin0
	.quad	.Ltmp224-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp226-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp228-.Lfunc_begin0
	.quad	.Ltmp229-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp231-.Lfunc_begin0
	.quad	.Ltmp232-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp234-.Lfunc_begin0
	.quad	.Ltmp235-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp237-.Lfunc_begin0
	.quad	.Ltmp238-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp240-.Lfunc_begin0
	.quad	.Ltmp242-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp244-.Lfunc_begin0
	.quad	.Ltmp245-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp247-.Lfunc_begin0
	.quad	.Ltmp248-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp250-.Lfunc_begin0
	.quad	.Ltmp251-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp253-.Lfunc_begin0
	.quad	.Ltmp254-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp256-.Lfunc_begin0
	.quad	.Ltmp257-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc13:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp53-.Lfunc_begin0
	.quad	.Ltmp69-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp148-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp149-.Lfunc_begin0
	.quad	.Ltmp153-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp158-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc14:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp54-.Lfunc_begin0
	.quad	.Ltmp55-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp62-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp150-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp155-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp159-.Lfunc_begin0
	.quad	.Ltmp160-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp167-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp171-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp174-.Lfunc_begin0
	.quad	.Ltmp177-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp179-.Lfunc_begin0
	.quad	.Ltmp180-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp182-.Lfunc_begin0
	.quad	.Ltmp185-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp186-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp192-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp194-.Lfunc_begin0
	.quad	.Ltmp195-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp197-.Lfunc_begin0
	.quad	.Ltmp198-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp200-.Lfunc_begin0
	.quad	.Ltmp201-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp203-.Lfunc_begin0
	.quad	.Ltmp205-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Ltmp209-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp211-.Lfunc_begin0
	.quad	.Ltmp212-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp214-.Lfunc_begin0
	.quad	.Ltmp215-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp217-.Lfunc_begin0
	.quad	.Ltmp218-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp220-.Lfunc_begin0
	.quad	.Ltmp221-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp223-.Lfunc_begin0
	.quad	.Ltmp224-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp226-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp228-.Lfunc_begin0
	.quad	.Ltmp229-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp231-.Lfunc_begin0
	.quad	.Ltmp232-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp234-.Lfunc_begin0
	.quad	.Ltmp235-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp237-.Lfunc_begin0
	.quad	.Ltmp238-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp240-.Lfunc_begin0
	.quad	.Ltmp242-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp244-.Lfunc_begin0
	.quad	.Ltmp245-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp247-.Lfunc_begin0
	.quad	.Ltmp248-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp250-.Lfunc_begin0
	.quad	.Ltmp251-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp253-.Lfunc_begin0
	.quad	.Ltmp254-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp256-.Lfunc_begin0
	.quad	.Ltmp257-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc15:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp55-.Lfunc_begin0
	.quad	.Ltmp56-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp62-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp150-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp155-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp159-.Lfunc_begin0
	.quad	.Ltmp160-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp167-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp171-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp174-.Lfunc_begin0
	.quad	.Ltmp177-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp179-.Lfunc_begin0
	.quad	.Ltmp180-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp182-.Lfunc_begin0
	.quad	.Ltmp185-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp186-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp192-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp194-.Lfunc_begin0
	.quad	.Ltmp195-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp197-.Lfunc_begin0
	.quad	.Ltmp198-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp200-.Lfunc_begin0
	.quad	.Ltmp201-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp203-.Lfunc_begin0
	.quad	.Ltmp205-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Ltmp209-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp211-.Lfunc_begin0
	.quad	.Ltmp212-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp214-.Lfunc_begin0
	.quad	.Ltmp215-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp217-.Lfunc_begin0
	.quad	.Ltmp218-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp220-.Lfunc_begin0
	.quad	.Ltmp221-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp223-.Lfunc_begin0
	.quad	.Ltmp224-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp226-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp228-.Lfunc_begin0
	.quad	.Ltmp229-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp231-.Lfunc_begin0
	.quad	.Ltmp232-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp234-.Lfunc_begin0
	.quad	.Ltmp235-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp237-.Lfunc_begin0
	.quad	.Ltmp238-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp240-.Lfunc_begin0
	.quad	.Ltmp242-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp244-.Lfunc_begin0
	.quad	.Ltmp245-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp247-.Lfunc_begin0
	.quad	.Ltmp248-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp250-.Lfunc_begin0
	.quad	.Ltmp251-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp253-.Lfunc_begin0
	.quad	.Ltmp254-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp256-.Lfunc_begin0
	.quad	.Ltmp257-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc16:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp56-.Lfunc_begin0
	.quad	.Ltmp75-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp147-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp149-.Lfunc_begin0
	.quad	.Ltmp152-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp157-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp159-.Lfunc_begin0
	.quad	.Ltmp162-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp165-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp166-.Lfunc_begin0
	.quad	.Ltmp169-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp173-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc17:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp57-.Lfunc_begin0
	.quad	.Ltmp59-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp62-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp150-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp155-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp159-.Lfunc_begin0
	.quad	.Ltmp160-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp167-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp171-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp174-.Lfunc_begin0
	.quad	.Ltmp177-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp179-.Lfunc_begin0
	.quad	.Ltmp180-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp182-.Lfunc_begin0
	.quad	.Ltmp185-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp186-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp192-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp194-.Lfunc_begin0
	.quad	.Ltmp195-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp197-.Lfunc_begin0
	.quad	.Ltmp198-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp200-.Lfunc_begin0
	.quad	.Ltmp201-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp203-.Lfunc_begin0
	.quad	.Ltmp205-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Ltmp209-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp211-.Lfunc_begin0
	.quad	.Ltmp212-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp214-.Lfunc_begin0
	.quad	.Ltmp215-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp217-.Lfunc_begin0
	.quad	.Ltmp218-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp220-.Lfunc_begin0
	.quad	.Ltmp221-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp223-.Lfunc_begin0
	.quad	.Ltmp224-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp226-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp228-.Lfunc_begin0
	.quad	.Ltmp229-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp231-.Lfunc_begin0
	.quad	.Ltmp232-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp234-.Lfunc_begin0
	.quad	.Ltmp235-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp237-.Lfunc_begin0
	.quad	.Ltmp238-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp240-.Lfunc_begin0
	.quad	.Ltmp242-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp244-.Lfunc_begin0
	.quad	.Ltmp245-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp247-.Lfunc_begin0
	.quad	.Ltmp248-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp250-.Lfunc_begin0
	.quad	.Ltmp251-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp253-.Lfunc_begin0
	.quad	.Ltmp254-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp256-.Lfunc_begin0
	.quad	.Ltmp257-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc18:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp58-.Lfunc_begin0
	.quad	.Ltmp60-.Lfunc_begin0
	.short	2
	.byte	124
	.byte	0
	.quad	.Ltmp62-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp150-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp155-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp159-.Lfunc_begin0
	.quad	.Ltmp160-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp167-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp171-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp174-.Lfunc_begin0
	.quad	.Ltmp177-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp179-.Lfunc_begin0
	.quad	.Ltmp180-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp182-.Lfunc_begin0
	.quad	.Ltmp185-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp186-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp192-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp194-.Lfunc_begin0
	.quad	.Ltmp195-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp197-.Lfunc_begin0
	.quad	.Ltmp198-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp200-.Lfunc_begin0
	.quad	.Ltmp201-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp203-.Lfunc_begin0
	.quad	.Ltmp205-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Ltmp209-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp211-.Lfunc_begin0
	.quad	.Ltmp212-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp214-.Lfunc_begin0
	.quad	.Ltmp215-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp217-.Lfunc_begin0
	.quad	.Ltmp218-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp220-.Lfunc_begin0
	.quad	.Ltmp221-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp223-.Lfunc_begin0
	.quad	.Ltmp224-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp226-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp228-.Lfunc_begin0
	.quad	.Ltmp229-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp231-.Lfunc_begin0
	.quad	.Ltmp232-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp234-.Lfunc_begin0
	.quad	.Ltmp235-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp237-.Lfunc_begin0
	.quad	.Ltmp238-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp240-.Lfunc_begin0
	.quad	.Ltmp242-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp244-.Lfunc_begin0
	.quad	.Ltmp245-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp247-.Lfunc_begin0
	.quad	.Ltmp248-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp250-.Lfunc_begin0
	.quad	.Ltmp251-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp253-.Lfunc_begin0
	.quad	.Ltmp254-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp256-.Lfunc_begin0
	.quad	.Ltmp257-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc19:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp59-.Lfunc_begin0
	.quad	.Ltmp105-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp224-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp257-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc20:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp60-.Lfunc_begin0
	.quad	.Ltmp61-.Lfunc_begin0
	.short	2
	.byte	124
	.byte	0
	.quad	.Ltmp61-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp150-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp154-.Lfunc_begin0
	.quad	.Ltmp155-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp159-.Lfunc_begin0
	.quad	.Ltmp160-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp167-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp171-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp174-.Lfunc_begin0
	.quad	.Ltmp177-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp179-.Lfunc_begin0
	.quad	.Ltmp180-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp182-.Lfunc_begin0
	.quad	.Ltmp185-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp186-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp192-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp194-.Lfunc_begin0
	.quad	.Ltmp195-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp197-.Lfunc_begin0
	.quad	.Ltmp198-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp200-.Lfunc_begin0
	.quad	.Ltmp201-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp203-.Lfunc_begin0
	.quad	.Ltmp205-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Ltmp209-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp211-.Lfunc_begin0
	.quad	.Ltmp212-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp214-.Lfunc_begin0
	.quad	.Ltmp215-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp217-.Lfunc_begin0
	.quad	.Ltmp218-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp220-.Lfunc_begin0
	.quad	.Ltmp221-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp223-.Lfunc_begin0
	.quad	.Ltmp224-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp225-.Lfunc_begin0
	.quad	.Ltmp226-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp228-.Lfunc_begin0
	.quad	.Ltmp229-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp231-.Lfunc_begin0
	.quad	.Ltmp232-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp234-.Lfunc_begin0
	.quad	.Ltmp235-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp237-.Lfunc_begin0
	.quad	.Ltmp238-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp240-.Lfunc_begin0
	.quad	.Ltmp242-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp244-.Lfunc_begin0
	.quad	.Ltmp245-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp247-.Lfunc_begin0
	.quad	.Ltmp248-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp250-.Lfunc_begin0
	.quad	.Ltmp251-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp253-.Lfunc_begin0
	.quad	.Ltmp254-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp256-.Lfunc_begin0
	.quad	.Ltmp257-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc21:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin1-.Lfunc_begin0
	.quad	.Ltmp272-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp272-.Lfunc_begin0
	.quad	.Ltmp361-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp361-.Lfunc_begin0
	.quad	.Ltmp362-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp362-.Lfunc_begin0
	.quad	.Ltmp365-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp365-.Lfunc_begin0
	.quad	.Ltmp366-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp366-.Lfunc_begin0
	.quad	.Lfunc_end1-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc22:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin1-.Lfunc_begin0
	.quad	.Ltmp315-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp315-.Lfunc_begin0
	.quad	.Ltmp355-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp355-.Lfunc_begin0
	.quad	.Ltmp369-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp369-.Lfunc_begin0
	.quad	.Ltmp370-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp370-.Lfunc_begin0
	.quad	.Ltmp394-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Lfunc_end1-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc23:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin1-.Lfunc_begin0
	.quad	.Ltmp269-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp269-.Lfunc_begin0
	.quad	.Ltmp361-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp361-.Lfunc_begin0
	.quad	.Ltmp363-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp363-.Lfunc_begin0
	.quad	.Ltmp365-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp365-.Lfunc_begin0
	.quad	.Ltmp367-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp367-.Lfunc_begin0
	.quad	.Lfunc_end1-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc24:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin1-.Lfunc_begin0
	.quad	.Ltmp264-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp264-.Lfunc_begin0
	.quad	.Ltmp361-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp361-.Lfunc_begin0
	.quad	.Ltmp364-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp364-.Lfunc_begin0
	.quad	.Ltmp365-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp365-.Lfunc_begin0
	.quad	.Ltmp368-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp368-.Lfunc_begin0
	.quad	.Lfunc_end1-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc25:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp264-.Lfunc_begin0
	.quad	.Ltmp268-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	0
	.quad	0
.Ldebug_loc26:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp269-.Lfunc_begin0
	.quad	.Ltmp277-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	0
	.quad	0
.Ldebug_loc27:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp274-.Lfunc_begin0
	.quad	.Ltmp279-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	0
	.quad	0
.Ldebug_loc28:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp280-.Lfunc_begin0
	.quad	.Ltmp313-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp358-.Lfunc_begin0
	.quad	.Ltmp359-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp370-.Lfunc_begin0
	.quad	.Ltmp371-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp372-.Lfunc_begin0
	.quad	.Ltmp373-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp374-.Lfunc_begin0
	.quad	.Ltmp375-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp376-.Lfunc_begin0
	.quad	.Ltmp377-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp378-.Lfunc_begin0
	.quad	.Ltmp379-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp380-.Lfunc_begin0
	.quad	.Ltmp381-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp382-.Lfunc_begin0
	.quad	.Ltmp383-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp384-.Lfunc_begin0
	.quad	.Ltmp385-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp386-.Lfunc_begin0
	.quad	.Ltmp387-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp388-.Lfunc_begin0
	.quad	.Ltmp389-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp390-.Lfunc_begin0
	.quad	.Ltmp391-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp392-.Lfunc_begin0
	.quad	.Ltmp393-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	0
	.quad	0
.Ldebug_loc29:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp309-.Lfunc_begin0
	.quad	.Ltmp310-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp323-.Lfunc_begin0
	.quad	.Ltmp355-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp395-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp404-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp409-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp418-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp423-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp427-.Lfunc_begin0
	.quad	.Ltmp431-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp434-.Lfunc_begin0
	.quad	.Ltmp437-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp439-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp442-.Lfunc_begin0
	.quad	.Ltmp444-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp448-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp450-.Lfunc_begin0
	.quad	.Ltmp451-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp453-.Lfunc_begin0
	.quad	.Ltmp455-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp457-.Lfunc_begin0
	.quad	.Ltmp458-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp460-.Lfunc_begin0
	.quad	.Ltmp461-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp463-.Lfunc_begin0
	.quad	.Ltmp464-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp466-.Lfunc_begin0
	.quad	.Ltmp467-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp469-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp471-.Lfunc_begin0
	.quad	.Ltmp472-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp474-.Lfunc_begin0
	.quad	.Ltmp476-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp478-.Lfunc_begin0
	.quad	.Ltmp479-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp481-.Lfunc_begin0
	.quad	.Ltmp482-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp484-.Lfunc_begin0
	.quad	.Ltmp485-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc30:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp310-.Lfunc_begin0
	.quad	.Ltmp339-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp398-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp402-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp403-.Lfunc_begin0
	.quad	.Ltmp407-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp412-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp416-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp417-.Lfunc_begin0
	.quad	.Ltmp421-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp426-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp427-.Lfunc_begin0
	.quad	.Ltmp429-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp430-.Lfunc_begin0
	.quad	.Ltmp433-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp441-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc31:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp311-.Lfunc_begin0
	.quad	.Ltmp353-.Lfunc_begin0
	.short	1
	.byte	92
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp444-.Lfunc_begin0
	.short	1
	.byte	92
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp467-.Lfunc_begin0
	.short	1
	.byte	92
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp485-.Lfunc_begin0
	.short	1
	.byte	92
	.quad	0
	.quad	0
.Ldebug_loc32:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp312-.Lfunc_begin0
	.quad	.Ltmp355-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp396-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp400-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp403-.Lfunc_begin0
	.quad	.Ltmp405-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp410-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp414-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp417-.Lfunc_begin0
	.quad	.Ltmp419-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp424-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp427-.Lfunc_begin0
	.quad	.Ltmp428-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp430-.Lfunc_begin0
	.quad	.Ltmp432-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp440-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp442-.Lfunc_begin0
	.quad	.Ltmp443-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp449-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp450-.Lfunc_begin0
	.quad	.Ltmp452-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp454-.Lfunc_begin0
	.quad	.Ltmp456-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp457-.Lfunc_begin0
	.quad	.Ltmp459-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp460-.Lfunc_begin0
	.quad	.Ltmp462-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp463-.Lfunc_begin0
	.quad	.Ltmp465-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp470-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp471-.Lfunc_begin0
	.quad	.Ltmp473-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp475-.Lfunc_begin0
	.quad	.Ltmp477-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp478-.Lfunc_begin0
	.quad	.Ltmp480-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp481-.Lfunc_begin0
	.quad	.Ltmp483-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc33:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp313-.Lfunc_begin0
	.quad	.Ltmp314-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp323-.Lfunc_begin0
	.quad	.Ltmp355-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp395-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp404-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp409-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp418-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp423-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp427-.Lfunc_begin0
	.quad	.Ltmp431-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp434-.Lfunc_begin0
	.quad	.Ltmp437-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp439-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp442-.Lfunc_begin0
	.quad	.Ltmp444-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp448-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp450-.Lfunc_begin0
	.quad	.Ltmp451-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp453-.Lfunc_begin0
	.quad	.Ltmp455-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp457-.Lfunc_begin0
	.quad	.Ltmp458-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp460-.Lfunc_begin0
	.quad	.Ltmp461-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp463-.Lfunc_begin0
	.quad	.Ltmp464-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp466-.Lfunc_begin0
	.quad	.Ltmp467-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp469-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp471-.Lfunc_begin0
	.quad	.Ltmp472-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp474-.Lfunc_begin0
	.quad	.Ltmp476-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp478-.Lfunc_begin0
	.quad	.Ltmp479-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp481-.Lfunc_begin0
	.quad	.Ltmp482-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp484-.Lfunc_begin0
	.quad	.Ltmp485-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc34:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp314-.Lfunc_begin0
	.quad	.Ltmp334-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp397-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp401-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp403-.Lfunc_begin0
	.quad	.Ltmp406-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp411-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp415-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp417-.Lfunc_begin0
	.quad	.Ltmp420-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp425-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc35:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp315-.Lfunc_begin0
	.quad	.Ltmp316-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp323-.Lfunc_begin0
	.quad	.Ltmp355-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp395-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp404-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp409-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp418-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp423-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp427-.Lfunc_begin0
	.quad	.Ltmp431-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp434-.Lfunc_begin0
	.quad	.Ltmp437-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp439-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp442-.Lfunc_begin0
	.quad	.Ltmp444-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp448-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp450-.Lfunc_begin0
	.quad	.Ltmp451-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp453-.Lfunc_begin0
	.quad	.Ltmp455-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp457-.Lfunc_begin0
	.quad	.Ltmp458-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp460-.Lfunc_begin0
	.quad	.Ltmp461-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp463-.Lfunc_begin0
	.quad	.Ltmp464-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp466-.Lfunc_begin0
	.quad	.Ltmp467-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp469-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp471-.Lfunc_begin0
	.quad	.Ltmp472-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp474-.Lfunc_begin0
	.quad	.Ltmp476-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp478-.Lfunc_begin0
	.quad	.Ltmp479-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp481-.Lfunc_begin0
	.quad	.Ltmp482-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp484-.Lfunc_begin0
	.quad	.Ltmp485-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc36:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp316-.Lfunc_begin0
	.quad	.Ltmp319-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp323-.Lfunc_begin0
	.quad	.Ltmp355-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp395-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp404-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp409-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp418-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp423-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp427-.Lfunc_begin0
	.quad	.Ltmp431-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp434-.Lfunc_begin0
	.quad	.Ltmp437-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp439-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp442-.Lfunc_begin0
	.quad	.Ltmp444-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp448-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp450-.Lfunc_begin0
	.quad	.Ltmp451-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp453-.Lfunc_begin0
	.quad	.Ltmp455-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp457-.Lfunc_begin0
	.quad	.Ltmp458-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp460-.Lfunc_begin0
	.quad	.Ltmp461-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp463-.Lfunc_begin0
	.quad	.Ltmp464-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp466-.Lfunc_begin0
	.quad	.Ltmp467-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp469-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp471-.Lfunc_begin0
	.quad	.Ltmp472-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp474-.Lfunc_begin0
	.quad	.Ltmp476-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp478-.Lfunc_begin0
	.quad	.Ltmp479-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp481-.Lfunc_begin0
	.quad	.Ltmp482-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp484-.Lfunc_begin0
	.quad	.Ltmp485-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc37:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp317-.Lfunc_begin0
	.quad	.Ltmp354-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp444-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp467-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp485-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc38:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp318-.Lfunc_begin0
	.quad	.Ltmp321-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp323-.Lfunc_begin0
	.quad	.Ltmp355-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp395-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp404-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp409-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp418-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp423-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp427-.Lfunc_begin0
	.quad	.Ltmp431-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp434-.Lfunc_begin0
	.quad	.Ltmp437-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp439-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp442-.Lfunc_begin0
	.quad	.Ltmp444-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp448-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp450-.Lfunc_begin0
	.quad	.Ltmp451-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp453-.Lfunc_begin0
	.quad	.Ltmp455-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp457-.Lfunc_begin0
	.quad	.Ltmp458-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp460-.Lfunc_begin0
	.quad	.Ltmp461-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp463-.Lfunc_begin0
	.quad	.Ltmp464-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp466-.Lfunc_begin0
	.quad	.Ltmp467-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp469-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp471-.Lfunc_begin0
	.quad	.Ltmp472-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp474-.Lfunc_begin0
	.quad	.Ltmp476-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp478-.Lfunc_begin0
	.quad	.Ltmp479-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp481-.Lfunc_begin0
	.quad	.Ltmp482-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp484-.Lfunc_begin0
	.quad	.Ltmp485-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc39:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp319-.Lfunc_begin0
	.quad	.Ltmp320-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp323-.Lfunc_begin0
	.quad	.Ltmp355-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp395-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp404-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp409-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp418-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp423-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp427-.Lfunc_begin0
	.quad	.Ltmp431-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp434-.Lfunc_begin0
	.quad	.Ltmp437-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp439-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp442-.Lfunc_begin0
	.quad	.Ltmp444-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp448-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp450-.Lfunc_begin0
	.quad	.Ltmp451-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp453-.Lfunc_begin0
	.quad	.Ltmp455-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp457-.Lfunc_begin0
	.quad	.Ltmp458-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp460-.Lfunc_begin0
	.quad	.Ltmp461-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp463-.Lfunc_begin0
	.quad	.Ltmp464-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp466-.Lfunc_begin0
	.quad	.Ltmp467-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp469-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp471-.Lfunc_begin0
	.quad	.Ltmp472-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp474-.Lfunc_begin0
	.quad	.Ltmp476-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp478-.Lfunc_begin0
	.quad	.Ltmp479-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp481-.Lfunc_begin0
	.quad	.Ltmp482-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp484-.Lfunc_begin0
	.quad	.Ltmp485-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc40:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp320-.Lfunc_begin0
	.quad	.Ltmp340-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp435-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp442-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc41:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp321-.Lfunc_begin0
	.quad	.Ltmp322-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp322-.Lfunc_begin0
	.quad	.Ltmp355-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp394-.Lfunc_begin0
	.quad	.Ltmp395-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp399-.Lfunc_begin0
	.quad	.Ltmp404-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp408-.Lfunc_begin0
	.quad	.Ltmp409-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp413-.Lfunc_begin0
	.quad	.Ltmp418-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp422-.Lfunc_begin0
	.quad	.Ltmp423-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp427-.Lfunc_begin0
	.quad	.Ltmp431-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp434-.Lfunc_begin0
	.quad	.Ltmp437-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp438-.Lfunc_begin0
	.quad	.Ltmp439-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp442-.Lfunc_begin0
	.quad	.Ltmp444-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp447-.Lfunc_begin0
	.quad	.Ltmp448-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp450-.Lfunc_begin0
	.quad	.Ltmp451-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp453-.Lfunc_begin0
	.quad	.Ltmp455-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp457-.Lfunc_begin0
	.quad	.Ltmp458-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp460-.Lfunc_begin0
	.quad	.Ltmp461-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp463-.Lfunc_begin0
	.quad	.Ltmp464-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp466-.Lfunc_begin0
	.quad	.Ltmp467-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp468-.Lfunc_begin0
	.quad	.Ltmp469-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp471-.Lfunc_begin0
	.quad	.Ltmp472-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp474-.Lfunc_begin0
	.quad	.Ltmp476-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp478-.Lfunc_begin0
	.quad	.Ltmp479-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp481-.Lfunc_begin0
	.quad	.Ltmp482-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp484-.Lfunc_begin0
	.quad	.Ltmp485-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc42:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin2-.Lfunc_begin0
	.quad	.Ltmp497-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp497-.Lfunc_begin0
	.quad	.Ltmp545-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp545-.Lfunc_begin0
	.quad	.Ltmp546-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp546-.Lfunc_begin0
	.quad	.Ltmp549-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp549-.Lfunc_begin0
	.quad	.Ltmp550-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp550-.Lfunc_begin0
	.quad	.Lfunc_end2-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc43:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin2-.Lfunc_begin0
	.quad	.Ltmp522-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp522-.Lfunc_begin0
	.quad	.Ltmp542-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp542-.Lfunc_begin0
	.quad	.Ltmp553-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp553-.Lfunc_begin0
	.quad	.Ltmp554-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp554-.Lfunc_begin0
	.quad	.Ltmp563-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp563-.Lfunc_begin0
	.quad	.Lfunc_end2-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc44:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin2-.Lfunc_begin0
	.quad	.Ltmp492-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp492-.Lfunc_begin0
	.quad	.Ltmp545-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp545-.Lfunc_begin0
	.quad	.Ltmp547-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp547-.Lfunc_begin0
	.quad	.Ltmp549-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp549-.Lfunc_begin0
	.quad	.Ltmp551-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp551-.Lfunc_begin0
	.quad	.Lfunc_end2-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc45:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin2-.Lfunc_begin0
	.quad	.Ltmp496-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp496-.Lfunc_begin0
	.quad	.Ltmp545-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp545-.Lfunc_begin0
	.quad	.Ltmp548-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp548-.Lfunc_begin0
	.quad	.Ltmp549-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp549-.Lfunc_begin0
	.quad	.Ltmp552-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp552-.Lfunc_begin0
	.quad	.Lfunc_end2-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc46:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp492-.Lfunc_begin0
	.quad	.Ltmp501-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	0
	.quad	0
.Ldebug_loc47:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp498-.Lfunc_begin0
	.quad	.Ltmp509-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	.Ltmp554-.Lfunc_begin0
	.quad	.Ltmp555-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	.Ltmp556-.Lfunc_begin0
	.quad	.Ltmp557-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	.Ltmp558-.Lfunc_begin0
	.quad	.Ltmp559-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	0
	.quad	0
.Ldebug_loc48:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp516-.Lfunc_begin0
	.quad	.Ltmp542-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp563-.Lfunc_begin0
	.quad	.Ltmp564-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp566-.Lfunc_begin0
	.quad	.Ltmp567-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp570-.Lfunc_begin0
	.quad	.Ltmp571-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp575-.Lfunc_begin0
	.quad	.Ltmp576-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp579-.Lfunc_begin0
	.quad	.Ltmp580-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp585-.Lfunc_begin0
	.quad	.Ltmp586-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp589-.Lfunc_begin0
	.quad	.Ltmp590-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp593-.Lfunc_begin0
	.quad	.Ltmp594-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp597-.Lfunc_begin0
	.quad	.Ltmp598-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp603-.Lfunc_begin0
	.quad	.Ltmp605-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp607-.Lfunc_begin0
	.quad	.Ltmp609-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp614-.Lfunc_begin0
	.quad	.Ltmp615-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp618-.Lfunc_begin0
	.quad	.Ltmp619-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc49:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp517-.Lfunc_begin0
	.quad	.Ltmp541-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	.Ltmp563-.Lfunc_begin0
	.quad	.Ltmp582-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	.Ltmp585-.Lfunc_begin0
	.quad	.Ltmp623-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc50:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp518-.Lfunc_begin0
	.quad	.Ltmp542-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp563-.Lfunc_begin0
	.quad	.Ltmp577-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp579-.Lfunc_begin0
	.quad	.Ltmp582-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp585-.Lfunc_begin0
	.quad	.Ltmp587-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp589-.Lfunc_begin0
	.quad	.Ltmp591-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp593-.Lfunc_begin0
	.quad	.Ltmp595-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp597-.Lfunc_begin0
	.quad	.Ltmp599-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp603-.Lfunc_begin0
	.quad	.Ltmp616-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp618-.Lfunc_begin0
	.quad	.Ltmp620-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	0
	.quad	0
.Ldebug_loc51:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp519-.Lfunc_begin0
	.quad	.Ltmp542-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp563-.Lfunc_begin0
	.quad	.Ltmp565-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp566-.Lfunc_begin0
	.quad	.Ltmp568-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp570-.Lfunc_begin0
	.quad	.Ltmp572-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp575-.Lfunc_begin0
	.quad	.Ltmp578-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp579-.Lfunc_begin0
	.quad	.Ltmp581-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp585-.Lfunc_begin0
	.quad	.Ltmp588-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp589-.Lfunc_begin0
	.quad	.Ltmp592-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp593-.Lfunc_begin0
	.quad	.Ltmp596-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp597-.Lfunc_begin0
	.quad	.Ltmp600-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp603-.Lfunc_begin0
	.quad	.Ltmp606-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp607-.Lfunc_begin0
	.quad	.Ltmp610-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp614-.Lfunc_begin0
	.quad	.Ltmp617-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp618-.Lfunc_begin0
	.quad	.Ltmp621-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc52:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp520-.Lfunc_begin0
	.quad	.Ltmp542-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp563-.Lfunc_begin0
	.quad	.Ltmp569-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp570-.Lfunc_begin0
	.quad	.Ltmp573-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp575-.Lfunc_begin0
	.quad	.Ltmp582-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp585-.Lfunc_begin0
	.quad	.Ltmp602-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp603-.Lfunc_begin0
	.quad	.Ltmp604-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp607-.Lfunc_begin0
	.quad	.Ltmp608-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp614-.Lfunc_begin0
	.quad	.Ltmp623-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc53:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp521-.Lfunc_begin0
	.quad	.Ltmp540-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	.Ltmp563-.Lfunc_begin0
	.quad	.Ltmp582-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	.Ltmp585-.Lfunc_begin0
	.quad	.Ltmp623-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc54:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp522-.Lfunc_begin0
	.quad	.Ltmp542-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp563-.Lfunc_begin0
	.quad	.Ltmp574-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp575-.Lfunc_begin0
	.quad	.Ltmp582-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp585-.Lfunc_begin0
	.quad	.Ltmp612-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp614-.Lfunc_begin0
	.quad	.Ltmp623-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc55:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin3-.Lfunc_begin0
	.quad	.Ltmp635-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp635-.Lfunc_begin0
	.quad	.Ltmp681-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp681-.Lfunc_begin0
	.quad	.Ltmp682-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp682-.Lfunc_begin0
	.quad	.Ltmp685-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp685-.Lfunc_begin0
	.quad	.Ltmp686-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp686-.Lfunc_begin0
	.quad	.Lfunc_end3-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc56:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin3-.Lfunc_begin0
	.quad	.Ltmp660-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp660-.Lfunc_begin0
	.quad	.Ltmp678-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp678-.Lfunc_begin0
	.quad	.Ltmp689-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp689-.Lfunc_begin0
	.quad	.Ltmp690-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp690-.Lfunc_begin0
	.quad	.Ltmp699-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp699-.Lfunc_begin0
	.quad	.Lfunc_end3-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc57:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin3-.Lfunc_begin0
	.quad	.Ltmp634-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp634-.Lfunc_begin0
	.quad	.Ltmp681-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp681-.Lfunc_begin0
	.quad	.Ltmp683-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp683-.Lfunc_begin0
	.quad	.Ltmp685-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp685-.Lfunc_begin0
	.quad	.Ltmp687-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp687-.Lfunc_begin0
	.quad	.Lfunc_end3-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc58:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin3-.Lfunc_begin0
	.quad	.Ltmp630-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp630-.Lfunc_begin0
	.quad	.Ltmp681-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp681-.Lfunc_begin0
	.quad	.Ltmp684-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp684-.Lfunc_begin0
	.quad	.Ltmp685-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp685-.Lfunc_begin0
	.quad	.Ltmp688-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp688-.Lfunc_begin0
	.quad	.Lfunc_end3-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc59:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp630-.Lfunc_begin0
	.quad	.Ltmp639-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	0
	.quad	0
.Ldebug_loc60:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp636-.Lfunc_begin0
	.quad	.Ltmp647-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	.Ltmp690-.Lfunc_begin0
	.quad	.Ltmp691-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	.Ltmp692-.Lfunc_begin0
	.quad	.Ltmp693-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	.Ltmp694-.Lfunc_begin0
	.quad	.Ltmp695-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	0
	.quad	0
.Ldebug_loc61:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp654-.Lfunc_begin0
	.quad	.Ltmp675-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp699-.Lfunc_begin0
	.quad	.Ltmp700-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp703-.Lfunc_begin0
	.quad	.Ltmp704-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp706-.Lfunc_begin0
	.quad	.Ltmp707-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp711-.Lfunc_begin0
	.quad	.Ltmp712-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp715-.Lfunc_begin0
	.quad	.Ltmp716-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp721-.Lfunc_begin0
	.quad	.Ltmp722-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp726-.Lfunc_begin0
	.quad	.Ltmp728-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp730-.Lfunc_begin0
	.quad	.Ltmp732-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp734-.Lfunc_begin0
	.quad	.Ltmp735-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp738-.Lfunc_begin0
	.quad	.Ltmp740-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp742-.Lfunc_begin0
	.quad	.Ltmp744-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp749-.Lfunc_begin0
	.quad	.Ltmp750-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc62:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp655-.Lfunc_begin0
	.quad	.Ltmp677-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	.Ltmp699-.Lfunc_begin0
	.quad	.Ltmp718-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	.Ltmp721-.Lfunc_begin0
	.quad	.Ltmp725-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	.Ltmp726-.Lfunc_begin0
	.quad	.Ltmp754-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc63:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp656-.Lfunc_begin0
	.quad	.Ltmp675-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp699-.Lfunc_begin0
	.quad	.Ltmp713-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp715-.Lfunc_begin0
	.quad	.Ltmp718-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp721-.Lfunc_begin0
	.quad	.Ltmp723-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp726-.Lfunc_begin0
	.quad	.Ltmp736-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp738-.Lfunc_begin0
	.quad	.Ltmp751-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	0
	.quad	0
.Ldebug_loc64:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp657-.Lfunc_begin0
	.quad	.Ltmp675-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp699-.Lfunc_begin0
	.quad	.Ltmp701-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp703-.Lfunc_begin0
	.quad	.Ltmp705-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp706-.Lfunc_begin0
	.quad	.Ltmp708-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp711-.Lfunc_begin0
	.quad	.Ltmp714-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp715-.Lfunc_begin0
	.quad	.Ltmp717-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp721-.Lfunc_begin0
	.quad	.Ltmp724-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp726-.Lfunc_begin0
	.quad	.Ltmp729-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp730-.Lfunc_begin0
	.quad	.Ltmp733-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp734-.Lfunc_begin0
	.quad	.Ltmp737-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp738-.Lfunc_begin0
	.quad	.Ltmp741-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp742-.Lfunc_begin0
	.quad	.Ltmp745-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp749-.Lfunc_begin0
	.quad	.Ltmp752-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc65:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp658-.Lfunc_begin0
	.quad	.Ltmp675-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp699-.Lfunc_begin0
	.quad	.Ltmp702-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp703-.Lfunc_begin0
	.quad	.Ltmp709-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp711-.Lfunc_begin0
	.quad	.Ltmp718-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp721-.Lfunc_begin0
	.quad	.Ltmp725-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp726-.Lfunc_begin0
	.quad	.Ltmp727-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp730-.Lfunc_begin0
	.quad	.Ltmp731-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp734-.Lfunc_begin0
	.quad	.Ltmp739-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp742-.Lfunc_begin0
	.quad	.Ltmp743-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp749-.Lfunc_begin0
	.quad	.Ltmp754-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc66:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp659-.Lfunc_begin0
	.quad	.Ltmp676-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	.Ltmp699-.Lfunc_begin0
	.quad	.Ltmp718-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	.Ltmp721-.Lfunc_begin0
	.quad	.Ltmp725-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	.Ltmp726-.Lfunc_begin0
	.quad	.Ltmp754-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc67:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp660-.Lfunc_begin0
	.quad	.Ltmp675-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp699-.Lfunc_begin0
	.quad	.Ltmp710-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp711-.Lfunc_begin0
	.quad	.Ltmp718-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp721-.Lfunc_begin0
	.quad	.Ltmp725-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp726-.Lfunc_begin0
	.quad	.Ltmp747-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp749-.Lfunc_begin0
	.quad	.Ltmp754-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc68:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin4-.Lfunc_begin0
	.quad	.Ltmp766-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp766-.Lfunc_begin0
	.quad	.Ltmp813-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp813-.Lfunc_begin0
	.quad	.Ltmp814-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp814-.Lfunc_begin0
	.quad	.Ltmp817-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	.Ltmp817-.Lfunc_begin0
	.quad	.Ltmp818-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp818-.Lfunc_begin0
	.quad	.Lfunc_end4-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc69:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin4-.Lfunc_begin0
	.quad	.Ltmp791-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp791-.Lfunc_begin0
	.quad	.Ltmp810-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp810-.Lfunc_begin0
	.quad	.Ltmp821-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp821-.Lfunc_begin0
	.quad	.Ltmp822-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp822-.Lfunc_begin0
	.quad	.Ltmp831-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp831-.Lfunc_begin0
	.quad	.Lfunc_end4-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc70:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin4-.Lfunc_begin0
	.quad	.Ltmp761-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp761-.Lfunc_begin0
	.quad	.Ltmp813-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp813-.Lfunc_begin0
	.quad	.Ltmp815-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp815-.Lfunc_begin0
	.quad	.Ltmp817-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp817-.Lfunc_begin0
	.quad	.Ltmp819-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp819-.Lfunc_begin0
	.quad	.Lfunc_end4-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc71:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin4-.Lfunc_begin0
	.quad	.Ltmp765-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp765-.Lfunc_begin0
	.quad	.Ltmp813-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp813-.Lfunc_begin0
	.quad	.Ltmp816-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp816-.Lfunc_begin0
	.quad	.Ltmp817-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	.Ltmp817-.Lfunc_begin0
	.quad	.Ltmp820-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp820-.Lfunc_begin0
	.quad	.Lfunc_end4-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc72:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp761-.Lfunc_begin0
	.quad	.Ltmp770-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	0
	.quad	0
.Ldebug_loc73:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp767-.Lfunc_begin0
	.quad	.Ltmp778-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	.Ltmp822-.Lfunc_begin0
	.quad	.Ltmp823-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	.Ltmp824-.Lfunc_begin0
	.quad	.Ltmp825-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	.Ltmp826-.Lfunc_begin0
	.quad	.Ltmp827-.Lfunc_begin0
	.short	1
	.byte	88
	.quad	0
	.quad	0
.Ldebug_loc74:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp785-.Lfunc_begin0
	.quad	.Ltmp807-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp831-.Lfunc_begin0
	.quad	.Ltmp832-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp834-.Lfunc_begin0
	.quad	.Ltmp835-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp838-.Lfunc_begin0
	.quad	.Ltmp839-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp842-.Lfunc_begin0
	.quad	.Ltmp843-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp847-.Lfunc_begin0
	.quad	.Ltmp848-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp853-.Lfunc_begin0
	.quad	.Ltmp854-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp857-.Lfunc_begin0
	.quad	.Ltmp858-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp863-.Lfunc_begin0
	.quad	.Ltmp865-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp869-.Lfunc_begin0
	.quad	.Ltmp870-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp873-.Lfunc_begin0
	.quad	.Ltmp874-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	.Ltmp877-.Lfunc_begin0
	.quad	.Ltmp878-.Lfunc_begin0
	.short	2
	.byte	122
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc75:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp786-.Lfunc_begin0
	.quad	.Ltmp809-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	.Ltmp831-.Lfunc_begin0
	.quad	.Ltmp850-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	.Ltmp853-.Lfunc_begin0
	.quad	.Ltmp882-.Lfunc_begin0
	.short	2
	.byte	126
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc76:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp787-.Lfunc_begin0
	.quad	.Ltmp807-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp831-.Lfunc_begin0
	.quad	.Ltmp840-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp842-.Lfunc_begin0
	.quad	.Ltmp850-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp853-.Lfunc_begin0
	.quad	.Ltmp855-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp857-.Lfunc_begin0
	.quad	.Ltmp859-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp863-.Lfunc_begin0
	.quad	.Ltmp871-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp873-.Lfunc_begin0
	.quad	.Ltmp875-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	.Ltmp877-.Lfunc_begin0
	.quad	.Ltmp879-.Lfunc_begin0
	.short	1
	.byte	91
	.quad	0
	.quad	0
.Ldebug_loc77:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp788-.Lfunc_begin0
	.quad	.Ltmp807-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp831-.Lfunc_begin0
	.quad	.Ltmp833-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp834-.Lfunc_begin0
	.quad	.Ltmp836-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp838-.Lfunc_begin0
	.quad	.Ltmp841-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp842-.Lfunc_begin0
	.quad	.Ltmp844-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp847-.Lfunc_begin0
	.quad	.Ltmp849-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp853-.Lfunc_begin0
	.quad	.Ltmp856-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp857-.Lfunc_begin0
	.quad	.Ltmp860-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp863-.Lfunc_begin0
	.quad	.Ltmp866-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp869-.Lfunc_begin0
	.quad	.Ltmp872-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp873-.Lfunc_begin0
	.quad	.Ltmp876-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp877-.Lfunc_begin0
	.quad	.Ltmp880-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc78:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp789-.Lfunc_begin0
	.quad	.Ltmp807-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp831-.Lfunc_begin0
	.quad	.Ltmp837-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp838-.Lfunc_begin0
	.quad	.Ltmp845-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp847-.Lfunc_begin0
	.quad	.Ltmp850-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp853-.Lfunc_begin0
	.quad	.Ltmp862-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp863-.Lfunc_begin0
	.quad	.Ltmp864-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	.Ltmp869-.Lfunc_begin0
	.quad	.Ltmp882-.Lfunc_begin0
	.short	2
	.byte	121
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc79:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp790-.Lfunc_begin0
	.quad	.Ltmp808-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	.Ltmp831-.Lfunc_begin0
	.quad	.Ltmp850-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	.Ltmp853-.Lfunc_begin0
	.quad	.Ltmp882-.Lfunc_begin0
	.short	2
	.byte	115
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc80:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp791-.Lfunc_begin0
	.quad	.Ltmp807-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp831-.Lfunc_begin0
	.quad	.Ltmp846-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp847-.Lfunc_begin0
	.quad	.Ltmp850-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp853-.Lfunc_begin0
	.quad	.Ltmp867-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	.Ltmp869-.Lfunc_begin0
	.quad	.Ltmp882-.Lfunc_begin0
	.short	2
	.byte	116
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc81:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin7-.Lfunc_begin0
	.quad	.Ltmp888-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp888-.Lfunc_begin0
	.quad	.Lfunc_end7-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc82:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin7-.Lfunc_begin0
	.quad	.Ltmp889-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp889-.Lfunc_begin0
	.quad	.Lfunc_end7-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc83:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin7-.Lfunc_begin0
	.quad	.Ltmp890-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp890-.Lfunc_begin0
	.quad	.Lfunc_end7-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc84:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin7-.Lfunc_begin0
	.quad	.Ltmp891-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp891-.Lfunc_begin0
	.quad	.Lfunc_end7-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc85:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin9-.Lfunc_begin0
	.quad	.Ltmp894-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp894-.Lfunc_begin0
	.quad	.Lfunc_end9-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc86:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin9-.Lfunc_begin0
	.quad	.Ltmp895-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp895-.Lfunc_begin0
	.quad	.Lfunc_end9-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc87:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin9-.Lfunc_begin0
	.quad	.Ltmp896-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp896-.Lfunc_begin0
	.quad	.Lfunc_end9-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc88:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin9-.Lfunc_begin0
	.quad	.Ltmp897-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	.Ltmp897-.Lfunc_begin0
	.quad	.Lfunc_end9-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	82
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc89:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin11-.Lfunc_begin0
	.quad	.Ltmp900-.Lfunc_begin0
	.short	1
	.byte	85
	.quad	.Ltmp900-.Lfunc_begin0
	.quad	.Lfunc_end11-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	85
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc90:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin11-.Lfunc_begin0
	.quad	.Ltmp901-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp901-.Lfunc_begin0
	.quad	.Lfunc_end11-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc91:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin13-.Lfunc_begin0
	.quad	.Ltmp903-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	0
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc92:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin14-.Lfunc_begin0
	.quad	.Ltmp905-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	1
	.byte	159
	.quad	.Ltmp905-.Lfunc_begin0
	.quad	.Ltmp906-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	3
	.byte	159
	.quad	.Ltmp906-.Lfunc_begin0
	.quad	.Ltmp907-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	5
	.byte	159
	.quad	.Ltmp907-.Lfunc_begin0
	.quad	.Ltmp908-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	7
	.byte	159
	.quad	.Ltmp908-.Lfunc_begin0
	.quad	.Lfunc_end14-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	8
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc93:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin14-.Lfunc_begin0
	.quad	.Ltmp908-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	3
	.byte	159
	.quad	.Ltmp908-.Lfunc_begin0
	.quad	.Lfunc_end14-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	4
	.byte	159
	.quad	0
	.quad	0
	.section	.debug_abbrev,"",@progbits
	.byte	1
	.byte	17
	.byte	1
	.byte	37
	.byte	14
	.byte	19
	.byte	5
	.byte	3
	.byte	14
	.byte	16
	.byte	23
	.byte	27
	.byte	14
	.ascii	"\264B"
	.byte	25
	.byte	17
	.byte	1
	.byte	85
	.byte	23
	.byte	0
	.byte	0
	.byte	2
	.byte	46
	.byte	1
	.byte	17
	.byte	1
	.byte	18
	.byte	6
	.byte	64
	.byte	24
	.byte	3
	.byte	14
	.byte	39
	.byte	25
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	3
	.byte	5
	.byte	0
	.byte	2
	.byte	23
	.byte	3
	.byte	14
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	4
	.byte	52
	.byte	0
	.byte	2
	.byte	23
	.byte	3
	.byte	14
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	5
	.byte	46
	.byte	1
	.byte	17
	.byte	1
	.byte	18
	.byte	6
	.byte	64
	.byte	24
	.byte	3
	.byte	14
	.byte	39
	.byte	25
	.byte	54
	.byte	11
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	6
	.byte	5
	.byte	0
	.byte	2
	.byte	24
	.byte	3
	.byte	14
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	7
	.byte	36
	.byte	0
	.byte	3
	.byte	14
	.byte	62
	.byte	11
	.byte	11
	.byte	11
	.byte	0
	.byte	0
	.byte	8
	.byte	15
	.byte	0
	.byte	0
	.byte	0
	.byte	9
	.byte	15
	.byte	0
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0
.Ldebug_info_start0:
	.short	4
	.long	.debug_abbrev
	.byte	8
	.byte	1
	.long	.Linfo_string0
	.short	2
	.long	.Linfo_string1
	.long	.Lline_table_start0
	.long	.Linfo_string2

	.quad	0
	.long	.Ldebug_ranges0
	.byte	2
	.quad	.Lfunc_begin0
	.long	.Lfunc_end0-.Lfunc_begin0
	.byte	5
	.byte	156
	.byte	17
	.ascii	"\220\177"
	.byte	34
	.long	.Linfo_string3

	.long	1567
	.byte	3
	.long	.Ldebug_loc0
	.long	.Linfo_string14
	.long	1574
	.byte	3
	.long	.Ldebug_loc1
	.long	.Linfo_string15
	.long	1574
	.byte	3
	.long	.Ldebug_loc2
	.long	.Linfo_string16
	.long	1567
	.byte	3
	.long	.Ldebug_loc3
	.long	.Linfo_string17
	.long	1574
	.byte	4
	.long	.Ldebug_loc4
	.long	.Linfo_string18
	.long	1567
	.byte	4
	.long	.Ldebug_loc5
	.long	.Linfo_string19
	.long	1567
	.byte	4
	.long	.Ldebug_loc6
	.long	.Linfo_string20
	.long	1567
	.byte	4
	.long	.Ldebug_loc7
	.long	.Linfo_string21
	.long	1567
	.byte	4
	.long	.Ldebug_loc8
	.long	.Linfo_string22
	.long	1574
	.byte	4
	.long	.Ldebug_loc9
	.long	.Linfo_string23
	.long	1574
	.byte	4
	.long	.Ldebug_loc10
	.long	.Linfo_string24
	.long	1567
	.byte	4
	.long	.Ldebug_loc11
	.long	.Linfo_string25
	.long	1575
	.byte	4
	.long	.Ldebug_loc12
	.long	.Linfo_string27
	.long	1574
	.byte	4
	.long	.Ldebug_loc13
	.long	.Linfo_string28
	.long	1574
	.byte	4
	.long	.Ldebug_loc14
	.long	.Linfo_string29
	.long	1575
	.byte	4
	.long	.Ldebug_loc15
	.long	.Linfo_string30
	.long	1574
	.byte	4
	.long	.Ldebug_loc16
	.long	.Linfo_string31
	.long	1574
	.byte	4
	.long	.Ldebug_loc17
	.long	.Linfo_string32
	.long	1575
	.byte	4
	.long	.Ldebug_loc18
	.long	.Linfo_string33
	.long	1574
	.byte	4
	.long	.Ldebug_loc19
	.long	.Linfo_string34
	.long	1574
	.byte	4
	.long	.Ldebug_loc20
	.long	.Linfo_string35
	.long	1575
	.byte	0
	.byte	2
	.quad	.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.byte	5
	.byte	156
	.byte	17
	.ascii	"\220\177"
	.byte	34
	.long	.Linfo_string5

	.long	1567
	.byte	3
	.long	.Ldebug_loc21
	.long	.Linfo_string14
	.long	1574
	.byte	3
	.long	.Ldebug_loc22
	.long	.Linfo_string15
	.long	1574
	.byte	3
	.long	.Ldebug_loc23
	.long	.Linfo_string16
	.long	1567
	.byte	3
	.long	.Ldebug_loc24
	.long	.Linfo_string17
	.long	1574
	.byte	4
	.long	.Ldebug_loc25
	.long	.Linfo_string36
	.long	1567
	.byte	4
	.long	.Ldebug_loc26
	.long	.Linfo_string37
	.long	1567
	.byte	4
	.long	.Ldebug_loc27
	.long	.Linfo_string38
	.long	1567
	.byte	4
	.long	.Ldebug_loc28
	.long	.Linfo_string21
	.long	1567
	.byte	4
	.long	.Ldebug_loc29
	.long	.Linfo_string39
	.long	1574
	.byte	4
	.long	.Ldebug_loc30
	.long	.Linfo_string40
	.long	1574
	.byte	4
	.long	.Ldebug_loc31
	.long	.Linfo_string24
	.long	1567
	.byte	4
	.long	.Ldebug_loc32
	.long	.Linfo_string41
	.long	1575
	.byte	4
	.long	.Ldebug_loc33
	.long	.Linfo_string42
	.long	1574
	.byte	4
	.long	.Ldebug_loc34
	.long	.Linfo_string43
	.long	1574
	.byte	4
	.long	.Ldebug_loc35
	.long	.Linfo_string44
	.long	1575
	.byte	4
	.long	.Ldebug_loc36
	.long	.Linfo_string45
	.long	1574
	.byte	4
	.long	.Ldebug_loc37
	.long	.Linfo_string46
	.long	1574
	.byte	4
	.long	.Ldebug_loc38
	.long	.Linfo_string47
	.long	1575
	.byte	4
	.long	.Ldebug_loc39
	.long	.Linfo_string48
	.long	1574
	.byte	4
	.long	.Ldebug_loc40
	.long	.Linfo_string49
	.long	1574
	.byte	4
	.long	.Ldebug_loc41
	.long	.Linfo_string50
	.long	1575
	.byte	0
	.byte	2
	.quad	.Lfunc_begin2
	.long	.Lfunc_end2-.Lfunc_begin2
	.byte	4
	.byte	156
	.byte	17
	.byte	96
	.byte	34
	.long	.Linfo_string6

	.long	1567
	.byte	3
	.long	.Ldebug_loc42
	.long	.Linfo_string14
	.long	1574
	.byte	3
	.long	.Ldebug_loc43
	.long	.Linfo_string15
	.long	1574
	.byte	3
	.long	.Ldebug_loc44
	.long	.Linfo_string16
	.long	1567
	.byte	3
	.long	.Ldebug_loc45
	.long	.Linfo_string17
	.long	1574
	.byte	4
	.long	.Ldebug_loc46
	.long	.Linfo_string51
	.long	1567
	.byte	4
	.long	.Ldebug_loc47
	.long	.Linfo_string52
	.long	1567
	.byte	4
	.long	.Ldebug_loc48
	.long	.Linfo_string53
	.long	1574
	.byte	4
	.long	.Ldebug_loc49
	.long	.Linfo_string54
	.long	1574
	.byte	4
	.long	.Ldebug_loc50
	.long	.Linfo_string24
	.long	1567
	.byte	4
	.long	.Ldebug_loc51
	.long	.Linfo_string55
	.long	1575
	.byte	4
	.long	.Ldebug_loc52
	.long	.Linfo_string56
	.long	1574
	.byte	4
	.long	.Ldebug_loc53
	.long	.Linfo_string57
	.long	1574
	.byte	4
	.long	.Ldebug_loc54
	.long	.Linfo_string58
	.long	1575
	.byte	0
	.byte	2
	.quad	.Lfunc_begin3
	.long	.Lfunc_end3-.Lfunc_begin3
	.byte	4
	.byte	156
	.byte	17
	.byte	96
	.byte	34
	.long	.Linfo_string7

	.long	1567
	.byte	3
	.long	.Ldebug_loc55
	.long	.Linfo_string14
	.long	1574
	.byte	3
	.long	.Ldebug_loc56
	.long	.Linfo_string15
	.long	1574
	.byte	3
	.long	.Ldebug_loc57
	.long	.Linfo_string16
	.long	1567
	.byte	3
	.long	.Ldebug_loc58
	.long	.Linfo_string17
	.long	1574
	.byte	4
	.long	.Ldebug_loc59
	.long	.Linfo_string59
	.long	1567
	.byte	4
	.long	.Ldebug_loc60
	.long	.Linfo_string60
	.long	1567
	.byte	4
	.long	.Ldebug_loc61
	.long	.Linfo_string61
	.long	1574
	.byte	4
	.long	.Ldebug_loc62
	.long	.Linfo_string62
	.long	1574
	.byte	4
	.long	.Ldebug_loc63
	.long	.Linfo_string24
	.long	1567
	.byte	4
	.long	.Ldebug_loc64
	.long	.Linfo_string63
	.long	1575
	.byte	4
	.long	.Ldebug_loc65
	.long	.Linfo_string64
	.long	1574
	.byte	4
	.long	.Ldebug_loc66
	.long	.Linfo_string65
	.long	1574
	.byte	4
	.long	.Ldebug_loc67
	.long	.Linfo_string66
	.long	1575
	.byte	0
	.byte	2
	.quad	.Lfunc_begin4
	.long	.Lfunc_end4-.Lfunc_begin4
	.byte	4
	.byte	156
	.byte	17
	.byte	96
	.byte	34
	.long	.Linfo_string8

	.long	1567
	.byte	3
	.long	.Ldebug_loc68
	.long	.Linfo_string14
	.long	1574
	.byte	3
	.long	.Ldebug_loc69
	.long	.Linfo_string15
	.long	1574
	.byte	3
	.long	.Ldebug_loc70
	.long	.Linfo_string16
	.long	1567
	.byte	3
	.long	.Ldebug_loc71
	.long	.Linfo_string17
	.long	1574
	.byte	4
	.long	.Ldebug_loc72
	.long	.Linfo_string67
	.long	1567
	.byte	4
	.long	.Ldebug_loc73
	.long	.Linfo_string68
	.long	1567
	.byte	4
	.long	.Ldebug_loc74
	.long	.Linfo_string69
	.long	1574
	.byte	4
	.long	.Ldebug_loc75
	.long	.Linfo_string70
	.long	1574
	.byte	4
	.long	.Ldebug_loc76
	.long	.Linfo_string24
	.long	1567
	.byte	4
	.long	.Ldebug_loc77
	.long	.Linfo_string71
	.long	1575
	.byte	4
	.long	.Ldebug_loc78
	.long	.Linfo_string72
	.long	1574
	.byte	4
	.long	.Ldebug_loc79
	.long	.Linfo_string73
	.long	1574
	.byte	4
	.long	.Ldebug_loc80
	.long	.Linfo_string74
	.long	1575
	.byte	0
	.byte	2
	.quad	.Lfunc_begin7
	.long	.Lfunc_end7-.Lfunc_begin7
	.byte	1
	.byte	87
	.long	.Linfo_string9

	.long	1567
	.byte	3
	.long	.Ldebug_loc81
	.long	.Linfo_string25
	.long	1575
	.byte	3
	.long	.Ldebug_loc82
	.long	.Linfo_string29
	.long	1575
	.byte	3
	.long	.Ldebug_loc83
	.long	.Linfo_string32
	.long	1575
	.byte	3
	.long	.Ldebug_loc84
	.long	.Linfo_string35
	.long	1575
	.byte	0
	.byte	2
	.quad	.Lfunc_begin9
	.long	.Lfunc_end9-.Lfunc_begin9
	.byte	1
	.byte	87
	.long	.Linfo_string10

	.long	1567
	.byte	3
	.long	.Ldebug_loc85
	.long	.Linfo_string41
	.long	1575
	.byte	3
	.long	.Ldebug_loc86
	.long	.Linfo_string44
	.long	1575
	.byte	3
	.long	.Ldebug_loc87
	.long	.Linfo_string47
	.long	1575
	.byte	3
	.long	.Ldebug_loc88
	.long	.Linfo_string50
	.long	1575
	.byte	0
	.byte	2
	.quad	.Lfunc_begin11
	.long	.Lfunc_end11-.Lfunc_begin11
	.byte	1
	.byte	87
	.long	.Linfo_string11

	.long	1567
	.byte	3
	.long	.Ldebug_loc89
	.long	.Linfo_string55
	.long	1575
	.byte	3
	.long	.Ldebug_loc90
	.long	.Linfo_string58
	.long	1575
	.byte	0
	.byte	5
	.quad	.Lfunc_begin13
	.long	.Lfunc_end13-.Lfunc_begin13
	.byte	1
	.byte	87
	.long	.Linfo_string12

	.byte	3
	.long	1567
	.byte	6
	.byte	1
	.byte	85
	.long	.Linfo_string63
	.long	1575
	.byte	6
	.byte	1
	.byte	84
	.long	.Linfo_string66
	.long	1575
	.byte	4
	.long	.Ldebug_loc91
	.long	.Linfo_string75
	.long	1567
	.byte	0
	.byte	5
	.quad	.Lfunc_begin14
	.long	.Lfunc_end14-.Lfunc_begin14
	.byte	1
	.byte	87
	.long	.Linfo_string13

	.byte	3
	.long	1567
	.byte	6
	.byte	1
	.byte	85
	.long	.Linfo_string71
	.long	1575
	.byte	6
	.byte	1
	.byte	84
	.long	.Linfo_string74
	.long	1575
	.byte	4
	.long	.Ldebug_loc92
	.long	.Linfo_string76
	.long	1567
	.byte	4
	.long	.Ldebug_loc93
	.long	.Linfo_string75
	.long	1567
	.byte	0
	.byte	7
	.long	.Linfo_string4
	.byte	5
	.byte	4
	.byte	8
	.byte	9
	.long	1580
	.byte	7
	.long	.Linfo_string26
	.byte	4
	.byte	4
	.byte	0
.Ldebug_info_end0:
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.quad	.Lfunc_begin0
	.quad	.Lfunc_end4
	.quad	.Lfunc_begin7
	.quad	.Lfunc_end7
	.quad	.Lfunc_begin9
	.quad	.Lfunc_end9
	.quad	.Lfunc_begin11
	.quad	.Lfunc_end11
	.quad	.Lfunc_begin13
	.quad	.Lfunc_end14
	.quad	0
	.quad	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"TVM"
.Linfo_string1:
	.asciz	"IRModule.CodeGenLLVM"
.Linfo_string2:
	.asciz	"."
.Linfo_string3:
	.asciz	"__tvm_ffi_fused_conv2d_add_relu"
.Linfo_string4:
	.asciz	"int32"
.Linfo_string5:
	.asciz	"__tvm_ffi_fused_matmul_add1_gelu"
.Linfo_string6:
	.asciz	"__tvm_ffi_mean"
.Linfo_string7:
	.asciz	"__tvm_ffi_reshape"
.Linfo_string8:
	.asciz	"__tvm_ffi_transpose"
.Linfo_string9:
	.asciz	"fused_conv2d_add_relu_compute_"
.Linfo_string10:
	.asciz	"fused_matmul_add1_gelu_compute_"
.Linfo_string11:
	.asciz	"mean_compute_"
.Linfo_string12:
	.asciz	"reshape_compute_"
.Linfo_string13:
	.asciz	"transpose_compute_"
.Linfo_string14:
	.asciz	"self_handle"
.Linfo_string15:
	.asciz	"args"
.Linfo_string16:
	.asciz	"num_args"
.Linfo_string17:
	.asciz	"result"
.Linfo_string18:
	.asciz	"p_x.type_index"
.Linfo_string19:
	.asciz	"p_p_conv_weight.type_index"
.Linfo_string20:
	.asciz	"p_lv1.type_index"
.Linfo_string21:
	.asciz	"p_output0.type_index"
.Linfo_string22:
	.asciz	"fused_conv2d_add_relu.p_x_shape"
.Linfo_string23:
	.asciz	"fused_conv2d_add_relu.p_x_strides"
.Linfo_string24:
	.asciz	"dev_id"
.Linfo_string25:
	.asciz	"x"
.Linfo_string26:
	.asciz	"float32"
.Linfo_string27:
	.asciz	"fused_conv2d_add_relu.p_p_conv_weight_shape"
.Linfo_string28:
	.asciz	"fused_conv2d_add_relu.p_p_conv_weight_strides"
.Linfo_string29:
	.asciz	"p_conv_weight"
.Linfo_string30:
	.asciz	"fused_conv2d_add_relu.p_lv1_shape"
.Linfo_string31:
	.asciz	"fused_conv2d_add_relu.p_lv1_strides"
.Linfo_string32:
	.asciz	"lv1"
.Linfo_string33:
	.asciz	"fused_conv2d_add_relu.p_output0_shape"
.Linfo_string34:
	.asciz	"fused_conv2d_add_relu.p_output0_strides"
.Linfo_string35:
	.asciz	"compute"
.Linfo_string36:
	.asciz	"p_lv4.type_index"
.Linfo_string37:
	.asciz	"p_lv5.type_index"
.Linfo_string38:
	.asciz	"p_p_fc_bias.type_index"
.Linfo_string39:
	.asciz	"fused_matmul_add1_gelu.p_lv4_shape"
.Linfo_string40:
	.asciz	"fused_matmul_add1_gelu.p_lv4_strides"
.Linfo_string41:
	.asciz	"lv4"
.Linfo_string42:
	.asciz	"fused_matmul_add1_gelu.p_lv5_shape"
.Linfo_string43:
	.asciz	"fused_matmul_add1_gelu.p_lv5_strides"
.Linfo_string44:
	.asciz	"lv5"
.Linfo_string45:
	.asciz	"fused_matmul_add1_gelu.p_p_fc_bias_shape"
.Linfo_string46:
	.asciz	"fused_matmul_add1_gelu.p_p_fc_bias_strides"
.Linfo_string47:
	.asciz	"p_fc_bias"
.Linfo_string48:
	.asciz	"fused_matmul_add1_gelu.p_output0_shape"
.Linfo_string49:
	.asciz	"fused_matmul_add1_gelu.p_output0_strides"
.Linfo_string50:
	.asciz	"T_multiply"
.Linfo_string51:
	.asciz	"var_lv3.type_index"
.Linfo_string52:
	.asciz	"var_T_divide.type_index"
.Linfo_string53:
	.asciz	"mean.var_lv3_shape"
.Linfo_string54:
	.asciz	"mean.var_lv3_strides"
.Linfo_string55:
	.asciz	"lv3"
.Linfo_string56:
	.asciz	"mean.var_T_divide_shape"
.Linfo_string57:
	.asciz	"mean.var_T_divide_strides"
.Linfo_string58:
	.asciz	"T_divide"
.Linfo_string59:
	.asciz	"var_p_conv_bias.type_index"
.Linfo_string60:
	.asciz	"var_T_reshape.type_index"
.Linfo_string61:
	.asciz	"reshape.var_p_conv_bias_shape"
.Linfo_string62:
	.asciz	"reshape.var_p_conv_bias_strides"
.Linfo_string63:
	.asciz	"p_conv_bias"
.Linfo_string64:
	.asciz	"reshape.var_T_reshape_shape"
.Linfo_string65:
	.asciz	"reshape.var_T_reshape_strides"
.Linfo_string66:
	.asciz	"T_reshape"
.Linfo_string67:
	.asciz	"var_p_fc_weight.type_index"
.Linfo_string68:
	.asciz	"var_T_transpose.type_index"
.Linfo_string69:
	.asciz	"transpose.var_p_fc_weight_shape"
.Linfo_string70:
	.asciz	"transpose.var_p_fc_weight_strides"
.Linfo_string71:
	.asciz	"p_fc_weight"
.Linfo_string72:
	.asciz	"transpose.var_T_transpose_shape"
.Linfo_string73:
	.asciz	"transpose.var_T_transpose_strides"
.Linfo_string74:
	.asciz	"T_transpose"
.Linfo_string75:
	.asciz	"ax1"
.Linfo_string76:
	.asciz	"ax0"
	.section	.debug_pubnames,"",@progbits
	.long	.LpubNames_end0-.LpubNames_start0
.LpubNames_start0:
	.short	2
	.long	.Lcu_begin0
	.long	1588
	.long	42
	.asciz	"__tvm_ffi_fused_conv2d_add_relu"
	.long	343
	.asciz	"__tvm_ffi_fused_matmul_add1_gelu"
	.long	644
	.asciz	"__tvm_ffi_mean"
	.long	840
	.asciz	"__tvm_ffi_reshape"
	.long	1036
	.asciz	"__tvm_ffi_transpose"
	.long	1232
	.asciz	"fused_conv2d_add_relu_compute_"
	.long	1308
	.asciz	"fused_matmul_add1_gelu_compute_"
	.long	1384
	.asciz	"mean_compute_"
	.long	1434
	.asciz	"reshape_compute_"
	.long	1494
	.asciz	"transpose_compute_"
	.long	0
.LpubNames_end0:
	.section	.debug_pubtypes,"",@progbits
	.long	.LpubTypes_end0-.LpubTypes_start0
.LpubTypes_start0:
	.short	2
	.long	.Lcu_begin0
	.long	1588
	.long	1567
	.asciz	"int32"
	.long	1580
	.asciz	"float32"
	.long	0
.LpubTypes_end0:
	.section	".note.GNU-stack","",@progbits
	.section	.debug_line,"",@progbits
.Lline_table_start0:
