; Main File of the kernel

[BITS 64]

extern clearscreen
extern printchar
extern printchar_xy
extern print_string_xy
extern init_idt
extern print_string
extern wait_read_key
extern wait_ascii_key
extern init_entropy
extern init_tss

global kernel_main

section .text

kernel_main:

    call clearscreen
    call init_idt
    call init_entropy
    call init_tss

    mov rax,string
    mov rdx,0x08
    mov rsi,12
    call print_string
    ret
    
section .data
    string db "Hello World!"
