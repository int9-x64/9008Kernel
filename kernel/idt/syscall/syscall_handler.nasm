; Legacy int 0x80 Syscall Handler For Test (It will be removed later)
[BITS 64]

global syscall_hand
extern syscall_2
extern syscall_halt

section .text
; Int 0x80 syscall
syscall_hand:
    push rax
    push rdx
    push rcx
    push rbx

    cmp rax,1
    jne .skip_1
    call syscall_halt
.skip_1:
    cmp rax,2
    jne .skip_2
    call syscall_2
.skip_2:

    pop rbx
    pop rcx 
    pop rdx
    pop rax

    iretq

.unknown:
    mov rax,-1 
    iret 

