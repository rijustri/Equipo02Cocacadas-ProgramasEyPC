section .data
    num dd 0
    i dd 0
    signo db 1
    msg db "Ingresan un número\n"
    len equ $-msg

section .bss
    numstr resb 12

section .text
    global _start

strtoint:
    mov eax,4
    mov ebx,1
    mov ecx,msg
    mov edx,len
    int 0x80

    mov eax,3
    mov ebx,0
    mov ecx,numstr
    mov edx,12
    int 0x80

    mov esi,0
    cmp byte [numstr],'-'
    jne sin_signo
    neg byte [signo]
    inc byte [i]

sin_signo:
    mov dword [num],0
    mov ebx,numstr
    mov esi,[i]
    cmp [ebx+esi],'\n'
    je fin
    mov al,[ebx+esi]
    sub al,'0'
    imul ecx,[num],10
    add ecx,eax
    mov [num],ecx
    inc esi
    jmp sin_signo

fin_convertir:
    movzx eax,byte [signo]
    imul ecx,ecx
    mov [num],ecx
    ret

_start:
    call strtoint
    mov ebx,ebx
    int 0x80
