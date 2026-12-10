buscar_primos:
    push ebp
    mov ebp,esp
    push esi
    push edi
    push ebx

    mov edi,[ebp+8]
    mov esi,0
.inicio:
    cmp esi,[ebp+12]
    jge .fin
    mov eax,esi
    mov ebx,4
    mul ebx
    mov ebx,[edi+eax]
    push ebx
    call es_primo
    add esp,4
    cmp eax,1
    jne .siguiente
    mov eax,esi
    mov edx,4
    mul edx
    mov ebx,[edi+eax]
    push ebx
    call print_int
    add esp,4
    push nl
    call print_str
    add esp,4
.siguiente:
    inc esi
    jmp .inicio
.fin:
    pop ebx
    pop edi
    pop esi
    mov esp,ebp
    pop ebp
    ret
