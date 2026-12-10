scan_int:
    push ebp
    mov ebp,esp
    sub esp,16
    push ebx
    push ecx
    push edx
    push esi
    push edi
    mov edi,eax
    mov esi,esp
    mov eax,3
    mov ebx,0
    mov ecx,esi
    mov edx,16
    int 0x80
    xor eax,eax
    xor ecx,ecx
    cmp byte [esi],'-'
    jne .ascii_to_int
    inc ecx
    inc esi
.ascii_to_int:
    mov bl,byte [esi]
    cmp bl,'0'
    jb .fin_ascii_to_int
    cmp bl,'9'
    ja .fin_ascii_to_int
    imul eax,eax,10
    sub bl,'0'
    movzx ebx,bl
    add eax,ebx
    inc esi
    jmp .ascii_to_int
.fin_ascii_to_int:
    cmp ecx,1
    jne .store_res
    neg eax
.store_res:
    mov [edi],eax
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    mov esp,ebp
    pop ebp
    ret
