; In this file code fot isr_default and syscall 

[BITS 64]

global isr0
global isr1
global isr2

extern isr_common

section .text
isr0:
    push qword 0 
    push qword 0
    jmp isr_common

isr1:
    push qword 0
    push qword 1 
    jmp isr_common
isr2:
    push qword 0 
    push qword 2
    jmp isr_common

