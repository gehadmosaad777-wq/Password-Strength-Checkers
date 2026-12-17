getLength:
        pushq   %rbp
        movq    %rsp, %rbp
        movq    %rdi, -24(%rbp)
        movl    $0, -4(%rbp)
        jmp     .L2
.L3:
        addl    $1, -4(%rbp)
.L2:
        movl    -4(%rbp), %eax
        movslq  %eax, %rdx
        movq    -24(%rbp), %rax
        addq    %rdx, %rax
        movzbl  (%rax), %eax
        testb   %al, %al
        jne     .L3
        movl    -4(%rbp), %eax
        popq    %rbp
        ret
.LC0:
        .string "Maximum password length is 100 characters."
.LC1:
        .string "Strength: Weak"
.LC2:
        .string "Strength: Moderate"
.LC3:
        .string "Strength: Strong"
checkPassword:
        pushq   %rbp
        movq    %rsp, %rbp
        subq    $48, %rsp
        movq    %rdi, -40(%rbp)
        movq    -40(%rbp), %rax
        movq    %rax, %rdi
        call    getLength
        movl    %eax, -28(%rbp)
        movl    $0, -4(%rbp)
        movl    $0, -8(%rbp)
        movl    $0, -12(%rbp)
        movl    $0, -16(%rbp)
        cmpl    $100, -28(%rbp)
        jle     .L6
        movl    $.LC0, %edi
        call    puts
        jmp     .L5
.L6:
        movl    $0, -24(%rbp)
        jmp     .L8
.L13:
        movl    -24(%rbp), %eax
        movslq  %eax, %rdx
        movq    -40(%rbp), %rax
        addq    %rdx, %rax
        movzbl  (%rax), %eax
        movb    %al, -29(%rbp)
        cmpb    $96, -29(%rbp)
        jle     .L9
        cmpb    $122, -29(%rbp)
        jg      .L9
        movl    $1, -4(%rbp)
        jmp     .L10
.L9:
        cmpb    $64, -29(%rbp)
        jle     .L11
        cmpb    $90, -29(%rbp)
        jg      .L11
        movl    $1, -8(%rbp)
        jmp     .L10
.L11:
        cmpb    $47, -29(%rbp)
        jle     .L12
        cmpb    $57, -29(%rbp)
        jg      .L12
        movl    $1, -12(%rbp)
        jmp     .L10
.L12:
        cmpb    $32, -29(%rbp)
        jle     .L10
        cmpb    $127, -29(%rbp)
        je      .L10
        movl    $1, -16(%rbp)
.L10:
        addl    $1, -24(%rbp)
.L8:
        movl    -24(%rbp), %eax
        cmpl    -28(%rbp), %eax
        jl      .L13
        movl    -4(%rbp), %edx
        movl    -8(%rbp), %eax
        addl    %eax, %edx
        movl    -12(%rbp), %eax
        addl    %eax, %edx
        movl    -16(%rbp), %eax
        addl    %edx, %eax
        movl    %eax, -20(%rbp)
        cmpl    $7, -28(%rbp)
        jle     .L14
        addl    $1, -20(%rbp)
.L14:
        cmpl    $5, -20(%rbp)
        je      .L15
        cmpl    $5, -20(%rbp)
        jg      .L5
        cmpl    $2, -20(%rbp)
        jg      .L16
        cmpl    $0, -20(%rbp)
        jns     .L17
        jmp     .L5
.L16:
        movl    -20(%rbp), %eax
        subl    $3, %eax
        cmpl    $1, %eax
        ja      .L5
        jmp     .L19
.L17:
        movl    $.LC1, %edi
        call    puts
        jmp     .L5
.L19:
        movl    $.LC2, %edi
        call    puts
        jmp     .L5
.L15:
        movl    $.LC3, %edi
        call    puts
        nop
.L5:
        leave
        ret
.LC4:
        .string "Enter a password: "
.LC5:
        .string "%64s"
main:
        pushq   %rbp
        movq    %rsp, %rbp
        subq    $80, %rsp
        movl    $.LC4, %edi
        movl    $0, %eax
        call    printf
        leaq    -80(%rbp), %rax
        movq    %rax, %rsi
        movl    $.LC5, %edi
        movl    $0, %eax
        call    __isoc23_scanf
        leaq    -80(%rbp), %rax
        movq    %rax, %rdi
        call    checkPassword
        movl    $0, %eax
        leave
        ret