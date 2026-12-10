factorial:
    push ebp
    mov ebp,esp
    push esi
    sub esp,4
    mov esi,[ebp+12]
while:
    cmp esi,1
    je .end
