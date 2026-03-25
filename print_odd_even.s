.global _start
.intel_syntax noprefix

.section .text

_start:
    mov rax, 3             

check:
    and rax, 1               # check last bit
    cmp rax, 1
    je odd
    jmp even

even:
    mov rax, 1               # syscall: write
    mov rdi, 1               # stdout
    lea rsi, [even_msg]      # message
    mov rdx, 20              # length
    syscall
    jmp exit

odd:
    mov rax, 1               # syscall: write
    mov rdi, 1               # stdout
    lea rsi, [odd_msg]       # message
    mov rdx, 19             # length
    syscall
    jmp exit

exit:
    mov rax, 60              # exit
    mov rdi, 0
    syscall

.section .data
    even_msg: .string "This is even number\n"
    odd_msg:  .string "This is odd number\n"
