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

.ciclo_escritura:
    mov eax,[ebp-8]
    cmp eax,8
    jge .fin_ciclo_escritura
    mov eax,4
    mov ebx,[ebp-4]
    mov ecx,nombre
    add ecx,[ebp-8]
    mov edx,1
    int 0x80
    test eax,eax
    js .error_escritura
    inc dword [ebp-8]
    jmp .ciclo_escritura

.fin_ciclo_escritura:
    mov eax,6
    mov ebx,[ebp-4]
    int 0x80
    jmp .salir
