[bits 32]
[global _start]
[extern kernel_main]

[section .text]
_start:
    ; setup stack
    mov esp, stack_top
    mov ebp, esp

    ; push args onto stack before we load the gdt and jump using it.
    push DATA_SEG
    push CODE_SEG
    push ebx
    push eax

    cli
    lgdt [gdt_descriptor]
    jmp CODE_SEG:finish_setup

finish_setup:
    mov ax, DATA_SEG
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    call kernel_main
    cli
.hang:
    hlt
    jmp .hang
.end:

; GDT
gdt_start:
    dd 0x0
    dd 0x0
gdt_code: 
    dw 0xffff    ; segment length, bits 0-15
    dw 0x0       ; segment base, bits 0-15
    db 0x0       ; segment base, bits 16-23
    db 10011010b ; flags (8 bits)
    db 11001111b ; flags (4 bits) + segment length, bits 16-19
    db 0x0       ; segment base, bits 24-31

; GDT for data segment. base and length identical to code segment
; some flags changed, again, refer to os-dev.pdf
gdt_data:
    dw 0xffff
    dw 0x0
    db 0x0
    db 10010010b
    db 11001111b
    db 0x0

gdt_end:

; GDT descriptor
gdt_descriptor:
    dw gdt_end - gdt_start - 1 ; size (16 bit), always one less of its true size
    dd gdt_start ; address (32 bit)

; define some constants for later use
CODE_SEG equ gdt_code - gdt_start
DATA_SEG equ gdt_data - gdt_start

[section .bss]
align 16
stack_bottom:
resb 16384
stack_top:
