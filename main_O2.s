getLength:
        cmpb    $0, (%rdi)
        je      .L3
        subq    $8, %rsp
        addq    $1, %rdi
        call    strlen
        addq    $8, %rsp
        addl    $1, %eax
        ret
.L3:
        xorl    %eax, %eax
        ret
.LC0:
        .string "Strength: Weak"
.LC1:
        .string "Strength: Moderate"
.LC2:
        .string "Strength: Strong"
checkPassword:
        cmpb    $0, (%rdi)
        je      .L10
        movq    %rdi, %rax
        leaq    1(%rdi), %rdi
        xorl    %edx, %edx
        movq    %rdi, %rcx
.L11:
        addq    $1, %rcx
        movslq  %edx, %rsi
        addl    $1, %edx
        cmpb    $0, -1(%rcx)
        jne     .L11
        addq    %rdi, %rsi
        xorl    %r9d, %r9d
        xorl    %r11d, %r11d
        xorl    %r10d, %r10d
        xorl    %r8d, %r8d
        jmp     .L13
.L23:
        leal    -65(%rcx), %edi
        cmpb    $25, %dil
        jbe     .L18
        leal    -48(%rcx), %edi
        cmpb    $9, %dil
        jbe     .L19
        subl    $33, %ecx
        cmpb    $93, %cl
        setbe   %cl
        movzbl  %cl, %ecx
        orl     %ecx, %r9d
.L12:
        addq    $1, %rax
        cmpq    %rax, %rsi
        je      .L22
.L13:
        movzbl  (%rax), %ecx
        leal    -97(%rcx), %edi
        cmpb    $25, %dil
        ja      .L23
        addq    $1, %rax
        movl    $1, %r8d
        cmpq    %rax, %rsi
        jne     .L13
.L22:
        addl    %r10d, %r8d
        addl    %r11d, %r8d
        addl    %r9d, %r8d
        cmpl    $7, %edx
        jle     .L14
        addl    $1, %r8d
        cmpl    $5, %r8d
        jne     .L14
        movl    $.LC2, %edi
        jmp     puts
.L18:
        movl    $1, %r10d
        jmp     .L12
.L19:
        movl    $1, %r11d
        jmp     .L12
.L14:
        cmpl    $2, %r8d
        jle     .L10
        movl    $.LC1, %edi
        jmp     puts
.L10:
        movl    $.LC0, %edi
        jmp     puts
.LC3:
        .string "Enter a password: "
.LC4:
        .string "%64s"
main:
        subq    $88, %rsp
        movl    $.LC3, %edi
        xorl    %eax, %eax
        call    printf
        movq    %rsp, %rsi
        movl    $.LC4, %edi
        xorl    %eax, %eax
        call    __isoc23_scanf
        movq    %rsp, %rdi
        call    checkPassword
        movq    stdin(%rip), %rdi
        call    getc
        movq    stdin(%rip), %rdi
        call    getc
        xorl    %eax, %eax
        addq    $88, %rsp
        ret