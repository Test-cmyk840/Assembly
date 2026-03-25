.global _start
.intel_syntax noprefix

.section .text
_start:
    nop

    read:
        mov rax, 0 # read syscall number
        mov rdi, 0 # fd = 0 ; std input 
        lea rsi, [userInp] # address of userInput 
        mov rdx, 10 # how many bytes to take from user as input
        syscall
    
    open:
        mov rax, 2 # syscall number for open
        lea rdi, [fileName] # loading filename address in rdi
        mov rsi, 2 #  grep -Ri "O_RDWR" /lib ; fcntl.h:#define O_RDWR 00000002
        mov rdx, 0 #  no special type of permission
        syscall
    write:
        mov rax, 1 # syscall number for write
        mov rdi, 3 # 3 == fd for output.txt to write into
        lea rsi, [userInp] # address from where to write from
        mov rdx, 10 # number of bytes to write from that userInp address
        syscall
    exit:
        mov rax, 60
        mov rdi, 1
        syscall
        
.section .data
    userInp:
        .space 100
    fileName:
        .string "output.txt"

