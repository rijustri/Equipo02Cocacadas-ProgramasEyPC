section .data
    arr dd ?,?,?,?,?

section .text
    push dword 5
    push arr
    call f
    mov eax,1
    xor ebx,ebx
    int 0x80

_f:
    push ebp
    mov ebp,esp
    sub esp,[ebp+12]
    add esp,[ebp+12]
    mov esp,ebp
    pop ebp
    ret
