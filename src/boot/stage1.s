[org 0x7C00]
[bits 16]

_start:
    xor ax, ax

    cli

    mov ds, ax
    mov es, ax
    mov cs, ax

    mov ss, ax
    mov sp, 0x7C00

    jmp halt_loop

halt_loop:
    hlt
    jmp halt_loop