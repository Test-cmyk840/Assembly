.global _start
.intel_syntax noprefix

.section .text

_start:
    nop

   aaaa:
    mov rax,10
    mov rbx,20
    jmp cccc
    bbbbb:
        add rax,10

    cccc:
        sub rbx,10

