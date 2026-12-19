; This file consist syscalls, their functions

[BITS 64]

section .text

global syscall_halt
global syscall_2

; Test syscall
syscall_halt:
    mov byte [0xb8000], 'T'
    mov byte [0xb8000+1], 0x08
    hlt
    jmp $

    ret

syscall_2:
    mov r15, 0
.loop:
    mov byte [0xb8000+r15], 0xff
    inc r15 
    jmp .loop
