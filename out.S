	.file	"test.c"
	.text
.Ltext0:
	.file 0 "/homes/iws/jzhang66/CSE453" "test.c"
	.globl	ALLOC_SIZE
	.section	.rodata
	.align 8
	.type	ALLOC_SIZE, @object
	.size	ALLOC_SIZE, 8
ALLOC_SIZE:
	.quad	1073741824
.LC0:
	.string	"test.c"
.LC1:
	.string	"base_ptr != NULL"
.LC4:
	.string	"%ld, %ld\n"
.LC5:
	.string	"TIME %ld ns\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6:
	.file 1 "test.c"
	.loc 1 9 12
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$80, %rsp
	.loc 1 10 26
	movl	$1073741824, %eax
	movq	%rax, %rdi
	call	malloc
	movq	%rax, -32(%rbp)
	.loc 1 11 3
	cmpq	$0, -32(%rbp)
	jne	.L2
	.loc 1 11 3 is_stmt 0 discriminator 1
	movl	$__PRETTY_FUNCTION__.0, %ecx
	movl	$11, %edx
	movl	$.LC0, %esi
	movl	$.LC1, %edi
	call	__assert_fail
.L2:
	.loc 1 15 7 is_stmt 1
	movl	$0, -36(%rbp)
	.loc 1 16 7
	movl	$-2, -40(%rbp)
	.loc 1 17 12
	movq	$0, -8(%rbp)
.LBB2:
	.loc 1 19 12
	movl	$0, -12(%rbp)
	.loc 1 19 3
	jmp	.L3
.L6:
.LBB3:
	.loc 1 20 14
	movl	$0, -16(%rbp)
	.loc 1 20 5
	jmp	.L4
.L5:
	.loc 1 21 18 discriminator 3
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-32(%rbp), %rax
	addq	%rax, %rdx
	.loc 1 21 23 discriminator 3
	movl	-16(%rbp), %eax
	movl	%eax, (%rdx)
	.loc 1 20 52 discriminator 3
	addl	$1, -16(%rbp)
.L4:
	.loc 1 20 23 discriminator 1
	movl	-16(%rbp), %eax
	cltq
	.loc 1 20 36 discriminator 1
	movl	$1073741824, %edx
	shrq	$2, %rdx
	.loc 1 20 23 discriminator 1
	cmpq	%rdx, %rax
	jb	.L5
.LBE3:
	.loc 1 19 27 discriminator 2
	addl	$1, -12(%rbp)
.L3:
	.loc 1 19 21 discriminator 1
	cmpl	$1, -12(%rbp)
	jle	.L6
.LBE2:
.LBB4:
	.loc 1 25 12
	movl	$0, -20(%rbp)
	.loc 1 25 3
	jmp	.L7
