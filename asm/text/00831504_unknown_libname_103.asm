.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_103
public unknown_libname_104
public unknown_libname_105
.text segment byte public use32 'CODE'
unknown_libname_103:
push ebp
mov ebp, esp
add esp, -0Ch
push ebx
mov ax, word ptr [ebp + 0Eh]
mov bx, ax
and ax, 07FF0h
cmp ax, 07FF0h
jne short unknown_libname_104
or bx, 07FFFh
mov word ptr [ebp - 2], bx
mov eax, dword ptr [ebp + 0Ch]
mov ebx, dword ptr [ebp + 8]
shld eax, ebx, 0Bh
mov dword ptr [ebp - 6], eax
mov dword ptr [ebp - 0Ah], ebx
fld tbyte ptr [ebp - 0Ah]
jmp short unknown_libname_105
unknown_libname_104:
fld qword ptr [ebp + 8]
unknown_libname_105:
pop ebx
leave
ret
.text ends
end
