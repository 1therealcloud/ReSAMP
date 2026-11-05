.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __set_exp
.text segment byte public use32 'CODE'
__set_exp:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 010h]
fld qword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 0Eh]
fstp qword ptr [ebp - 8]
add eax, 03FEh
shl eax, 4
and ecx, 0FFFF800Fh
or eax, ecx
mov word ptr [ebp - 2], ax
fld qword ptr [ebp - 8]
leave
ret
.text ends
end
