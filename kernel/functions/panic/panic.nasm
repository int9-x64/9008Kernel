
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

    push rdi 
    push rbx

    mov r14, rdi
    mov r15, rbx

    mov rdi, panic_string
    mov rsi, 17

    call write_string_serial

    mov rdi, r14
    mov rsi, r15

    call write_string_serial

    mov rdi, system_halt_msg
    mov rbx, 16
    call write_string_serial

    mov rdi, r14
    mov rbx, r15

    mov rdi, panic_string
    mov rsi, 0x0c
    mov rbx, 17

    call print_string

    mov rdi, r14
    mov rbx, r15

    call print_string

    mov rdi, system_halt_msg
    mov rbx, 16
    call print_string

    cli
    hlt
    jmp $

section .data
    panic_string db "Kernel Panic!!!", 10, 10
    system_halt_msg db 10,"System Halted!"
