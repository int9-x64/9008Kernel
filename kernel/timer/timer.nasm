;
; This File Consists Timer PIT

[BITS 64]

global init_pit_1ms

section .text 
init_pit_1ms:
    mov al, 0x36
    out 0x43, al

    mov al, 0xA9
    out 0x40, al

    mov al, 0x04 
    out 0x40, al
    ret

