; This File consists Setup Ring 3
[BITS 64]

extern ring3_test
global Enter_ring_3
Enter_ring_3:
    push 0x23
    mov rax,0xff100000

    push rax
    pushfq
    push 0x1b
    push ring3_test

    iretq

