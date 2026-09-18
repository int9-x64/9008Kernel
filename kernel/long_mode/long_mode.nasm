[BITS 32]

global Setup_long_mode

Setup_long_mode:
    call disablePaging32
    call ClearTables
    call LinkUpFirstEntries
    call FillTable
    call EnablePae
    ret

disablePaging32:
    mov eax, cr0
    and eax, ~(1 << 21)            ; Seting bit for disable 32 bit paging 
    mov cr0, eax
    ret

ClearTables:
    mov edi, 0x1000
    mov cr3, edi 

    xor eax, eax
    mov ecx, 4096
    rep stosd

    mov edi, cr3

LinkUpFirstEntries:
    PML4T_ADDR equ 0x1000
    PDPT_ADDR equ 0x2000
    PDT_ADDR equ 0x3000
    PT_ADDR equ 0x4000
    
    ; the page table only uses certain parts of the actual address
    PT_ADDR_MASK equ 0xffffffffff000
    PT_PRESENT equ 1               ; marks the entry as in use
    PT_READABLE equ 2              ; marks the entry as r/w
    
    mov DWORD [edi], PDPT_ADDR & PT_ADDR_MASK | PT_PRESENT | PT_READABLE
    mov DWORD [edi + 4], 0

    mov edi, PDPT_ADDR
    mov DWORD [edi], PDT_ADDR & PT_ADDR_MASK | PT_PRESENT | PT_READABLE
    mov DWORD [edi + 4], 0

    mov edi, PDT_ADDR
    mov DWORD [edi], PT_ADDR & PT_ADDR_MASK | PT_PRESENT | PT_READABLE
    mov DWORD [edi + 4], 0
    ret

FillTable:
    mov edi, PT_ADDR
    mov ebx, PT_PRESENT | PT_READABLE
    mov ecx, 512

.setentry:
    mov DWORD [edi], ebx
    mov DWORD [edi + 4], 0
    add ebx, 0x1000
    add edi, 8
    loop .setentry
    ret

EnablePae:
    mov eax,cr4
    or eax, (1 << 5)
    mov cr4,eax
    ret
