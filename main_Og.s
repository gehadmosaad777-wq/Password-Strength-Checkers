	.file	"main.c"
	.text
	.globl	char_type
	.type	char_type, @function
char_type:
.LFB38:
	.cfi_startproc
	endbr64
	leal	-97(%rdi), %eax
	cmpb	$25, %al
	jbe	.L3
	leal	-65(%rdi), %eax
	cmpb	$25, %al
	jbe	.L4
	subl	$48, %edi
	cmpb	$9, %dil
	ja	.L5
	movl	$3, %eax
	ret
.L3:
	movl	$1, %eax
	ret
.L4:
	movl	$2, %eax
	ret
.L5:
	movl	$4, %eax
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
	.globl	analyze_password
	.type	analyze_password, @function
analyze_password:
.LFB39:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
	movq	%rdi, %rbp
	movl	$0, %ebx
	movl	$0, %r13d
	movl	$0, %r15d
	movl	$0, %r14d
	movl	$0, %r12d
	jmp	.L7
.L25:
	movl	$1, %r15d
	jmp	.L8
.L19:
	movl	%eax, %r12d
.L8:
	addl	$1, %ebx
.L7:
	movslq	%ebx, %rax
	movzbl	0(%rbp,%rax), %edi
	testb	%dil, %dil
	je	.L24
	movsbl	%dil, %edi
	call	char_type
	cmpl	$1, %eax
	je	.L19
	cmpl	$2, %eax
	je	.L20
	cmpl	$3, %eax
	je	.L25
	movl	$1, %r13d
	jmp	.L8
.L20:
	movl	$1, %r14d
	jmp	.L8
.L24:
	cmpl	$7, %ebx
	jle	.L26
	movl	$1, %ebx
.L10:
	testl	%r12d, %r12d
	je	.L11
	addl	$1, %ebx
.L12:
	testl	%r14d, %r14d
	je	.L13
	addl	$1, %ebx
.L14:
	testl	%r15d, %r15d
	je	.L15
	addl	$1, %ebx
.L16:
	testl	%r13d, %r13d
	je	.L17
	addl	$1, %ebx
.L6:
	movl	%ebx, %eax
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L26:
	.cfi_restore_state
	leaq	.LC0(%rip), %rdi
	call	puts@PLT
	movl	$0, %ebx
	jmp	.L10
.L11:
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	jmp	.L12
.L13:
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	jmp	.L14
.L15:
	leaq	.LC3(%rip), %rdi
	call	puts@PLT
	jmp	.L16
.L17:
	leaq	.LC4(%rip), %rdi
	call	puts@PLT
	jmp	.L6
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
	.text
	.globl	main
	.type	main, @function
main:
.LFB40:
	.cfi_startproc
	endbr64
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	leaq	.LC5(%rip), %rdi
	call	puts@PLT
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movq	%rsp, %rsi
	leaq	.LC7(%rip), %rdi
	movl	$0, %eax
	call	__isoc23_scanf@PLT
	cmpl	$1, %eax
	je	.L35
.L28:
	leaq	.LC14(%rip), %rdi
	call	puts@PLT
	movq	stdin(%rip), %rdi
	call	getc@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L36
	movl	$0, %eax
	addq	$88, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L35:
	.cfi_restore_state
	movq	stdin(%rip), %rdi
	call	getc@PLT
	cmpl	$10, %eax
	jne	.L37
	movq	%rsp, %rdi
	call	strlen@PLT
	cmpq	$3, %rax
	ja	.L30
	movl	$4, %edx
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	jmp	.L28
.L37:
	leaq	.LC8(%rip), %rdi
	movl	$0, %eax
	call	__isoc23_scanf@PLT
	movq	stdin(%rip), %rdi
	call	getc@PLT
	leaq	.LC9(%rip), %rdi
	call	puts@PLT
	jmp	.L28
.L30:
	movq	%rsp, %rdi
	call	analyze_password
	cmpl	$2, %eax
	jle	.L38
	cmpl	$4, %eax
	jg	.L32
	leaq	.LC12(%rip), %rdi
	call	puts@PLT
	jmp	.L28
.L38:
	leaq	.LC11(%rip), %rdi
	call	puts@PLT
	jmp	.L28
.L32:
	leaq	.LC13(%rip), %rdi
	call	puts@PLT
	jmp	.L28
.L36:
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
