	.file	"main.c"
	.text
	.p2align 4
	.globl	char_type
	.type	char_type, @function
char_type:
.LFB38:
	.cfi_startproc
	endbr64
	leal	-97(%rdi), %edx
	movl	$1, %eax
	cmpb	$25, %dl
	jbe	.L1
	leal	-65(%rdi), %edx
	movl	$2, %eax
	cmpb	$25, %dl
	jbe	.L1
	subl	$48, %edi
	xorl	%eax, %eax
	cmpb	$9, %dil
	seta	%al
	addl	$3, %eax
.L1:
	ret
	.cfi_endproc
.LFE38:
	.size	char_type, .-char_type
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"  - Use at least 8 characters"
.LC1:
	.string	"  - Add a lowercase letter"
.LC2:
	.string	"  - Add an uppercase letter"
.LC3:
	.string	"  - Add a digit"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC4:
	.string	"  - Add a special character (! @ # $ ...)"
	.text
	.p2align 4
	.globl	analyze_password
	.type	analyze_password, @function
analyze_password:
.LFB39:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	movzbl	(%rdi), %eax
	testb	%al, %al
	je	.L29
	movl	$1, %edx
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$1, %esi
	jmp	.L8
	.p2align 4,,10
	.p2align 3
.L31:
	leal	-65(%rax), %ecx
	cmpb	$25, %cl
	jbe	.L21
	subl	$48, %eax
	cmpb	$10, %al
	cmovnb	%esi, %ebx
	cmovb	%esi, %ebp
.L10:
	movzbl	(%rdi,%rdx), %eax
	testb	%al, %al
	je	.L30
.L23:
	addq	$1, %rdx
.L8:
	leal	-97(%rax), %ecx
	cmpb	$25, %cl
	ja	.L31
	movzbl	(%rdi,%rdx), %eax
	movl	$1, %r8d
	testb	%al, %al
	jne	.L23
.L30:
	movl	$1, %r12d
	cmpl	$7, %edx
	jle	.L32
.L11:
	testl	%r8d, %r8d
	je	.L12
	addl	$1, %r12d
.L13:
	testl	%r9d, %r9d
	je	.L9
	addl	$1, %r12d
	testl	%ebp, %ebp
	je	.L15
.L33:
	addl	$1, %r12d
	testl	%ebx, %ebx
	je	.L17
.L34:
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	addl	$1, %r12d
	movl	%r12d, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	.cfi_restore_state
	movl	$1, %r9d
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L29:
	leaq	.LC0(%rip), %rdi
	xorl	%ebp, %ebp
	xorl	%r12d, %r12d
	xorl	%ebx, %ebx
	call	puts@PLT
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
.L9:
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	testl	%ebp, %ebp
	jne	.L33
.L15:
	leaq	.LC3(%rip), %rdi
	call	puts@PLT
	testl	%ebx, %ebx
	jne	.L34
.L17:
	leaq	.LC4(%rip), %rdi
	call	puts@PLT
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	movl	%r12d, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	.cfi_restore_state
	leaq	.LC1(%rip), %rdi
	movl	%r9d, 8(%rsp)
	call	puts@PLT
	movl	8(%rsp), %r9d
	jmp	.L13
	.p2align 4,,10
	.p2align 3
.L32:
	leaq	.LC0(%rip), %rdi
	movl	%r9d, 12(%rsp)
	xorl	%r12d, %r12d
	movl	%r8d, 8(%rsp)
	call	puts@PLT
	movl	12(%rsp), %r9d
	movl	8(%rsp), %r8d
	jmp	.L11
	.cfi_endproc
.LFE39:
	.size	analyze_password, .-analyze_password
	.section	.rodata.str1.8
	.align 8
.LC5:
	.string	"PASSWORD STRENGTH CHECKER\nRules (1 point each):\n  1. At least 8 characters\n  2. A lowercase letter\n  3. An uppercase letter\n  4. A digit\n  5. A special character (! @ # $ ...)"
	.align 8
.LC6:
	.string	"Enter a password (no spaces, max 64 chars): "
	.section	.rodata.str1.1
.LC7:
	.string	"%64s"
.LC8:
	.string	"%*[^\n]"
	.section	.rodata.str1.8
	.align 8
.LC9:
	.string	"No spaces allowed (and max 64 characters). Please try again."
	.align 8
.LC10:
	.string	"Too short! Use at least %d characters.\n"
	.section	.rodata.str1.1
.LC11:
	.string	"Result : WEAK"
.LC12:
	.string	"Result : MODERATE"
.LC13:
	.string	"Result : STRONG"
.LC14:
	.string	"\nPress Enter to close..."
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB40:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$80, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rdi
	movq	%rdi, 72(%rsp)
	leaq	.LC5(%rip), %rdi
	call	puts@PLT
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%eax, %eax
	movq	%rsp, %rsi
	leaq	.LC7(%rip), %rdi
	call	__isoc23_scanf@PLT
	cmpl	$1, %eax
	je	.L43
.L36:
	leaq	.LC14(%rip), %rdi
	call	puts@PLT
	movq	stdin(%rip), %rdi
	call	getc@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L44
	addq	$80, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L43:
	.cfi_restore_state
	movq	stdin(%rip), %rdi
	call	getc@PLT
	cmpl	$10, %eax
	jne	.L45
	movq	%rsp, %rdi
	call	strlen@PLT
	cmpq	$3, %rax
	ja	.L38
	movl	$4, %edx
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L36
.L45:
	leaq	.LC8(%rip), %rdi
	xorl	%eax, %eax
	call	__isoc23_scanf@PLT
	movq	stdin(%rip), %rdi
	call	getc@PLT
	leaq	.LC9(%rip), %rdi
	call	puts@PLT
	jmp	.L36
.L38:
	movq	%rsp, %rdi
	call	analyze_password
	cmpl	$2, %eax
	jle	.L46
	cmpl	$5, %eax
	je	.L40
	leaq	.LC12(%rip), %rdi
	call	puts@PLT
	jmp	.L36
.L46:
	leaq	.LC11(%rip), %rdi
	call	puts@PLT
	jmp	.L36
.L40:
	leaq	.LC13(%rip), %rdi
	call	puts@PLT
	jmp	.L36
.L44:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE40:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
