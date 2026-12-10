str_rev:
    push ebp
    mov ebp,esp
    push esi
    sub esp,20
    push dword [ebp+8]
    call str_len
    add esp,4
    mov [ebp-8],eax
    mov dword [ebp-12],0
    dec eax
    mov [ebp-16],eax
.start:
    mov eax,[ebp-12]
    mov ebx,[ebp-16]
    cmp eax,ebx
    jge .end
    mov edx,[ebp+8]
    mov eax,[ebp-12]
    mov dl,byte [edx+eax]
    mov [ebp-20],cl
    mov ebx,[ebp-16]
    mov al,byte [edx+ebx]
    mov eax,[ebp-12]
    mov [edx+eax],al
    mov dl,[ebp-20]
    mov [edx+ebx],dl
    inc dword [ebp-12]
    dec dword [ebp-16]
    jmp .start
.end:
    add esp,20
    pop esi
    mov esp,ebp
    pop ebp
    ret
