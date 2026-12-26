; MOUSEFIX.COM - gives CHAOS working mouse motion under js-dos's DOSBox.
; That build always answers INT 33h function 0Bh (read motion counters) with
; zero, but tracks the pointer position correctly. This small TSR answers 0Bh
; with the change in position, and moves the pointer back to the middle when it
; nears an edge so that motion never runs out.
; Build: nasm -f bin -o MOUSEFIX.COM mousefix.asm
cpu 286
org 100h
CX0 equ 320
CY0 equ 100
        jmp install
old     dd 0
lastx   dw CX0
lasty   dw CY0
mode    db 0ffh

handler:
        cmp ax,0bh
        je motion
        jmp far [cs:old]

motion:
        push ax
        push bx
        push si
        push di
        push ds
        push word 40h
        pop ds
        mov al,[49h]            ; BIOS video mode
        push cs
        pop ds
        mov ah,[mode]
        mov [mode],al
        push ax
        mov ax,3                ; read position
        pushf
        call far [old]
        pop ax
        mov si,cx
        mov di,dx
        sub si,[lastx]
        sub di,[lasty]
        mov [lastx],cx
        mov [lasty],dx
        cmp al,ah
        je same
        xor si,si               ; mode change moved the pointer: ignore it
        xor di,di
        jmp center
same:   cmp cx,130
        jb center
        cmp cx,510
        ja center
        cmp dx,50
        jb center
        cmp dx,150
        jbe done
center: mov cx,CX0
        mov dx,CY0
        mov [lastx],cx
        mov [lasty],dx
        mov ax,4                ; set position
        pushf
        call far [old]
done:   mov cx,si
        mov dx,di
        pop ds
        pop di
        pop si
        pop bx
        pop ax
        iret

install:
        mov ax,3533h
        int 21h
        mov [old],bx
        mov [old+2],es
        mov dx,handler
        mov ax,2533h
        int 21h
        mov dx,install
        int 27h                 ; stay resident
