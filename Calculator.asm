org 100h

.model small
.stack 100h

.data
askA      db 13,10,'Input first value: $'
askB      db 13,10,'Input second value: $'
menuTxt   db 13,10,'Select operation:',13,10
          db '1) Add',13,10
          db '2) Sub',13,10
          db '3) Mul',13,10
          db '4) Div',13,10
          db 'Option: $'
showAns   db 13,10,'Output: $'
badOpt    db 13,10,'Invalid option.$'

valA      dw ?
valB      dw ?
ans       dw ?

.code
start:
    mov ax, @data
    mov ds, ax

    mov dx, OFFSET askA
    mov ah, 9
    int 21h

    call ReadNum
    mov valA, si

    mov dx, OFFSET askB
    mov ah, 9
    int 21h

    call ReadNum
    mov valB, si

    mov dx, OFFSET menuTxt
    mov ah, 9
    int 21h

    mov ah, 01h
    int 21h

    cmp al, '1'
    je DoAdd
    cmp al, '2'
    je DoSub
    cmp al, '3'
    je DoMul
    cmp al, '4'
    je DoDiv

    mov dx, OFFSET badOpt
    mov ah, 9
    int 21h
    jmp Quit

DoAdd:
    mov ax, valA
    add ax, valB
    mov ans, ax
    jmp Show

DoSub:
    mov ax, valA
    sub ax, valB
    mov ans, ax
    jmp Show

DoMul:
    mov ax, valA
    imul valB
    mov ans, ax
    jmp Show

DoDiv:
    mov ax, valA
    cwd
    idiv valB
    mov ans, ax
    jmp Show

Show:
    mov dx, OFFSET showAns
    mov ah, 9
    int 21h

    mov ax, ans
    call PrintNum
    jmp Quit

ReadNum PROC
    mov si, 0
NextDigit:
    mov ah, 01h
    int 21h
    cmp al, 13
    je EndRead

    sub al, '0'
    mov bl, al

    mov ax, si
    mov cx, 10
    mul cx
    add ax, bx
    mov si, ax
    jmp NextDigit

EndRead:
    ret
ReadNum ENDP

PrintNum PROC
    push ax
    cmp ax, 0
    jge SkipNeg
    mov dl, '-'
    mov ah, 2
    int 21h
    neg ax
SkipNeg:
    mov di, 0

ConvLoop:
    mov dx, 0
    mov bx, 10
    div bx
    push dx
    inc di
    cmp ax, 0
    jne ConvLoop

OutLoop:
    pop dx
    add dl, '0'
    mov ah, 2
    int 21h
    dec di
    jnz OutLoop

    pop ax
    ret
PrintNum ENDP

Quit:
    mov ah, 4Ch
    int 21h

end start
ret
