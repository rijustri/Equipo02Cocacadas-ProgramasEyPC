print_int:
    push ebp
    mov ebp,esp
    sub esp,16
    push esi
    push ebx
    mov esi,esp
    push esi
    call int_to_str
    add esp,4
    mov ebx,esi
.len_cadena:
    cmp byte [ebx],0
    je .print
    inc ebx
    jmp .len_cadena
.print:
    sub ebx,esi
    mov edx,ebx
    mov ecx,esi
    mov ebx,1
    mov eax,4
    int 0x80
    pop ebx
    pop esi
    mov esp,ebp
    pop ebp
    ret
