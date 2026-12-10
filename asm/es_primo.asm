es_primo:
    push ebp
    mov ebp,esp
    push esi
    add esp,4
    cmp [ebp+12], dword 1
    jg .l1
    mov [ebp+8], dword 0
    jmp .end
.l1:
    mov esi,2
    mov eax,[ebp+12]
    mov edx,0
    mov ecx,2
    div ecx
    mov [ebp-8],eax
.begin_while:
    mov eax,[ebp-8]
    cmp esi,eax
    jg .es_true
    mov eax,[ebp+12]
    mov edx,0
    div esi
    cmp edx,0
    je .es_false
    inc esi
    jmp .begin_while
.es_false:
    mov [ebp+8], dword 0
    jmp .end
.es_true:
    mov [ebp+8], dword 1
.end:
    pop esi
    mov esp,ebp
    pop ebp
    ret
