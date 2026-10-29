; Main File of the kernel

[BITS 64]

extern clearscreen
extern init_idt
extern init_entropy
extern init_tss
extern init_pit_1ms
extern kalloc
extern kfree
extern init_kalloc
extern printchar
extern init_bitmap
extern next_free_page
extern clear_bit
extern write_string_stdio
extern write_string_serial
extern print_string
extern stdio_buffer
extern Enter_ring_3

global kernel_main
global ring3_test

section .text

kernel_main:

    call clearscreen
    call init_idt
    call init_entropy
    call init_tss
    call init_pit_1ms
    call init_bitmap
    
    mov rdx, 0x10000000
    call kalloc
    call Enter_ring_3

    ret
.error:
    mov rax, error
    mov rsi, 5
    mov rdx, 0x0c
    call print_string
    ret
    
ring3_test:
     mov rax, 0 
     mov rdi, 0 
     div rdi 
     ret
     
section .data
    error db "Error"
    hello db "Hello", 10
