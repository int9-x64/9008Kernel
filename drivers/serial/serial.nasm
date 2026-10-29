; Serial (COM1) Driver
[BITS 64]

global write_serial
global write_string_serial

write_serial:
; rax - char
    push rax
    push dx
.wait:
    in al, 0x3fd
    test al, 0x20
    jz .wait
    pop rax
    mov dx, 0x3F8
    out dx, al
    pop dx
    ret

write_string_serial:
; rax - pointer to buffer 
; rsi - count of bytes
    push r9
    push r10

    mov r9, 0
    mov r10, rax
.loop:
    cmp r9, rsi 
    jz .exit

    movzx rax, byte [r10 + r9]
    call write_serial

    inc r9

    jmp .loop
.exit:
    pop r10 
    pop r9 
    ret
