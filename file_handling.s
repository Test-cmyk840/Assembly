.global _start
.intel_syntax noprefix

.section .text

_start:
    nop

    open:
        # ==== syscall number setup =====
        mov rax,2 # ----> syscall number for open

        # ===== 1st parameter rdi (const char *filename) ====
        lea rdi,[filename]

        # === 2nd parameter (int flags) [rsi] ===
        mov rsi,0 #0 ===> read only flag (0_RDONLY)

        # === 3rd parameter (umode_t mode) [rdx]  ===
        mov rdx,0 # no special permisssion

        #system call
        syscall


    read:
        # ==== syscall number setup =====
        mov rax,0 # ---> syscall number for read

        # # ===== 1st parameter rdi (unsigned int fd) ===
        mov rdi ,3 # 3 == fd number for flag.txt which was returned via open() syscall

        # === 2nd parameter (char *buf) [rsi]
        lea rsi, [readcontent]

        # == 3rd parameter rdx (size_t count) ===
        mov rdx,15 # === how many bytes to read  from that file

        #system call
        syscall


    write:

    mov rax,1 #rax=1 i.e syscall number of write

        # first parameter rdi == unsigned int fd 
        # file descriptor (0,1,2)
        # 0 ----> stdinput
        # 1 -----> stdoutput
        # 2 -----> stderror

        mov rdi,1 # 1----> standard output

        # 2nd parameter rsi (const char *buf)
        lea rsi, [readcontent]

        # 3rd parameter rdx (size_t count) i.e size of string
        mov rdx ,15

        # system call after setting the parameters

        syscall

    close:
        mov rax,3 #syscall for close 
        mov rdi,3 # file descriptor for fd flag.txt
        syscall
    
    exit:
        mov rax,60
        # int error_code (rdi)===
        mov rdi,2
        syscall

.section .data
    filename:
        .string "flag.txt"
    
    readcontent:
        .space 20

