	.file	"optimized.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	compare_double, @function
compare_double:
.LFB15:
	.cfi_startproc
	movsd	xmm0, QWORD PTR [rdi]
	movsd	xmm1, QWORD PTR [rsi]
	xor	eax, eax
	comisd	xmm0, xmm1
	seta	al
	xor	edx, edx
	comisd	xmm1, xmm0
	seta	dl
	sub	eax, edx
	ret
	.cfi_endproc
.LFE15:
	.size	compare_double, .-compare_double
	.p2align 4
	.type	lookup, @function
lookup:
.LFB19:
	.cfi_startproc
	mov	r8, rsi
	xor	ecx, ecx
	jmp	.L5
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L6:
	mov	rax, r8
	sub	rax, rcx
	shr	rax
	add	rax, rcx
	cmp	DWORD PTR [rdi+rax*8], edx
	jl	.L11
	mov	r8, rax
.L5:
	cmp	rcx, r8
	jb	.L6
	cmp	rcx, rsi
	jnb	.L10
	lea	rax, [rdi+rcx*8]
	cmp	DWORD PTR [rax], edx
	jne	.L10
	mov	eax, DWORD PTR 4[rax]
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	lea	rcx, 1[rax]
	jmp	.L5
.L10:
	mov	eax, -1
	ret
	.cfi_endproc
.LFE19:
	.size	lookup, .-lookup
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC2:
	.string	"records,median_ns_per_query,checksum"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC3:
	.string	"malloc"
.LC4:
	.string	"clock_gettime"
.LC6:
	.string	"ERROR: checksum mismatch\n"
.LC9:
	.string	"%zu,%.3f,%llu\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB10:
	.section	.text.startup,"ax",@progbits
