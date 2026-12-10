int_factorial:
    push ebp
    mov ebp,esp
    push esi

    cmp dword [ebp+12],1
    jg .l1
    mov dword [ebp+8],1
    jmp .end
.l1:
    mov eax,1
