
; This File consists the TSS (Task State Segment) and IST (Interrupt Stack Table)

[BITS 64]

section .text

global init_tss
global tss_pointer

section .text
init_tss:

    mov dword [tss_table + 0], 0     ; Reserved

    mov qword [tss_table + 4], rsp  ; Ring0 Stack (RSP0)

    mov qword [tss_table + 12], 0   ; Ring1 Stack (RSP1)

    mov qword [tss_table + 20], 0   ; Ring2 Stack (RSP2)
    
    mov qword [tss_table + 28], 0   ; Reserved

    mov qword [tss_table + 36], 0   ; IST1 

    mov qword [tss_table + 44], 0   ; IST2 

    mov qword [tss_table + 52], 0   ; IST3 

    mov qword [tss_table + 60], 0   ; IST4 

    mov qword [tss_table + 68], 0   ; IST5 

    mov qword [tss_table + 76], 0   ; IST6 

    mov qword [tss_table + 84], 0   ; IST7 

    mov word [tss_table + 92], 0

    mov word [tss_table + 94], 0x0068

    mov ax, 0x28
    ltr ax

    ret
section .data
tss_table:
    times 0x68 db 0 
tss_end:

; Pointer To TSS
tss_pointer:
    dq tss_table