.LHOTB10:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB20:
	.cfi_startproc
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	lea	rdi, .LC2[rip]
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 184
	.cfi_def_cfa_offset 240
	movdqa	xmm0, XMMWORD PTR .LC0[rip]
	movaps	XMMWORD PTR 80[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	movaps	XMMWORD PTR 96[rsp], xmm0
	call	puts@PLT
	lea	rax, 80[rsp]
	mov	QWORD PTR 40[rsp], rax
	lea	rax, 112[rsp]
	mov	QWORD PTR 32[rsp], rax
.L28:
	mov	rax, QWORD PTR 40[rsp]
	mov	rbp, QWORD PTR [rax]
	lea	rdi, 0[0+rbp*8]
	call	malloc@PLT
	mov	r12, rax
	test	rax, rax
	je	.L13
	mov	esi, 23
	xor	ecx, ecx
	movabs	rdi, 4931307821684731621
	test	rbp, rbp
	je	.L17
	.p2align 4
	.p2align 3
.L14:
	lea	eax, [rcx+rcx]
	mov	DWORD PTR [r12+rcx*8], eax
	mov	rax, rsi
	mul	rdi
	mov	rax, rsi
	sub	rax, rdx
	shr	rax
	add	rax, rdx
	shr	rax, 6
	lea	rdx, [rax+rax*4]
	lea	rdx, [rdx+rdx*4]
	lea	rdx, [rax+rdx*4]
	mov	rax, rsi
	add	rsi, 17
	sub	rax, rdx
	mov	DWORD PTR 4[r12+rcx*8], eax
	add	rcx, 1
	cmp	rbp, rcx
	jne	.L14
.L17:
	mov	edi, 800
	call	malloc@PLT
	mov	r15, rax
	test	rax, rax
	je	.L15
	mov	ecx, 305419896
	xor	esi, esi
	.p2align 6
	.p2align 4
	.p2align 3
.L16:
	mov	eax, ecx
	sal	eax, 13
	xor	eax, ecx
	mov	edx, eax
	shr	edx, 17
	xor	eax, edx
	xor	edx, edx
	mov	ecx, eax
	sal	ecx, 5
	xor	ecx, eax
	mov	eax, ecx
	div	rbp
	mov	eax, esi
	and	eax, 1
	lea	eax, [rax+rdx*2]
	mov	DWORD PTR [r15+rsi*4], eax
	add	rsi, 1
	cmp	rsi, 200
	jne	.L16
	mov	DWORD PTR rng_state[rip], ecx
	lea	r13, 800[r15]
	mov	r9, r15
	xor	r14d, r14d
	.p2align 4
	.p2align 3
.L19:
	mov	edx, DWORD PTR [r9]
	mov	rsi, rbp
	mov	rdi, r12
	add	r9, 4
	call	lookup
	add	eax, 1
	cdqe
	add	r14, rax
	cmp	r13, r9
	jne	.L19
	lea	rax, 48[rsp]
	mov	QWORD PTR [rsp], -2
	mov	QWORD PTR 16[rsp], rax
	lea	rax, 64[rsp]
	mov	QWORD PTR 24[rsp], rax
.L27:
	mov	rsi, QWORD PTR 16[rsp]
	mov	edi, 1
	call	clock_gettime@PLT
	test	eax, eax
	jne	.L22
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	mov	r9, r15
	xor	ebx, ebx
	cvtsi2sd	xmm0, QWORD PTR 56[rsp]
	mulsd	xmm0, QWORD PTR .LC5[rip]
	cvtsi2sd	xmm1, QWORD PTR 48[rsp]
	addsd	xmm0, xmm1
	movsd	QWORD PTR 8[rsp], xmm0
	.p2align 4
	.p2align 3
.L21:
	mov	edx, DWORD PTR [r9]
	mov	rsi, rbp
	mov	rdi, r12
	add	r9, 4
	call	lookup
	add	eax, 1
	cdqe
	add	rbx, rax
	cmp	r9, r13
	jne	.L21
	mov	rsi, QWORD PTR 24[rsp]
	mov	edi, 1
	call	clock_gettime@PLT
	mov	r8d, eax
	test	eax, eax
	jne	.L22
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	cvtsi2sd	xmm0, QWORD PTR 72[rsp]
	mulsd	xmm0, QWORD PTR .LC5[rip]
	cvtsi2sd	xmm1, QWORD PTR 64[rsp]
	addsd	xmm0, xmm1
	subsd	xmm0, QWORD PTR 8[rsp]
	cmp	rbx, r14
	jne	.L38
	mov	eax, DWORD PTR [rsp]
	mov	QWORD PTR sink[rip], r14
	test	eax, eax
	js	.L39
	mov	rax, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 32[rsp]
	mulsd	xmm0, QWORD PTR .LC7[rip]
	divsd	xmm0, QWORD PTR .LC8[rip]
	movsd	QWORD PTR [rdi+rax*8], xmm0
	add	rax, 1
	mov	QWORD PTR [rsp], rax
	cmp	rax, 7
	jne	.L27
	lea	rcx, compare_double[rip]
	mov	edx, 8
	mov	DWORD PTR [rsp], r8d
	mov	r14, rdi
	mov	esi, 7
	call	qsort@PLT
	mov	rdx, rbx
	mov	rsi, rbp
	mov	eax, 1
	movsd	xmm0, QWORD PTR 136[rsp]
	lea	rdi, .LC9[rip]
	call	printf@PLT
	mov	rdi, r15
	call	free@PLT
	mov	rdi, r12
	call	free@PLT
	add	QWORD PTR 40[rsp], 8
	mov	rax, QWORD PTR 40[rsp]
	mov	r8d, DWORD PTR [rsp]
	cmp	r14, rax
	jne	.L28
.L12:
	add	rsp, 184
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	eax, r8d
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L39:
	.cfi_restore_state
	add	QWORD PTR [rsp], 1
	jmp	.L27
.L38:
	mov	rcx, QWORD PTR stderr[rip]
	mov	edx, 25
	mov	esi, 1
	lea	rdi, .LC6[rip]
	call	fwrite@PLT
	mov	rdi, r15
	call	free@PLT
	mov	rdi, r12
	call	free@PLT
.L18:
	mov	r8d, 1
	jmp	.L12
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	main.cold, @function
main.cold:
.LFSB20:
.L13:
	.cfi_def_cfa_offset 240
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	lea	rdi, .LC3[rip]
	call	perror@PLT
	mov	edi, 1
	call	exit@PLT
.L22:
	lea	rdi, .LC4[rip]
	call	perror@PLT
	mov	edi, 1
	call	exit@PLT
.L15:
	lea	rdi, .LC3[rip]
	call	perror@PLT
	mov	rdi, r12
	call	free@PLT
	jmp	.L18
	.cfi_endproc
.LFE20:
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE10:
	.section	.text.startup
.LHOTE10:
	.local	rng_state
	.comm	rng_state,4,4
	.local	sink
	.comm	sink,8,8
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	1000
	.quad	10000
	.align 16
.LC1:
	.quad	100000
	.quad	1000000
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC5:
	.long	-400107883
	.long	1041313291
	.align 8
.LC7:
	.long	0
	.long	1104006501
	.align 8
.LC8:
	.long	0
	.long	1080623104
	.ident	"GCC: (Debian 14.2.0-19) 14.2.0"
	.section	.note.GNU-stack,"",@progbits
