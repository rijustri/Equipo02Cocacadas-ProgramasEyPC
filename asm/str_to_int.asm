str_to_int:
    push ebp
    mov ebp,esp

    mov ebx,[ebp+8]
    mov ecx,[ebp+12]

    mov dword [ebx],0
    mov byte [signo],1

    cmp byte [ecx],'-'
    jne sin_signo

    neg byte [signo]
    inc ecx

sin_signo:
    movzx eax,byte [ecx]

    cmp al,10
    je fin_convertir
    cmp al,0
    je fin_convertir

    sub al,'0'

    mov edx,[ebx]
    imul edx,10
    add edx,eax
    mov [ebx],edx

    inc ecx
    jmp sin_signo

fin_convertir:
    cmp byte [signo],-1
    jne salir

    mov eax,[ebx]
    neg eax
    mov [ebx],eax

salir:
    mov esp,ebp
    pop ebp
    ret
