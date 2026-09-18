
; IDT (Interrupt Descriptor Table) Init
; I will make minimal handlers (syscall, default ISR), other handlers later

[BITS 64]

global init_idt
extern isr0
extern isr1
extern isr2
extern syscall_hand

section .text

init_idt:
; Divisiton On Zero handler
    mov rax, isr0
    mov word [idt + 0], ax                      ; Address
    mov word [idt + 2], 0x08                    ; GDT Selector
    mov byte [idt + 4], 0b00000000              ; Zero
    mov byte [idt + 5], 0b11101111              ; Attributes
    shr rax, 16
    mov word [idt + 6], ax                      ; Address
    shr rax, 16 
    mov dword [idt + 8], eax                    ; Address
    mov dword [idt + 12], 0

; Debug Exception handler
    mov rax, isr1
    mov word [idt + 0x01*16 + 0], ax                      ; Address
    mov word [idt + 0x01*16 + 2], 0x08                    ; GDT Selector
    mov byte [idt + 0x01*16 + 4], 0b00000000              ; Zero
    mov byte [idt + 0x01*16 + 5], 0b11101111              ; Attributes
    shr rax, 16
    mov word [idt + 0x01*16 + 6], ax                      ; Address
    shr rax, 16 
    mov dword [idt + 0x01*16 + 8], eax                    ; Address
    mov dword [idt + 0x01*16 + 12], 0
; NMI Interrupt handler
    mov rax, isr2
    mov word [idt + 0x02*16 + 0], ax                      ; Address
    mov word [idt + 0x02*16 + 2], 0x08                    ; GDT Selector
    mov byte [idt + 0x02*16 + 4], 0b00000000              ; Zero
    mov byte [idt + 0x02*16 + 5], 0b11101111              ; Attributes
    shr rax, 16
    mov word [idt + 0x02*16 + 6], ax                      ; Address
    shr rax, 16 
    mov dword [idt + 0x02*16 + 8], eax                    ; Address
    mov dword [idt + 0x02*16 + 12], 0

; Syscalls Handler (int 0x80)
    mov rax, syscall_hand                       
    mov word [idt + 0x80*16 + 0], ax           ; Address       
    mov word [idt + 0x80*16 + 2], 0x08         ; GDT Selector
    mov byte [idt + 0x80*16 + 4], 0b00000000   ; Zero
    mov byte [idt + 0x80*16 + 5], 0b11101111   ; Attributes
    shr rax, 16                                               
    mov word [idt + 0x80*16 + 6], ax           ; Address
    shr rax, 16                                               
    mov dword [idt + 0x80*16 + 8], eax         ; Address
    mov dword [idt + 0x80*16 + 12], 0

    lidt [idt_pointer] 
    ret

; It's need for address

section .data

idt:
    times 512 dq 0

idt_end:
; Pointer for IDT (Interrupt Descriptor Table)
idt_pointer:
    dw idt_end - idt - 1     
    dq idt
