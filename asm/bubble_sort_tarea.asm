push eax
add eax,4
mov edx,[ebx+eax]
pop eax
cmp ecx,edx
jle end_cmp
pop eax
push eax
mov [ebx+eax],edx
add eax,4
mov [ebx+eax],ecx
pop eax

end_cmp:
inc edi
jmp begin_w2
end_w2:
inc esi
jmp begin_w2
end_w1:
ret
