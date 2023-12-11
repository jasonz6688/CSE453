	.file	"numa.c"
# GNU C17 (GCC) version 11.3.1 20221121 (Red Hat 11.3.1-4) (x86_64-redhat-linux)
#	compiled by GNU C version 11.3.1 20221121 (Red Hat 11.3.1-4), GMP version 6.2.0, MPFR version 4.1.0-p9, MPC version 1.2.1, isl version none
# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -mtune=generic -march=x86-64-v2 -O0 -std=c17
	.text
	.section	.rodata
.LC0:
	.string	"a: %d, b: %d"
	.text
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	subq	$32, %rsp	#,
	movl	%edi, -20(%rbp)	# argc, argc
	movq	%rsi, -32(%rbp)	# argv, argv
# numa.c:10:     int a = 1;
	movl	$1, -4(%rbp)	#, a
# numa.c:11:     int b = 2;
	movl	$2, -8(%rbp)	#, b
# numa.c:12:     swap(&a, &b);
	leaq	-8(%rbp), %rdx	#, tmp86
	leaq	-4(%rbp), %rax	#, tmp87
	movq	%rdx, %rsi	# tmp86,
	movq	%rax, %rdi	# tmp87,
	call	swap	#
# numa.c:13:     printf("a: %d, b: %d", a, b);
	movl	-8(%rbp), %edx	# b, b.0_1
	movl	-4(%rbp), %eax	# a, a.1_2
	movl	%eax, %esi	# a.1_2,
	movl	$.LC0, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
	movl	$0, %eax	#, _10
# numa.c:14: }
	leave	
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.globl	fib
	.type	fib, @function
fib:
.LFB1:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	pushq	%rbx	#
	subq	$24, %rsp	#,
	.cfi_offset 3, -24
	movl	%edi, -20(%rbp)	# n, n
# numa.c:17:     if (n <= 0) return 0;
	cmpl	$0, -20(%rbp)	#, n
	jg	.L4	#,
# numa.c:17:     if (n <= 0) return 0;
	movl	$0, %eax	#, _5
	jmp	.L5	#
.L4:
# numa.c:18:     if (n == 1) return 1;
	cmpl	$1, -20(%rbp)	#, n
	jne	.L6	#,
# numa.c:18:     if (n == 1) return 1;
	movl	$1, %eax	#, _5
	jmp	.L5	#
.L6:
# numa.c:20:     return fib(n-1) + fib(n-2);
	movl	-20(%rbp), %eax	# n, tmp88
	subl	$1, %eax	#, _1
	movl	%eax, %edi	# _1,
	call	fib	#
	movl	%eax, %ebx	#, _2
# numa.c:20:     return fib(n-1) + fib(n-2);
	movl	-20(%rbp), %eax	# n, tmp89
	subl	$2, %eax	#, _3
	movl	%eax, %edi	# _3,
	call	fib	#
# numa.c:20:     return fib(n-1) + fib(n-2);
	addl	%ebx, %eax	# _2, _5
.L5:
# numa.c:21: }
	movq	-8(%rbp), %rbx	#,
	leave	
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE1:
	.size	fib, .-fib
	.globl	swap
	.type	swap, @function
swap:
.LFB2:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)	# p1, p1
	movq	%rsi, -32(%rbp)	# p2, p2
# numa.c:24:     int tmp = *(p1);
	movq	-24(%rbp), %rax	# p1, tmp83
	movl	(%rax), %eax	# *p1_3(D), tmp84
	movl	%eax, -4(%rbp)	# tmp84, tmp
# numa.c:25:     *p1 = *p2;
	movq	-32(%rbp), %rax	# p2, tmp85
	movl	(%rax), %edx	# *p2_5(D), _1
# numa.c:25:     *p1 = *p2;
	movq	-24(%rbp), %rax	# p1, tmp86
	movl	%edx, (%rax)	# _1, *p1_3(D)
# numa.c:26:     *p2 = tmp;
	movq	-32(%rbp), %rax	# p2, tmp87
	movl	-4(%rbp), %edx	# tmp, tmp88
	movl	%edx, (%rax)	# tmp88, *p2_5(D)
# numa.c:27: }
	nop	
	popq	%rbp	#
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE2:
	.size	swap, .-swap
	.globl	memset_count_up
	.type	memset_count_up, @function
memset_count_up:
.LFB3:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)	# start, start
	movl	%esi, -28(%rbp)	# len, len
	movl	%edx, -32(%rbp)	# target, target
# numa.c:30:     while (start[len - 1] != target) {
	jmp	.L9	#
.L12:
# numa.c:31:         for (int i = 0; i < len; i++) {
	movl	$0, -4(%rbp)	#, i
# numa.c:31:         for (int i = 0; i < len; i++) {
	jmp	.L10	#
.L11:
# numa.c:33:             int tmp = start[i];
	movl	-4(%rbp), %eax	# i, tmp94
	cltq
	leaq	0(,%rax,4), %rdx	#, _2
	movq	-24(%rbp), %rax	# start, tmp95
	addq	%rdx, %rax	# _2, _3
# numa.c:33:             int tmp = start[i];
	movl	(%rax), %eax	# *_3, tmp96
	movl	%eax, -8(%rbp)	# tmp96, tmp
# numa.c:34:             *(start + i) = tmp + 1;
	movl	-4(%rbp), %eax	# i, tmp97
	cltq
	leaq	0(,%rax,4), %rdx	#, _5
	movq	-24(%rbp), %rax	# start, tmp98
	addq	%rdx, %rax	# _5, _6
# numa.c:34:             *(start + i) = tmp + 1;
	movl	-8(%rbp), %edx	# tmp, tmp99
	addl	$1, %edx	#, _7
# numa.c:34:             *(start + i) = tmp + 1;
	movl	%edx, (%rax)	# _7, *_6
# numa.c:31:         for (int i = 0; i < len; i++) {
	addl	$1, -4(%rbp)	#, i
.L10:
# numa.c:31:         for (int i = 0; i < len; i++) {
	movl	-4(%rbp), %eax	# i, tmp100
	cmpl	-28(%rbp), %eax	# len, tmp100
	jl	.L11	#,
.L9:
# numa.c:30:     while (start[len - 1] != target) {
	movl	-28(%rbp), %eax	# len, tmp101
	cltq
	salq	$2, %rax	#, _9
	leaq	-4(%rax), %rdx	#, _10
	movq	-24(%rbp), %rax	# start, tmp102
	addq	%rdx, %rax	# _10, _11
	movl	(%rax), %eax	# *_11, _12
# numa.c:30:     while (start[len - 1] != target) {
	cmpl	%eax, -32(%rbp)	# _12, target
	jne	.L12	#,
# numa.c:37: }
	nop	
	nop	
	popq	%rbp	#
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE3:
	.size	memset_count_up, .-memset_count_up
	.ident	"GCC: (GNU) 11.3.1 20221121 (Red Hat 11.3.1-4)"
	.section	.note.GNU-stack,"",@progbits
