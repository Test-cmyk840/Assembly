.global _start
.intel_syntax noprefix

.section .text

_start:
    nop

    arkoLabel:
        mov rax, 1
        mov rbx, 2

    arkoarkoLabel:
        mov rcx, 3
        lea rax, stringkoLabel

.section .data
    stringkoLabel:
        .string "AAAAAA"


#directive
    another:
        .quad 0x1234567890abcdef
    bitkovalue:
        .int 0xabcdef09, 0x91abcdef

