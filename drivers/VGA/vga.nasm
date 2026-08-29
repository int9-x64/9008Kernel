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

section .text

clearscreen:
; Function For clear screen
    mov rcx, -1                          ; Loop for clear screen
.loop:
    inc rcx
    mov byte [0xB8000 + rcx], 0         ; NULL Byte
    cmp rcx, (80*25) * 2
    jne .loop
    ret 

printchar_xy:
; Function for print char on X and Y position
; rax - symbol
; rbx - x
; rcx - y
; rdx - color
    push rcx

    imul rcx, rcx, 80                  ; Calculating position
    add rcx, rbx
    mov [0xB8000 + rcx*2], al          ; Symbol
    mov [0xB8000 + rcx*2 + 1], dl      ; Attribute

    pop rcx

    ret

printchar:
; Function for print char on cursor_x and cursor_y
; rax - symbol
; rdx - color
    push rcx 
    push rbx

    movzx rcx, word [cursor_y]         ; Moving position to registers
    movzx rbx, word [cursor_x]         

    imul rcx, rcx, 80                  ; Calculating Position
    add rcx, rbx

    cmp al, '\n' 
    je .out
    mov [0xB8000 + rcx*2], al          ; Symbol
    mov [0xB8000 + rcx*2 + 1], dl      ; Attribute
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
    mov rdi,rax
    xor rbp,rbp                                 ; Need for counter
.loop:

    cmp rsi,rbp                                 ; Know, done or not done
    je .done

    movzx rax, byte [rdi + rbp]                 ; Calculating address and printing char
    call printchar_xy

    inc rbx                                     ; Go to loop
    inc rbp                                     ; Go to loop
    jmp .loop
.done:
    ret

print_string:
; Function for printing string on cursor_x and cursor_y
; rax - pointer to string
; rdx - color
; rsi - count of bytes 
    push rdi                                    
    push rsi                
    mov rdi,rax                                 ; For Calculate address
    xor rbp,rbp
.loop:
    cmp rsi,rbp                                 ; Know, done or not
    je .done

    movzx rax, byte [rdi + rbp]                 ; Calculating address and printing ch
    call printchar

    inc rbp                                     ; Go to loop
    jmp .loop

.done:
    pop rsi
    pop rdi
    ret
section .data
    cursor_x dw 0                       ; X position
    cursor_y dw 0                       ; Y position
