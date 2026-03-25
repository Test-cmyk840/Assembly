.global _start
.intel_syntax noprefix

_start:
    nop
    nop
    mov rax, 0x11111111
    mov rbx, 0x22222222
    mov rcx, 0x33333333
    mov rdx, rbx
    push rdx 
    push rcx
    push rbx
    push rax 
    pop r8
    pop r9
    pop r10
    pop r11

    