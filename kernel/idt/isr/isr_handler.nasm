; ISR Default for CPU expections
[BITS 64]

global isr_common
extern print_string
extern kernel_panic

isr_common:
    push rax
    push rdi
    push rsi
    push rbx
    push rdx
    push rcx
    push r9
    push r10
    push r11
    push r12
    push r13
    push r14
    push r15

    mov r15, 0                      ; Reseting r15 for ring flag
    mov rax, [rsp + 16*8]           ; Checking cs
    test rax, 3                     ; Checking, ring 0 or ring 3
    jnz .ring3

    mov r15, 1                      ; Seting flag if ring 0

.ring3:
    mov rax, [rsp + 13*8]           ; Moving Vector Interrupt into rax
    cmp rax, 0                      ; Divisiton on zero
    jnz .skip0
    jmp division_error
.skip0:
    cmp rax, 1                      ; Debug Exception
    jnz .skip1
    jmp debug_exc
.skip1:
    cmp rax, 2                      ; NMI Interrupt
    jnz .skip2
    jmp nmi_interrupt

.skip2:
exit_int:
    pop r15
    pop r14
    pop r13
    pop r12
    pop r11
    pop r10
    pop r9
    pop rcx 
    pop rdx 
    pop rbx 
    pop rsi 
    pop rdi 
    pop rax 

    add rsp, 16                     ; Moving rsp for iretq

    iretq

division_error:                     ; If divisiton on zero into ring 3, printing message and continue
    cmp r15, 1
    jz .ring0
    mov rax, division_error_str
    mov rdx, 0x07
    mov rsi, 13
    call print_string
    jmp exit_int
.ring0:                             ; If into ring 0, calling Kernel Panic
    mov rax, division_error_str
    mov rsi, 31
    call kernel_panic

debug_exc:                          ; If debug exception into ring 3 ignoring
    cmp r15, 1 
    jz .ring0
    jmp exit_int
.ring0:                             ; If into ring 0, printing message on screen and making infinity loop
    mov rax, debug_exc_str
    mov rsi, 43
    mov rdx, 0x0a
    call print_string
    jmp $

nmi_interrupt:
    cmp r15, 1 
    jz .ring0
    jmp exit_int
.ring0:
    mov rax, nmi_interrupt_str
    mov rsi, 43
    call kernel_panic

section .data
    division_error_str db "Divisiton on 0 Into Kernel Mode"
    debug_exc_str db "Debug Exception! Jumping on Current Address"
    nmi_interrupt_str db "NMI Interrupt! It's can be Corrupted Memory"
