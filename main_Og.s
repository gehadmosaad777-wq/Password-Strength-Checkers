getLength:
        movl    $0, %eax
        jmp     .L2
.L3:
        addl    $1, %eax
.L2:
        movslq  %eax, %rdx
        cmpb    $0, (%rdi,%rdx)
        jne     .L3
        ret
.LC0:
        .string "Strength: Weak"
.LC1:
        .string "Strength: Moderate"
.LC2:
        .string "Strength: Strong"
checkPassword:
        pushq   %rbx
        movq    %rdi, %rbx
        call    getLength
        movl    %eax, %edi
        movl    $0, %eax
        movl    $0, %r10d
        movl    $0, %r9d
        movl    $0, %r8d
        movl    $0, %esi
        jmp     .L5
.L14:
        movl    $1, %esi
.L6:
        addl    $1, %eax
.L5:
        cmpl    %edi, %eax
        jge     .L20
        movslq  %eax, %rdx
        movzbl  (%rbx,%rdx), %edx
        leal    -97(%rdx), %ecx
        cmpb    $25, %cl
        jbe     .L14
        leal    -65(%rdx), %ecx
        cmpb    $25, %cl
        jbe     .L15
        leal    -48(%rdx), %ecx
        cmpb    $9, %cl
        jbe     .L16
        subl    $33, %edx
        cmpb    $93, %dl
        ja      .L6
        movl    $1, %r10d
        jmp     .L6
.L15:
        movl    $1, %r8d
        jmp     .L6
.L16:
        movl    $1, %r9d
        jmp     .L6
.L20:
        addl    %r8d, %esi
        addl    %r9d, %esi
        addl    %r10d, %esi
        cmpl    $7, %edi
        jle     .L8
        addl    $1, %esi
.L8:
        cmpl    $4, %esi
        jg      .L9
        cmpl    $3, %esi
        jge     .L10
        cmpl    $2, %esi
        ja      .L4
        movl    $.LC0, %edi
        call    puts
.L4:
        popq    %rbx
        ret
.L9:
        cmpl    $5, %esi
        jne     .L4
        movl    $.LC2, %edi
        call    puts
        jmp     .L4
.L10:
        movl    $.LC1, %edi
        call    puts
        jmp     .L4
.LC3:
        .string "Enter a password: "
.LC4:
        .string "%64s"
main:
        pushq   %rbx
        subq    $80, %rsp
        movl    $.LC3, %edi
        movl    $0, %eax
        call    printf
        movq    %rsp, %rsi
        movl    $.LC4, %edi
        movl    $0, %eax
        call    __isoc23_scanf
        movq    %rsp, %rdi
        call    checkPassword
        movq    stdin(%rip), %rdi
        call    getc
        movq    stdin(%rip), %rdi
        call    getc
        movl    $0, %eax
        addq    $80, %rsp
        popq    %rbx
        ret