;
; This File consists a Page allacator
;

[BITS 64]

extern set_bit
extern clear_bit
extern init_bitmap
extern search_free
extern check_bit
extern next_free_page

global kalloc
global kfree
global init_kalloc

section .text
init_kalloc:
    call init_bitmap
    ret

kalloc:
; rdx - count of pages
    push rbx 
    push rcx
    mov qword rbx, [next_free_page]
    call search_free
    cmp rax, 0 
    jnz .error
    mov rcx, 0
.loop:
    cmp rcx, rdx
    jz .done
    mov rdi, [next_free_page]
    call set_bit
    inc qword [next_free_page]
    inc rcx
    jmp .loop
.error:
    mov rax, -1 
    ret
.done:
    mov rax, rbx
    shl rax, 12
    add rax, [alloc_start]
    pop rcx
    pop rbx 
    ret

kfree:
; rcx - count of pages
    push rdi
    push rdx 
    mov r9, 0
.loop:
    cmp r9,rdx
    jz .done
    call clear_bit
    inc rdi
    inc r9
    jmp .loop
.done:
    mov rax,0 
    pop rcx
    pop rdi
    ret

section .bss
alloc_table:
    resq 1024

section .data
    alloc_start dq 0x200000

