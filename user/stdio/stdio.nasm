; This File consists Kernel Message buffer (stdio)
[BITS 64]

global stdio_buffer
global stdio_point
global write_stdio
global write_string_stdio

section .text
write_stdio:
; rax - char
    push r9 
    push r10

    mov r9, stdio_buffer
    mov r10, [stdio_point]

    mov [r9 + r10], al 
    inc word [stdio_point]

    pop r10
    pop r9
    ret

write_string_stdio:
; rax - pointer to buffer
; rsi - count of bytes
    push r9 
    push r10 
    push rax

    mov r9, 0 
    mov r10, rax
.loop:
    cmp r9, rsi 
    jz .exit

    mov byte al, [r10 + r9]
    call write_stdio

    inc r9
    jmp .loop
.exit:
    pop rax
    pop r10 
    pop r9
    ret

;section .bss
;stdio_buffer:
;    resb 65535    ; 65535 Bytes for stdio

section .data 
stdio_buffer times 65535 db 0
stdio_point dw 0   ; Number of free byte in stdio
