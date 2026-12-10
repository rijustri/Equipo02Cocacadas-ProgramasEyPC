section .data
    msg_error_1 db "Error:faltar argumentos", 10, 0
    msg_error_2 db "No se pudo abrir el archivo", 10, 0
    msg_error_3 db "Error al leer el archivo"

section .text
global _start

_start:
    push ebp
    mov ebp,esp
    sub esp,6
    cmp dword [ebp+4],2
    jl .error_1

    mov eax,5
    mov ebx,[ebp+12]
    mov ecx,0
    int 0x80
    mov [ebp-4],eax
    test eax,eax
    js .error_apertura

    mov dword [ebp-8],0
    mov dword [ebp-12],0
    mov dword [ebp-16],0
.ciclo_lectura:
    mov eax,3
    mov ebx,[ebp-4]
    lea ecx,[ebp-20]
    mov edx,1
    int 0x80
    cmp eax,0
    jle .fin

    mov al,[ebp-20]
    cmp al,10
    je .es_salto
    cmp al,' '
    je .espacio
    cmp al,9
    je .espacio
    inc dword [ebp-16]
    jmp .ciclo_lectura

.es_salto:
    inc dword [ebp-8]
    inc dword [ebp-16]
    inc dword [ebp-12]
    jmp .ciclo_lectura

.espacio:
    inc dword [ebp-12]
    inc dword [ebp-16]
    jmp .ciclo_lectura

.fin_ciclo:
    mov eax,6
    mov ebx,[ebp-4]
    int 0x80

    mov esp,ebp
    pop ebp
    mov eax,1
    mov ebx,0
    int 0x80
