#Transform the string "HEllo WOrLDD" into "BaTch35 Task" using only arithmetic operations instructions.
#- First create "HEllo WOrLDD" string variable in the data section.
#Note: You can use mov instruction once for moving the memory address of string.
.global _start
.intel_syntax noprefix

.section .text 
_start: 
    nop
    mov rax, 0x402000
    sub byte ptr [rax],6 # H --> B
    add byte ptr [rax+1],28 # E --> a
    sub byte ptr [rax+2],24# l --> T
    sub byte ptr [rax+3],9  # l --> c
    sub byte ptr [rax+4],7 #o --> h
    add byte ptr [rax+5],19 # -mov al, 0x09
    ->35 
    sub byte ptr [rax+6],34 #  --> 
    sub byte ptr [rax+7],47# W -- > T
    sub byte ptr [rax+8],30# O --> a
    add byte ptr [rax+9],21 #r --> s
    add byte ptr [rax+10],47#L -->k   
    add byte ptr [rax+11],7 
    




.section .data
    .string "HEllo WOrLDD"



