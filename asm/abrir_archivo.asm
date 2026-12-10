global _start

section .data
    nl db "\n"
    msg db "Faltan ......", 0

section .text
_start:
    push ebp
    mov ebp,esp
    sub esp,4
    mov eax,[ebp+4]
    cmp eax,2
    jge .mostrar_args

.abrir:
    mov ebx,[ebp+12]
    mov eax,5
    mov ecx,0
    mov edx,0
    int 0x80
    test eax,eax
    js .error_apertura
    mov esi,eax
    mov eax,6
    mov ebx,esi
    int 0x80
    push msg_ok
    call print_str
    add esp,4
    jmp .fin
.error_apertura:
    push msg_error
    call print_str
    add esp,4
.fin:
