factorial:
    push ebp
    mov ebp,esp
    push esi
    sub esp,4

    mov esi,[ebp+12]
    cmp esi,1
    je .caso_base
    cmp esi,0
    je .caso_base

    mov eax,esi
    dec eax
    push eax
    sub esp,4
    call factorial
    pop eax
    add esp,4

    mov [ebp-8],eax
    mov eax,esi
    imul eax,[ebp-8]
    mov [ebp+8],eax
    jmp .end
.caso_base:
    mov dword [ebp+8],1
.end:
    add esp,4
    pop esi
    pop ebp
    ret
