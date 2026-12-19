getLength:
        pushq   %rbp              
        movq    %rsp, %rbp
        movq    %rdi, -24(%rbp)    // save the address
        movl    $0, -4(%rbp)       // length = 0
        jmp     .L2                // test the loop condition first
.L3:
        addl    $1, -4(%rbp)       // length++
.L2:
        movl    -4(%rbp), %eax
        movslq  %eax, %rdx         // rdx = length (64-bit)
        movq    -24(%rbp), %rax
        addq    %rdx, %rax         //rax = address of password[length]
        movzbl  (%rax), %eax       // eax = password[length]
        testb   %al, %al           // is it '\0' ?
        jne     .L3                // no: keep counting
        movl    -4(%rbp), %eax     // return length
        popq    %rbp
        ret
.LC0:
        .string "Strength: Weak"
.LC1:
        .string "Strength: Moderate"
.LC2:
        .string "Strength: Strong"

checkPassword:
        pushq   %rbp
        movq    %rsp, %rbp
        subq    $48, %rsp          // room for the local variables
        movq    %rdi, -40(%rbp)
        movq    -40(%rbp), %rax
        movq    %rax, %rdi
        call    getLength
        movl    %eax, -28(%rbp)   // length = getLength(password)
        movl    $0, -4(%rbp)      // lower = 0
        movl    $0, -8(%rbp)      // upper = 0
        movl    $0, -12(%rbp)     // digit =0
        movl    $0, -16(%rbp)     // special = 0
        movl    $0, -24(%rbp)     // i =0
        jmp     .L6
.L11:
        movl    -24(%rbp), %eax  // eax = i
        movslq  %eax, %rdx       // rdx = i
        movq    -40(%rbp), %rax  // rax = password
        addq    %rdx, %rax       
        movzbl  (%rax), %eax     
        movb    %al, -29(%rbp)  
        cmpb    $96, -29(%rbp)   
        jle     .L7
        cmpb    $122, -29(%rbp)  
        jg      .L7
        movl    $1, -4(%rbp)
        jmp     .L8
.L7:
        cmpb    $64, -29(%rbp)
        jle     .L9
        cmpb    $90, -29(%rbp)
        jg      .L9
        movl    $1, -8(%rbp)
        jmp     .L8
.L9:
        cmpb    $47, -29(%rbp)
        jle     .L10
        cmpb    $57, -29(%rbp)
        jg      .L10
        movl    $1, -12(%rbp)
        jmp     .L8
.L10:
        cmpb    $32, -29(%rbp)
        jle     .L8
        cmpb    $127, -29(%rbp)
        je      .L8
        movl    $1, -16(%rbp)
.L8:
        addl    $1, -24(%rbp)
.L6:
        movl    -24(%rbp), %eax // eax = i
        cmpl    -28(%rbp), %eax  //length, i
        jl      .L11
        movl    -4(%rbp), %edx
        movl    -8(%rbp), %eax
        addl    %eax, %edx
        movl    -12(%rbp), %eax
        addl    %eax, %edx
        movl    -16(%rbp), %eax
        addl    %edx, %eax
        movl    %eax, -20(%rbp)
        cmpl    $7, -28(%rbp)
        jle     .L12
        addl    $1, -20(%rbp)
.L12:
        cmpl    $5, -20(%rbp) // score
        je      .L13
        cmpl    $5, -20(%rbp)
        jg      .L19
        cmpl    $2, -20(%rbp)
        jg      .L15
        cmpl    $0, -20(%rbp)
        jns     .L16
        jmp     .L19
.L15:
        movl    -20(%rbp), %eax
        subl    $3, %eax 
        cmpl    $1, %eax 
        ja      .L19
        jmp     .L18
.L16:
        movl    $.LC0, %edi
        call    puts
        jmp     .L14
.L18:
        movl    $.LC1, %edi
        call    puts
        jmp     .L14
.L13:
        movl    $.LC2, %edi
        call    puts
        nop
.L14:
.L19:
        nop
        leave
        ret
.LC3:
        .string "Enter a password: "
.LC4:
        .string "%64s"
main:
        pushq   %rbp
        movq    %rsp, %rbp
        subq    $80, %rsp  
        movl    $.LC3, %edi
        movl    $0, %eax
        call    printf
        leaq    -80(%rbp), %rsi
        movl    $.LC4, %edi
        movl    $0, %eax
        call    __isoc23_scanf
        leaq    -80(%rbp), %rdi
        call    checkPassword
        call    getchar       
        call    getchar
        movl    $0, %eax      
        leave
        ret
