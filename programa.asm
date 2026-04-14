; programa.asm

CR EQU 0Dh
LF EQU 0Ah
TERMINADOR EQU 24h
ITERACIONES EQU 5

section .data
bienvenida db "=== Laboratorio NASM — Unidad 4 ===", CR, LF, TERMINADOR
separador db "----------------------------------------", CR, LF, TERMINADOR
etiqueta db "Variable: ", TERMINADOR
fin db "Programa finalizado.", CR, LF, TERMINADOR

var_byte db 5
tabla db 1,2,3,4,5

section .bss
buffer resb 80

section .text
global main

main:
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    mov dx, bienvenida
    int 21h

    mov dx, separador
    int 21h

    mov dx, etiqueta
    int 21h

    mov al, [var_byte]
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h

    mov ah, 02h
    mov dl, CR
    int 21h
    mov dl, LF
    int 21h

    lea si, tabla
    mov cx, ITERACIONES

loop1:
    mov al, [si]
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h

    mov dl, 20h
    int 21h

    inc si
    loop loop1

    mov dl, CR
    int 21h
    mov dl, LF
    int 21h

    mov ah, 09h
    mov dx, fin
    int 21h

    mov ax, 4C00h
    int 21h
