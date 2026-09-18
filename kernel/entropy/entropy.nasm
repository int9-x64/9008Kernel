
; This is Generator for entropy
; if rcx = 0, rdseed. If 1, rdrand. If 2 - fallback (cpuid_ent)

[BITS 64]

global init_entropy

section .text
init_entropy:
    call rdseed_ent
    jnc .rdrand
    ret
.rdrand:
    call rdrand_ent
    jnc .cpuid
    ret
.cpuid:
    call cpuid_ent
    ret

rdrand_ent:
.check:
    push rcx       ; Saving rcx
    mov rax,1      ; Function Number
    mov rcx,0      ; Subfunction
    cpuid

    shr rcx,30     ; 18 bit is info about rdseed
    and rcx,1      ; Checking flag

    cmp rcx,1      ; If 1 rdseed is support, else not
    jz .ok

    clc
    jmp .fail

.ok:
    mov rcx, 100   ; 100 retries to get entropy
.retry:
    rdrand rax     ; Generate Number
    jc .done       ; If done, jump .done
    loop .retry    ; If not, retry
.fail:
    mov rax, 0     ; If fail, exit
.done:
    pop rcx        ; Exit
    ret


rdseed_ent:
.check:
    push rbx       ; Saving rbx
    mov rax,7      ; Function Number
    mov rcx,0      ; Subfunction
    cpuid

    shr rbx,18     ; 18 bit is info about rdseed
    and rbx,1      ; Checking flag

    cmp rbx,1      ; If 1 rdseed is support, else not
    jz .ok

    clc
    jmp .fail

.ok:
    mov rcx, 100   ; 100 retries to get entropy
.retry:
    rdseed rax     ; Generate Number
    jc .done       ; If done, jump .done
    loop .retry    ; If not, retry
.fail:
    mov rax, 0     ; If fail, exit
.done:
    pop rbx        ; Exit
    ret

cpuid_ent:
    push rbx
    push rcx

    mov rax, 7
    mov rcx, 0

    cpuid

    shr rbx, 16

    imul rbx, rbx, 0x12345678
    and rbx, 0x0123456789abcdef
    
    mov rax, rbx

    pop rcx
    pop rbx
    ret
