; Main File of the kernel

[BITS 64]

extern clearscreen
extern init_idt
extern init_entropy
extern init_tss
extern init_pit_1ms
extern print_string
extern kalloc
extern kfree
extern init_kalloc
extern printchar
extern init_bitmap
extern next_free_page
extern clear_bit
extern write_string_serial
extern write_serial

global kernel_main

section .text

kernel_main:

    call clearscreen
    call init_idt
    call init_entropy
    call init_tss
    call init_pit_1ms
    call init_bitmap
    
    mov rdx, 5
    call kalloc
    mov rdi, [next_free_page]
    mov rdx, 5
    call kfree
    mov rax, 'O' 
    mov rdx, 0x0f
    call printchar
    mov rax,2

    mov rax, hello
    mov rsi, 6 
    call write_string_serial
    mov rax, 'X'
    call write_serial
    ret
.error:
    mov rax, error
    mov rsi, 5
    mov rdx, 0x0c
    call print_string
    ret
    
section .data
    error db "Error"
    hello db "Hello", 10
