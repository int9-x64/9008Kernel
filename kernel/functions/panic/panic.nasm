
; In this file Function for Kernel panic

[BITS 64]

extern print_string
extern write_string_serial
extern write_serial

global kernel_panic
section .text
kernel_panic:
; rax - Reason for panic (Text for User)
; rsi - Length of meddage
    push rax 
    push rsi

    mov rax, panic_string
    mov rdx, 0x0c
    mov rsi, 17

    call print_string

    pop rsi
    pop rax

    call print_string

    mov rax, system_halt_msg
    mov rsi, 16
    call print_string

    cli
    hlt
    jmp $

section .data
    panic_string db "Kernel Panic!!!", 10, 10
    system_halt_msg db 10,"System Halted!"
