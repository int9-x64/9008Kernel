
; IDT (Interrupt Descriptor Table) Init
; I will make minimal handlers (syscall, default ISR), other handlers later

[BITS 64]

default rel

global init_idt
extern isr_default
extern syscall_hand


section .text

init_idt:
; Default isr handler
    mov rax, isr_default
    mov word [idt + 0], ax
    mov word [idt + 2], 0x08
    mov byte [idt + 4], 0b00000000
    mov byte [idt + 5], 0b11110111
    shr rax, 16
    mov word [idt + 6], ax
    shr rax, 16 
    mov dword [idt + 8], eax
    shr rax, 32
    mov dword [idt + 12], eax

; Syscalls Handler (int 0x80)
    mov rax, syscall_hand
    mov word [idt + 0x80*16 + 0], ax
    mov word [idt + 0x80*16 + 2], 0x08
    mov byte [idt + 0x80*16 + 4], 0b00000000
    mov byte [idt + 0x80*16 + 5], 0b11110111
    shr rax, 16
    mov word [idt + 0x80*16 + 6], ax
    shr rax, 16 
    mov dword [idt + 0x80*16 + 8], eax
    shr rax, 32
    mov dword [idt + 0x80*16 + 12], eax

    lidt [idt_pointer] 
    ret

; It's need for address

section .data

idt:
    times 1024 dq 0

idt_end:
; Pointer for IDT (Interrupt Descriptor Table)
idt_pointer:
    dw idt_end - idt - 1     
    dq idt
