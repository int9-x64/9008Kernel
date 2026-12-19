; VGA Driver (0xB8000) 80x25

[BITS 64]

default rel

global cursor_x
global cursor_y
global clearscreen
global printchar
global printchar_xy
global print_string_xy
global print_string

%define VGA_ADDR    0xB8000
%define VGA_WEIGH   80
%define VGA_HEIGH   25

section .text

clearscreen:
; Function For clear screen
    mov rcx, 0                          ; Loop for clear screen
.loop:
    inc rcx
    mov byte [VGA_ADDR + rcx], 0         ; NULL Byte
    cmp rcx, (VGA_HEIGH * VGA_WEIGH) * 2
    jne .loop

    mov word [cursor_x], 0
    mov word [cursor_y], 0

    ret 

printchar_xy:
; Function for print char on X and Y position
; rdi - symbol
; rsi - color
; rbx - x
; rcx - y
    push rbx

    imul rbx, rbx, 80                  ; Calculating position
    add rbx, rcx
    mov [VGA_ADDR + rbx*2], dil          ; Symbol
    mov [VGA_ADDR + rbx*2 + 1], sil      ; Attribute

    pop rbx

    ret

printchar:
; Function for print char on cursor_x and cursor_y
; rdi - symbol
; rsi - color
    push rcx 
    push rbx

    movzx rcx, word [cursor_y]         ; Moving position to registers
    movzx rbx, word [cursor_x]         

    imul rcx, rcx, 80                  ; Calculating Position
    add rcx, rbx

    cmp dil, 10 
    je .out
    mov [VGA_ADDR + rcx*2], dil          ; Symbol
    mov [VGA_ADDR + rcx*2 + 1], sil      ; Attribute
    inc word [cursor_x]                ; Incrimenting X

    cmp word [cursor_x], 80            ; If X > 80 incrimenting Y
    je .out

    pop rbx
    pop rcx

    ret
.out:
    mov word [cursor_x], 0 
    inc word [cursor_y]

    pop rbx 
    pop rcx

    ret

print_string_xy:
; Function for printing string on X and Y
; rax - pointer to string
; rdx - color
; rsi - count of bytes
; rbx - x
; rcx - y
    mov rax,rdi
    mov r10,r9
    xor r11,r11                                 ; Need for counter
.loop:

    cmp r10,r11                                 ; Know, done or not done
    je .done

    movzx rdi, byte [rax + r11]                 ; Calculating address and printing char
    call printchar_xy

    inc rdx                                     ; Go to loop
    inc r11                                     ; Go to loop
    jmp .loop
.done:
    ret

print_string:
; Function for printing string on cursor_x and cursor_y
; rax - pointer to string
; rdx - color
; rsi - count of bytes 

    mov rax,rdi
    xor r11,r11
.loop:
    cmp rbx,r11                                 ; Know, done or not
    je .done

    movzx rdi, byte [rax + r11]                 ; Calculating address and printing ch
    call printchar

    inc r11                                     ; Go to loop
    jmp .loop

.done:
    ret
section .data
    cursor_x dw 0                       ; X position
    cursor_y dw 0                       ; Y position
