[org 0x7C00]
[bits 16]

_start:
    xor ax, ax

    cli

    ; Initialize segment registers
    mov ds, ax
    mov es, ax
    mov cs, ax

    ; Set up initial boot stack
    mov ss, ax
    mov sp, 0x7C00

    ; Initialize ES. We'll use it for accessing VGA memory
    mov ax, 0xB800
    mov es, ax

    ; Brint a basic message
    mov si, boot_msg
    call puts

    ; Halt
    jmp halt_loop
;; _start


; Prints a character to VGA output.
; Inputs:
;   - ah = character to print
;   - al = color of the character
; Return: none
putc:
    push bx

    mov bx, [vga_offset]

    mov [es:bx], ah
    mov [es:bx + 1], al

    add bx, 2
    mov [vga_offset], bx

    pop bx
    ret
;; putc


; Prints a string to VGA output.
; Inputs:
;   - si = pointer to string (null-terminated)
;   - al = color of the string
; Return: none
puts:
    push ax
    push bx
    push si

    mov bl, al

    .loop:
        lodsb
        test al, al
        jz .done

        mov ah, al
        mov al, bl
        call putc

        jmp .loop

    .done:
        pop si
        pop bx
        pop ax
        ret
;; puts


halt_loop:
    hlt
    jmp halt_loop
;; halt_loop


vga_offset: dw 0x0000

boot_msg: db "Hello!", 13, 10, 0

times 510 - ($ - $$) db 0x00
dw 0xAA55