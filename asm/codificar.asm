mov eax, 15
mov ebx, 100
mov ecx, 1234h
mov edx, eax
mov eax, [ebx]
mov [ecx], edx
mov byte [eax], 5
mov word [ebx], 1234h
mov dword [ecx], 12345678h
add eax, 10
sub ebx, 5
cmp eax, ebx
xor eax, eax
and ebx, 0FFh
or ecx, 100h
shl eax, 2
shr ebx, 1
push eax
pop edx
