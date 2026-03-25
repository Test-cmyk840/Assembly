.global _start

.intel_syntax noprefix 

.section .text

_start:
    nop
    echo:
        lea rdi,[commandPath]
        lea rsi,[argv_array]
        mov rdx,0
        mov rax,59 #syscall number of execv
        syscall



.section .data 
    commandPath:
        .string "/bin/sudo"
    
    argument:
        .string "-l"
    
    argv_array:
        .quad commandPath #address of the commandPath
        .quad argument
        .quad 0

