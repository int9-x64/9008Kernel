
; This File consists 64 bit GDT (Global Descriptor Table)

[BITS 64]

global gdt_start
global gdt_end
global gdt_pointer
global gdt_data_user
global gdt_tss

extern tss_pointer

section .data

gdt_start:
align 8
    dq 0x0000000000000000      ; NULL Descriptor

; Segment For Kernel (Ring0) Code
gdt_code_kernel:
    dw 0xffff                  ; Limit
    dw 0                       ; Base            
    db 0                       ; Base
    db 0b10011010              ; Present 1, Ring 0, Task Segment, Executable, DC 0
    db 0b10101111              ; Flags: 4kb block, Long mode, 0, limit
    db 0                       ; Base 

; Segment For Kernel (Ring0) Data
gdt_data_kernel:
    dw 0xffff                  ; Limit
    dw 0                       ; Base            
    db 0                       ; Base
    db 0b10010010              ; Present 1, Ring 0, Task Segment, Not Executable, DC 0
    db 0b11001111              ; Flags: 4kb block, Long mode, 0, limit
    db 0                       ; Base 

; Segment For User (Ring3) Code
gdt_code_user:
    dw 0xffff                  ; Limit                                                   
    dw 0                       ; Base            
    db 0                       ; Base
    db 0b11111010              ; Present 1, Ring 3, Task Segment, Executable, DC 1
    db 0b10101111              ; Flags: 4kb block, Long mode, 0, limit
    db 0                       ; Base 

; Segment For User (Ring3) Data
gdt_data_user:
    dw 0xffff                  ; Limit                                                                 
    dw 0                       ; Base            
    db 0                       ; Base
    db 0b11110010              ; Present 1, Ring 3, Task Segment, Not Executable, DC 1
    db 0b11001111              ; Flags: 4kb block, Long mode, 0, limit
    db 0                       ; Base 

; TSS (Task State Segment) Segment
;    dw 0x0068
;    dw (tss_pointer & 0xFFFF)
;    db ((tss_pointer >> 16) & 0xFF)
;    db 0b10001001
;    db 0b00000000 
;    db ((tss_pointer >> 24) & 0xFF)
;    dd ((tss_pointer >> 32) & 0xFFFFFFFF)
;    dd 0x00000000
gdt_tss:
    dq 0 
    dq 0


gdt_end:

; Pointer for GDT
gdt_pointer:
    dw gdt_end - gdt_start - 1 ; Calculating
    dq gdt_start
