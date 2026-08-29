
; ATA/PIO Drivers for disks

[BITS 64]

global DriveRead
global DriveIdentify

section .text
Wait_bsy:
    push rcx
    mov rcx, 0x10000
.wait:
    in al, 0x1f7
    test al, 0x80
    jz .not_busy
    dec rcx
    jnz .wait
    pop rcx 
    mov rax, -1
    ret
.not_busy:
    test al, 0x01
    jnz .error
    pop rcx
    xor rax, rax
    ret
.error:
    mov rax, -1
    pop rcx
    ret
   
Wait_drq:
    push rcx
    mov rcx, 0x10000
.wait:
    in al, 0x1f7
    test al, 0x80
    jnz .check_timeout
    test al, 0x08
    jnz .ready
    test al, 0x01 
    jnz .error 
    jmp .wait

.check_timeout:
    dec rcx
    jnz .wait

    pop rcx
    mov rax, -1
    ret
.ready:
    pop rcx 
    xor rax, rax
    ret
.error:
    pop rcx
    mov rax, -1
    ret

DriveIdentify:
    mov al, 0xa0
    out 0x1f6, al

    xor al, al

    out 0x1f2, al 
    out 0x1f3, al 
    out 0x1f4, al 
    out 0x1f5, al
    mov al, 0xec
    out 0x1f7, al
    in al, 0x1f7
    call Wait_bsy
    call Wait_drq
    cmp rax, -1
    jz .error
    lea rdi, [disk_info]
    mov rcx, 256
.read: 
    in ax, 0x1f0
    stosw
    loop .read
    xor rax, rax
    ret

.error:
    mov rax, -1
    ret

DriveRead:
    push r9
    push rcx
    push rdi

    mov r9, rax
    shr rax, 24
    and al, 0x0f 

    or al, 0xe0 

    out 0x1f6, al
    mov rax, r9
    out 0x1f3, al
    shr rax, 8

    out 0x1f4, al
    shr rax, 8

    out 0x1f5, al

    mov al, 1
    out 0x1f2, al

    mov al, 0x20
    out 0x1f7, al

    call Wait_bsy

    call Wait_drq
    cmp rax, -1 
    je .error
    mov rcx, 256
.read:
    in ax, 0x1f0 
    stosw
    loop .read
    xor rax, rax

    pop rdi
    pop rcx
    pop r9

    ret

.error:

    pop rdi
    pop rcx
    pop r9

    mov rax, -1 
    ret

section .data
    disk_info times 512 db 0
    buffer times 512 db 0
