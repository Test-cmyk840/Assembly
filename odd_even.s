.global _start

.intel_syntax noprefix

.section .text

_start:
    nop
    mov rax,6
    
    chck:
        mov rbx,2
        div rbx
        cmp rdx, 0
        je even
        jmp odd 
    even:
        mov rdi,0
        jmp end
    
    odd:
        mov rdi,1
    
    end:
        nop
     

  