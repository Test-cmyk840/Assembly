.global _start
.intel_syntax noprefix

.section .text
_start:

    nop
    nop
    mov rax, 0x123456789abcdef
    mov al, 0xcc 
    mov ah, 0xdd
    mov ax, 0xeeee
    mov eax, 0xaaaaaaaa

.section .data
    .string "ABC"
    .ascii "DEF"
    .asciz "HIJ"
    .ascii "NOP"
    .string "Uvw"
    