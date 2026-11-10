;
; In This file function for kalloc (Kernel page allocator)

[BITS 64]

global init_bitmap
global set_bit
global clear_bit
global check_bit
global search_free
global next_free_page

init_bitmap:
    mov rdi, page_bitmap ; Page Bit map
    mov rcx, 1024        ; 1024 Pages
    xor rax, rax         
    rep stosq            ; Filling pages 0

    mov rcx, 256
.mark_use:
    mov rax, rcx          
    dec rax              ; Set used to firs 256 pages
    mov rdi, rax 
    call set_bit
    loop .mark_use
     
    mov qword [next_free_page], 256

    mov rax, pml4
    mov cr3, rax

    ret

set_bit:
    cmp rdi, [total_pages]
    jae .done

    mov rax, rdi
    mov rbx, rax
    shr rax, 3
    or byte [page_bitmap + rax], 0b111

.done:
    ret

user_set_bit:
    cmp rdi, [total_pages]
    jae .done

    mov rax, rdi
    mov rbx, rax
    shr rax, 3
    or byte [page_bitmap + rax], 0b111

.done:
    ret
clear_bit:
    cmp rdi, [total_pages]
    jae .done

    mov rax, rdi
    shr rax, 3

    mov byte [page_bitmap + rax], 0 

.done:
    ret

check_bit:
    cmp rdi, [total_pages]
    jae .done

    mov rax, rdi 
    mov rbx, rax 
    shr rax, 3
    and rbx, 7
    mov dl,1 
    shl dl, 7 
    test byte [page_bitmap + rax], dl 
    je .not_free

    mov rax,1
    jmp .done
.not_free:
    mov rax,0
    

.done:
    ret

search_free:
    mov qword r9, [next_free_page]
.loop:
    cmp r9, [total_pages]
    jae .no_free

    mov rdi, r9
    call check_bit

    cmp rax,0
    jz .found

    inc r9

    jmp .loop

.found:
    mov qword [next_free_page], r9
    mov rax, 0
    ret

.no_free:
    mov rax, -1 
    ret

section .bss
align 4096
page_bitmap:
    resb 8192

section .data
total_pages:
    dq 65536
next_free_page:
    dq 0

pml4:
    db 0b00000111 
    db 0b11111111 
    db 0b11111111
    db 0b11111111 
