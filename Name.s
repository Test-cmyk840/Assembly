.global _start

.intel_syntax noprefix

.section .text

_start:
    nop 

    write:
        mov rax,1 #rax=1 i.e syscall number of write

        # first parameter rdi == unsigned int fd 
        # file descriptor (0,1,2)
        # 0 ----> stdinput
        # 1 -----> stdoutput
        # 2 -----> stderror

        mov rdi,1 # 1----> standard output

        # 2nd parameter rsi (const char *buf)
        lea rsi, [mystring]

        # 3rd parameter rdx (size_t count) i.e size of string
        mov rdx ,45

        # system call after setting the parameters

        syscall
    

    exit:
        mov rax,60
        # int error_code (rdi)===
        mov rdi,2
        syscall

.section .data
 mystring:
        .string "Hello World"
        .byte 0xa
    name:
        .string "My Name is Rojit Lamichhane"
        .byte 0xa

