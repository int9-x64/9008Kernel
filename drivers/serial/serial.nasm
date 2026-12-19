; Serial (COM1) Driver
[BITS 64]

%define COM1    0x3F8
%define COM_IN  0x3fd

global write_serial
global write_string_serial

write_serial:
; rax - char
    push rdi
    push dx
.wait:
    in al, COM_IN
    test al, 0x20
    jz .wait
    pop rax
    mov dx, COM1
    mov al, dil
    out dx, al
    pop dx
    ret

write_string_serial:
; rax - pointer to buffer 
; rsi - count of bytes
    push r9
    push r10

    mov r9, 0
    mov r10, rdi
.loop:
    cmp r9, rsi 
    jz .exit

    movzx rdi, byte [r10 + r9]
    call write_serial

    inc r9

    jmp .loop
.exit:
    pop r10 
    pop r9 
    ret
