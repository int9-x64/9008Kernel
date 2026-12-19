; This File consists Allocator

[BITS 64]

global alloc
global boot_pml4

section .text

alloc:
; rdi - bytes for alloc
    push rdi

    mov rax, pdpt
    or rax, 0b00000111
    mov [pml4], rax

    mov rax, pd
    or rax, 0b00000111
    mov [pdpt], rax

    pop rax
    or rax, 0b10000111
    mov [pd], rax

    mov rax, pml4
    mov cr3, rax
    
    ret

boot_pml4:
; Setup Minimal PML4 Table for kernel work
    mov rax, pdpt
    or rax, 0b00000011
    mov [pml4], rax

    mov rax, pd
    or rax, 0b00000011
    mov [pdpt], rax

    mov rax, 0x40000000
    or rax, 0b10000011
    mov [pd], rax

    mov rax, pml4
    mov cr3, rax
    
    ret
section .bss
    bitmap:         resq 1 
    mem_start:      resq 1
    total_pages:    resq 1

section .data
align 4096
    pml4:   times 512 dq 0
    pdpt:   times 512 dq 0
    pd:     times 512 dq 0
