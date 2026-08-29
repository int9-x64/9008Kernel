; In this file code fot isr_default and syscall 

[BITS 64]
    global isr_default
    global syscall_hand
    extern syscall_halt


section .text
; Isr i make later
isr_default:
    iret

; Int 0x80 syscall
syscall_hand:
    push rax
    push rdx
    push rcx
    push rbx

    cmp eax,SYSCALL_COUNT
    jae .unknown
    call [syscall_table + rax*4]

    pop rbx
    pop rcx 
    pop rdx
    pop rax

    iret

.unknown:
    mov rax,-1 
    iret 

section .data

align 1
syscall_table:
    dq syscall_halt ; 1
syscall_end:
SYSCALL_COUNT equ (syscall_end - syscall_table) / 4

