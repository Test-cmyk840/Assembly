.global _start

.intel_syntax noprefix

.section .text

_start:
    mov eax,0
    mov ecx,10
    check:
        cmp ecx,0
        jnz looop
        jmp end

    looop:
        inc eax
        dec ecx
        jmp check
    end:
        nop

