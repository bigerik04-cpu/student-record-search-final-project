	.file	"baseline.c"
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
	jmp	.L9
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L6:
	cmp	DWORD PTR [rdi], esi
	je	.L10
	mov	rdi, QWORD PTR 8[rdi]
.L9:
	test	rdi, rdi
	jne	.L6
	mov	eax, -1
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	mov	eax, DWORD PTR 4[rdi]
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
.LFB21:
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
	mov	QWORD PTR 24[rsp], rax
.L33:
	mov	rax, QWORD PTR 40[rsp]
	mov	r14, QWORD PTR [rax]
	test	r14, r14
	je	.L36
	mov	rax, r14
	xor	r15d, r15d
	mov	r13d, 23
	xor	ebp, ebp
	sal	rax, 4
	xor	ecx, ecx
	lea	r12, 23[r14+rax]
	jmp	.L17
.L53:
	add	r13, 17
	mov	QWORD PTR 8[rbx], rcx
	add	r15d, 2
	cmp	r12, r13
	je	.L12
.L17:
	mov	edi, 16
	mov	rbx, rcx
	call	malloc@PLT
	mov	rcx, rax
	test	rax, rax
	je	.L50
	mov	DWORD PTR [rax], r15d
	movabs	rax, 4931307821684731621
	mul	r13
	mov	rax, r13
	mov	QWORD PTR 8[rcx], 0
	sub	rax, rdx
	shr	rax
	add	rax, rdx
	shr	rax, 6
	lea	rdx, [rax+rax*4]
	lea	rdx, [rdx+rdx*4]
	lea	rdx, [rax+rdx*4]
	mov	rax, r13
	sub	rax, rdx
	mov	DWORD PTR 4[rcx], eax
	test	rbx, rbx
	jne	.L53
	add	r13, 17
	mov	rbp, rcx
	add	r15d, 2
	cmp	r12, r13
	jne	.L17
.L12:
	mov	edi, 800
	call	malloc@PLT
	mov	r15, rax
	test	rax, rax
	je	.L51
	mov	ecx, 305419896
	xor	esi, esi
	.p2align 6
	.p2align 4
	.p2align 3
.L18:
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
	div	r14
	mov	eax, esi
	and	eax, 1
	lea	eax, [rax+rdx*2]
	mov	DWORD PTR [r15+rsi*4], eax
	add	rsi, 1
	cmp	rsi, 200
	jne	.L18
	mov	DWORD PTR rng_state[rip], ecx
	lea	r12, 800[r15]
	mov	rdx, r15
	xor	r13d, r13d
	.p2align 4
	.p2align 3
.L22:
	mov	esi, DWORD PTR [rdx]
	mov	rdi, rbp
	add	rdx, 4
	call	lookup
	add	eax, 1
	cdqe
	add	r13, rax
	cmp	rdx, r12
	jne	.L22
	lea	rax, 48[rsp]
	mov	QWORD PTR [rsp], -2
	mov	QWORD PTR 16[rsp], rax
	lea	rax, 64[rsp]
	mov	QWORD PTR 32[rsp], rax
.L31:
	mov	rsi, QWORD PTR 16[rsp]
	mov	edi, 1
	call	clock_gettime@PLT
	test	eax, eax
	jne	.L25
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	mov	rdx, r15
	xor	ebx, ebx
	cvtsi2sd	xmm0, QWORD PTR 56[rsp]
	mulsd	xmm0, QWORD PTR .LC5[rip]
	cvtsi2sd	xmm1, QWORD PTR 48[rsp]
	addsd	xmm0, xmm1
	movsd	QWORD PTR 8[rsp], xmm0
	.p2align 4
	.p2align 3
.L24:
	mov	esi, DWORD PTR [rdx]
	mov	rdi, rbp
	add	rdx, 4
	call	lookup
	add	eax, 1
	cdqe
	add	rbx, rax
	cmp	rdx, r12
	jne	.L24
	mov	rsi, QWORD PTR 32[rsp]
	mov	edi, 1
	call	clock_gettime@PLT
	mov	r8d, eax
	test	eax, eax
	jne	.L25
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	cvtsi2sd	xmm0, QWORD PTR 72[rsp]
	mulsd	xmm0, QWORD PTR .LC5[rip]
	cvtsi2sd	xmm1, QWORD PTR 64[rsp]
	addsd	xmm0, xmm1
	subsd	xmm0, QWORD PTR 8[rsp]
	cmp	rbx, r13
	jne	.L54
	mov	eax, DWORD PTR [rsp]
	mov	QWORD PTR sink[rip], r13
	test	eax, eax
	js	.L55
	mov	rax, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 24[rsp]
	mulsd	xmm0, QWORD PTR .LC7[rip]
	divsd	xmm0, QWORD PTR .LC8[rip]
	movsd	QWORD PTR [rdi+rax*8], xmm0
	add	rax, 1
	mov	QWORD PTR [rsp], rax
	cmp	rax, 7
	jne	.L31
	lea	rcx, compare_double[rip]
	mov	edx, 8
	mov	esi, 7
	mov	DWORD PTR [rsp], r8d
	call	qsort@PLT
	mov	rdx, rbx
	mov	rsi, r14
	mov	eax, 1
	movsd	xmm0, QWORD PTR 136[rsp]
	lea	rdi, .LC9[rip]
	call	printf@PLT
	mov	rdi, r15
	call	free@PLT
	test	rbp, rbp
	mov	r8d, DWORD PTR [rsp]
	je	.L35
.L32:
	mov	rdi, rbp
	mov	rbp, QWORD PTR 8[rbp]
	mov	DWORD PTR [rsp], r8d
	call	free@PLT
	mov	r8d, DWORD PTR [rsp]
	test	rbp, rbp
	jne	.L32
.L35:
	add	QWORD PTR 40[rsp], 8
	mov	rax, QWORD PTR 40[rsp]
	cmp	QWORD PTR 24[rsp], rax
	jne	.L33
.L11:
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
.L55:
	.cfi_restore_state
	add	QWORD PTR [rsp], 1
	jmp	.L31
.L54:
	mov	rcx, QWORD PTR stderr[rip]
	mov	edx, 25
	mov	esi, 1
	lea	rdi, .LC6[rip]
	call	fwrite@PLT
	mov	rdi, r15
	call	free@PLT
	test	rbp, rbp
	je	.L21
.L27:
	mov	rdi, rbp
	mov	rbp, QWORD PTR 8[rbp]
	call	free@PLT
	test	rbp, rbp
	jne	.L27
.L21:
	mov	r8d, 1
	jmp	.L11
.L36:
	xor	ebp, ebp
	jmp	.L12
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	main.cold, @function
main.cold:
.LFSB21:
.L50:
	.cfi_def_cfa_offset 240
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	lea	rdi, .LC3[rip]
	call	perror@PLT
.L14:
	test	rbp, rbp
	je	.L56
	mov	rbx, QWORD PTR 8[rbp]
	mov	rdi, rbp
	call	free@PLT
	mov	rbp, rbx
	jmp	.L14
.L25:
	lea	rdi, .LC4[rip]
	call	perror@PLT
	mov	edi, 1
	call	exit@PLT
.L51:
	lea	rdi, .LC3[rip]
	call	perror@PLT
.L19:
	test	rbp, rbp
	je	.L57
	mov	rbx, QWORD PTR 8[rbp]
	mov	rdi, rbp
	call	free@PLT
	mov	rbp, rbx
	jmp	.L19
.L56:
	mov	edi, 1
	call	exit@PLT
.L57:
	jmp	.L21
	.cfi_endproc
.LFE21:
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
