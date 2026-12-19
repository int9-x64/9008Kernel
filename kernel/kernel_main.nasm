; Main File of the kernel

[BITS 64]

extern clearscreen

extern write_serial
extern print_string
extern write_string_serial
extern boot_pml4

global kernel_main
global ring3_test

section .text

kernel_main:

    call clearscreen
    call boot_pml4
    
    ret
.error:
    mov rax, error
    mov rsi, 5
    mov rdx, 0x0c
    call print_string
    ret
    
ring3_test:
    ret
     
section .data
    error db "Error"
    hello db "Hello", 10
