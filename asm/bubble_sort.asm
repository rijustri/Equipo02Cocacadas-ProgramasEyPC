bubble_sort:
    push edi
    push esi
    push ebx
    mov esi,0
    mov edx,[ebp+12]
    dec edx
    mov ebx,[ebp+8]
    cmp esi,edx
    jge end_w1
    mov edi,0
    mov ecx,edx
    sub edx,esi
    cmp edi,ecx
    jge end_w2
    mov eax,4
    mul edi
    mov ecx,[ebx+eax]
    cmp edx,[ebx+eax+4]
    jg end_cmp
    push ecx
    mov ecx,[edx+eax+4]
    mov [ebx+eax],ecx
    mov [ebx+eax+4],edx
    pop ecx
end_cmp:
    inc edi
    jmp w2
end_w2:
    inc esi
    jmp w1
end_w1:
    pop ebx
    pop esi
    pop edi
    mov esp,ebp
    pop ebp
    ret
