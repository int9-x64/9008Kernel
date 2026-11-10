; This File consists Allocator

[BITS 64]

global setup_page

section .text

setup_page:
    mov rax, pdpt
    or rax, 0b00000111
    mov [pml4], rax

    mov rax, pd
    or rax, 0b00000111
    mov [pdpt], rax

    mov rax, 0x1000000000
    or rax, 0b10000111
    mov [pd], rax

    mov rax, pml4
    mov cr3, rax
    
    ret
phys_to_virt:
    add rax, 0xFFFF800000000000
    ret

virt_to_phys:
    sub rax, 0xFFFF800000000000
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
