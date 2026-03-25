#updating
.global _start
.intel_syntax noprefix

.section .text
_start:
    nop
    mov rbx, 0x402000 
    mov  ah, byte ptr [rbx]
    mov al, byte ptr [rbx+1]
    mov r8w, word ptr [rbx]
    mov r9d , dword ptr [rbx]
    mov r10, qword ptr [rbx]
    

.section .data
    .string "ABCDEFGHIJKL"

