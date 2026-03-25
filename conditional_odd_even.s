.global _start

.intel_syntax noprefix

.section .text

_start:
    mov rax,3

    check:
        and rax,1
        cmp rax,1
        je odd
        jmp even

        even:
            mov rdi,0
            jmp end
        
        odd:
            mov rdi,1
            jmp end

        end:
            nop

            