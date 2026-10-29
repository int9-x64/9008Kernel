
; 64-bit entry point of kernel
; in this code setuping gdt and calling kernel_main

[bits 32]

; multiboot header
section .text
align 4

dd 0x1badb002      ; magic
dd 0x00000003      ; flags
dd 0xe4524ffb      ; checksum

global _start
extern kernel_main
extern Setup_long_mode
extern gdt_pointer
extern gdt_tss
extern tss_pointer
extern kernel_panic

_start:
    cli                                    ; setuping stack

    call Setup_long_mode

    mov ecx, 0xc0000080
    rdmsr
    or eax, (1 << 8)
    wrmsr
    mov eax,cr0
    or eax, (1 << 31)
    mov cr0,eax
    lgdt [gdt_pointer]                     ; loading gdt
    jmp 0x08:reload_cs                     ; reloading cs

reload_cs:
[bits 64]
    mov rsp, stack_top

    mov rax, tss_pointer
    mov word [gdt_tss + 0], 0x67
    mov word [gdt_tss + 2], ax
    shr rax, 16
    mov byte [gdt_tss + 4], al
    mov byte [gdt_tss + 5], 0b10001001
    mov byte [gdt_tss + 6], 0b00000000
    mov rax, tss_pointer
    shr rax, 8
    mov byte [gdt_tss + 7], al
    shr rax,8
    mov dword [gdt_tss + 8], eax
    mov word [gdt_tss + 12], 0

    call kernel_main

    mov rax, exit_kernel_main_panic
    mov rsi, 24
    call kernel_panic
section .data
    
; Setup Stack
section .bss
align 16
stack_bottom:
    resb 32768 
stack_top:

section .data
    exit_kernel_main_panic db "Exited From kernel_main",10