.L12:
	.loc 1 26 5 discriminator 3
	leaq	-64(%rbp), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	call	clock_gettime
	.loc 1 27 16 discriminator 3
	movl	-20(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 27 25 discriminator 3
	movl	-20(%rbp), %edx
	addl	$1, %edx
	.loc 1 27 21 discriminator 3
	movl	%edx, (%rax)
	.loc 1 28 5 discriminator 3
	leaq	-80(%rbp), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	call	clock_gettime
	.loc 1 30 10 discriminator 3
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	js	.L8
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	jmp	.L9
.L8:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rdx, %xmm0
	addsd	%xmm0, %xmm0
.L9:
	.loc 1 30 16 discriminator 3
	movq	-72(%rbp), %rax
	.loc 1 30 32 discriminator 3
	movq	-56(%rbp), %rdx
	.loc 1 30 25 discriminator 3
	subq	%rdx, %rax
	.loc 1 30 41 discriminator 3
	pxor	%xmm2, %xmm2
	cvtsi2sdq	%rax, %xmm2
	.loc 1 30 53 discriminator 3
	movq	-80(%rbp), %rax
	.loc 1 30 68 discriminator 3
	movq	-64(%rbp), %rdx
	.loc 1 30 61 discriminator 3
	subq	%rdx, %rax
	.loc 1 30 47 discriminator 3
	pxor	%xmm3, %xmm3
	cvtsi2sdq	%rax, %xmm3
	movsd	.LC2(%rip), %xmm1
	mulsd	%xmm3, %xmm1
	.loc 1 30 41 discriminator 3
	addsd	%xmm2, %xmm1
	.loc 1 30 10 discriminator 3
	addsd	%xmm1, %xmm0
	comisd	.LC3(%rip), %xmm0
	jnb	.L10
	cvttsd2siq	%xmm0, %rax
	movq	%rax, -8(%rbp)
	jmp	.L11
.L10:
	movsd	.LC3(%rip), %xmm1
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rax
	movq	%rax, -8(%rbp)
	movabsq	$-9223372036854775808, %rax
	xorq	%rax, -8(%rbp)
.L11:
	movq	-8(%rbp), %rax
	movq	%rax, -8(%rbp)
	.loc 1 25 50 discriminator 3
	addl	$1, -20(%rbp)
.L7:
	.loc 1 25 21 discriminator 1
	movl	-20(%rbp), %eax
	cltq
	.loc 1 25 34 discriminator 1
	movl	$1073741824, %edx
	shrq	$2, %rdx
	.loc 1 25 21 discriminator 1
	cmpq	%rdx, %rax
	jb	.L12
.LBE4:
	.loc 1 33 3
	movl	$1073741824, %eax
	shrq	$2, %rax
	movq	%rax, %rcx
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	movq	%rcx, %rsi
	movl	$.LC4, %edi
	movl	$0, %eax
	call	printf
	.loc 1 34 46
	movl	$1073741824, %eax
	shrq	$2, %rax
	movq	%rax, %rcx
	.loc 1 34 3
	movq	-8(%rbp), %rax
	movl	$0, %edx
	divq	%rcx
	movq	%rax, %rsi
	movl	$.LC5, %edi
	movl	$0, %eax
	call	printf
	.loc 1 51 10
	movl	$0, %eax
	.loc 1 52 1
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.section	.rodata
	.type	__PRETTY_FUNCTION__.0, @object
	.size	__PRETTY_FUNCTION__.0, 5
__PRETTY_FUNCTION__.0:
	.string	"main"
	.align 8
.LC2:
	.long	0
	.long	1104006501
	.align 8
.LC3:
	.long	0
	.long	1138753536
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/x86_64-redhat-linux/11/include/stddef.h"
	.file 3 "/usr/include/bits/types.h"
	.file 4 "/usr/include/bits/types/struct_timespec.h"
	.file 5 "/usr/include/bits/types/clockid_t.h"
	.file 6 "/usr/include/bits/stdint-uintn.h"
	.file 7 "/usr/include/stdio.h"
	.file 8 "/usr/include/time.h"
	.file 9 "/usr/include/assert.h"
	.file 10 "/usr/include/stdlib.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x28e
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0xb
	.long	.LASF30
	.byte	0x1d
	.long	.LASF0
	.long	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.long	.Ldebug_line0
	.uleb128 0x3
	.long	.LASF9
	.byte	0x2
	.byte	0xd1
	.byte	0x17
	.long	0x3f
	.uleb128 0x6
	.long	0x2e
	.uleb128 0x1
	.byte	0x8
	.byte	0x7
	.long	.LASF2
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.long	.LASF3
	.uleb128 0x1
	.byte	0x2
	.byte	0x7
	.long	.LASF4
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.long	.LASF5
	.uleb128 0x1
	.byte	0x1
	.byte	0x6
	.long	.LASF6
	.uleb128 0x1
	.byte	0x2
	.byte	0x5
	.long	.LASF7
	.uleb128 0xc
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x1
	.byte	0x8
	.byte	0x5
	.long	.LASF8
	.uleb128 0x3
	.long	.LASF10
	.byte	0x3
	.byte	0x2d
	.byte	0x1b
	.long	0x3f
	.uleb128 0x3
	.long	.LASF11
	.byte	0x3
	.byte	0xa0
	.byte	0x1a
	.long	0x70
	.uleb128 0x3
	.long	.LASF12
	.byte	0x3
	.byte	0xa9
	.byte	0x1d
	.long	0x69
	.uleb128 0xd
	.byte	0x8
	.uleb128 0x3
	.long	.LASF13
	.byte	0x3
	.byte	0xc5
	.byte	0x21
	.long	0x70
	.uleb128 0x1
	.byte	0x1
	.byte	0x6
	.long	.LASF14
	.uleb128 0x6
	.long	0xa9
	.uleb128 0x7
	.long	0xb0
	.uleb128 0xe
	.long	.LASF31
	.byte	0x10
	.byte	0x4
	.byte	0xb
	.byte	0x8
	.long	0xe0
	.uleb128 0x9
	.long	.LASF15
	.byte	0x10
	.byte	0xc
	.long	0x83
	.byte	0
	.uleb128 0x9
	.long	.LASF16
	.byte	0x15
	.byte	0x15
	.long	0x9d
	.byte	0x8
	.byte	0
	.uleb128 0x3
	.long	.LASF17
	.byte	0x5
	.byte	0x7
	.byte	0x15
	.long	0x8f
	.uleb128 0x1
	.byte	0x8
	.byte	0x5
	.long	.LASF18
	.uleb128 0x1
	.byte	0x8
	.byte	0x7
	.long	.LASF19
	.uleb128 0x3
	.long	.LASF20
	.byte	0x6
	.byte	0x1b
	.byte	0x14
	.long	0x77
	.uleb128 0xf
	.long	.LASF32
	.byte	0x1
	.byte	0x7
	.byte	0xe
	.long	0x3a
	.uleb128 0x9
	.byte	0x3
	.quad	ALLOC_SIZE
	.uleb128 0x8
	.long	.LASF21
	.byte	0x7
	.value	0x15e
	.byte	0xc
	.long	0x69
	.long	0x134
	.uleb128 0x2
	.long	0xb5
	.uleb128 0x10
	.byte	0
	.uleb128 0x8
	.long	.LASF22
	.byte	0x8
	.value	0x117
	.byte	0xc
	.long	0x69
	.long	0x150
	.uleb128 0x2
	.long	0xe0
	.uleb128 0x2
	.long	0x150
	.byte	0
	.uleb128 0x7
	.long	0xba
	.uleb128 0x11
	.long	.LASF23
	.byte	0x9
	.byte	0x43
	.byte	0xd
	.long	0x176
	.uleb128 0x2
	.long	0xb5
	.uleb128 0x2
	.long	0xb5
	.uleb128 0x2
	.long	0x54
	.uleb128 0x2
	.long	0xb5
	.byte	0
	.uleb128 0x8
	.long	.LASF24
	.byte	0xa
	.value	0x21b
	.byte	0xe
	.long	0x9b
	.long	0x18d
	.uleb128 0x2
	.long	0x2e
	.byte	0
	.uleb128 0x12
	.long	.LASF33
	.byte	0x1
	.byte	0x9
	.byte	0x5
	.long	0x69
	.quad	.LFB6
	.quad	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.long	0x277
	.uleb128 0x4
	.long	.LASF25
	.byte	0xa
	.byte	0x8
	.long	0x277
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x13
	.long	.LASF34
	.long	0x28c
	.uleb128 0x9
	.byte	0x3
	.quad	__PRETTY_FUNCTION__.0
	.uleb128 0x4
	.long	.LASF26
	.byte	0xd
	.byte	0x13
	.long	0xba
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x5
	.string	"end"
	.byte	0xe
	.byte	0x13
	.long	0xba
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x4
	.long	.LASF27
	.byte	0xf
	.byte	0x7
	.long	0x69
	.uleb128 0x2
	.byte	0x91
	.sleb128 -52
	.uleb128 0x4
	.long	.LASF28
	.byte	0x10
	.byte	0x7
	.long	0x69
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x4
	.long	.LASF29
	.byte	0x11
	.byte	0xc
	.long	0xfa
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x14
	.quad	.LBB2
	.quad	.LBE2-.LBB2
	.long	0x258
	.uleb128 0x5
	.string	"j"
	.byte	0x13
	.byte	0xc
	.long	0x69
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0xa
	.quad	.LBB3
	.quad	.LBE3-.LBB3
	.uleb128 0x5
	.string	"i"
	.byte	0x14
	.byte	0xe
	.long	0x69
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.byte	0
	.byte	0
	.uleb128 0xa
	.quad	.LBB4
	.quad	.LBE4-.LBB4
	.uleb128 0x5
	.string	"i"
	.byte	0x19
	.byte	0xc
	.long	0x69
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.byte	0
	.byte	0
	.uleb128 0x7
	.long	0x69
	.uleb128 0x15
	.long	0xb0
	.long	0x28c
	.uleb128 0x16
	.long	0x3f
	.byte	0x4
	.byte	0
	.uleb128 0x6
	.long	0x27c
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x87
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x34
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",@progbits
	.long	0x2c
	.value	0x2
	.long	.Ldebug_info0
	.byte	0x8
	.byte	0
	.value	0
	.value	0
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.quad	0
	.quad	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF9:
	.string	"size_t"
.LASF23:
	.string	"__assert_fail"
.LASF27:
	.string	"count"
.LASF26:
	.string	"start"
.LASF16:
	.string	"tv_nsec"
.LASF20:
	.string	"uint64_t"
.LASF34:
	.string	"__PRETTY_FUNCTION__"
.LASF3:
	.string	"unsigned char"
.LASF2:
	.string	"long unsigned int"
.LASF4:
	.string	"short unsigned int"
.LASF30:
	.string	"GNU C17 11.3.1 20221121 (Red Hat 11.3.1-4) -mtune=generic -march=x86-64-v2 -g -O0"
.LASF11:
	.string	"__time_t"
.LASF29:
	.string	"time"
.LASF13:
	.string	"__syscall_slong_t"
.LASF33:
	.string	"main"
.LASF5:
	.string	"unsigned int"
.LASF19:
	.string	"long long unsigned int"
.LASF22:
	.string	"clock_gettime"
.LASF25:
	.string	"base_ptr"
.LASF15:
	.string	"tv_sec"
.LASF18:
	.string	"long long int"
.LASF31:
	.string	"timespec"
.LASF14:
	.string	"char"
.LASF21:
	.string	"printf"
.LASF7:
	.string	"short int"
.LASF10:
	.string	"__uint64_t"
.LASF32:
	.string	"ALLOC_SIZE"
.LASF8:
	.string	"long int"
.LASF6:
	.string	"signed char"
.LASF17:
	.string	"clockid_t"
.LASF12:
	.string	"__clockid_t"
.LASF28:
	.string	"last"
.LASF24:
	.string	"malloc"
	.section	.debug_line_str,"MS",@progbits,1
.LASF0:
	.string	"test.c"
.LASF1:
	.string	"/homes/iws/jzhang66/CSE453"
	.ident	"GCC: (GNU) 11.3.1 20221121 (Red Hat 11.3.1-4)"
	.section	.note.GNU-stack,"",@progbits
