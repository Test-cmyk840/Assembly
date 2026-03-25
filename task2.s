#TASK
#- Define two strings “HELLO” and “BATCH33” on data section.
#- Copy the address of “HELLO” in rax and “BATCH35” in rbx
#- Make rcx, rdx, r8-r10 → “H”, “E”, “L”, “L”, “O” respectively using ptr
#- Make r11-r15 → “B”, “A”, “T”, “C” , “H” respectively using ptr
#- Put the string “HELLO” in 0x402500 and string “BATCH33” in 0x402600

.global _start
.intel_syntax noprefix

.section .text 
_start: 
    nop 
    mov rax, 0x402000
    mov rbx, 0x402006
    mov cl, byte ptr [rax]
    mov dl, byte ptr [rax+1]
    mov r8b, byte ptr [rax+2]
    mov r9b, byte ptr [rax+3]
    mov r10b, byte ptr [rax+4]


    mov r11b, byte ptr [rbx]      
    mov r12b, byte ptr [rbx+1]    
    mov r13b, byte ptr [rbx+2]    
    mov r14b, byte ptr [rbx+3]    
    mov r15b, byte ptr [rbx+4]    

    mov rdi, 0x402500
    mov rsi, 0x402600
    mov ebp, dword ptr [rax]
    mov dword ptr [rdi], ebp
    mov byte ptr [rdi+4],r10b


    #mov byte ptr [rdi], cl
    #mov byte ptr [rdi+1], dl
    #mov byte ptr [rdi+2], r8b
    #mov byte ptr [rdi+3], r9b
    #mov byte ptr [rdi+4], r10b

    
    mov rbp, qword ptr [rbx]
    mov qword ptr [rsi],rbp
    
    # mov byte ptr [rsi], r11b
    # mov byte ptr [rsi+1], r12b
    # mov byte ptr [rsi+2], r13b
    # mov byte ptr [rsi+3], r14b
    # mov byte ptr [rsi+4], r15b
    # mov byte ptr [rsi+5], 0x33 # '0x33' == 3 in acsii
    # mov byte ptr [rsi+6], 0x35 # '0x35' == 5 in ascii

.section .data
    .string "HELLO" # 0x402000
    .string "BATCH35" # 0x402006


#unsigned half in rdx and lower half in rax
