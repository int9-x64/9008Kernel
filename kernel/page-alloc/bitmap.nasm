; This file consists bitmap of pages

[BITS 64]

section .text

get_physaddr:
; input: rax - virtual address
; output: rax - physical address
    mov r15, rax

    shr rax, 22
    mov rsi, rax

    mov rax, r15

    shr rax, 12
    and rax, 0x03FF
    mov rdi, rax

    imul rsi, rsi, 0x400
    add rsi, 0xffc00000

    mov r9, [rsi + rdi]
    and r9, ~0xFFF

    mov r10, r9 

    and r11, 0xFFF

    add r10, r11

    ret
