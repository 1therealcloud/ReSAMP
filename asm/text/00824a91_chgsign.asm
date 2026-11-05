.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __chgsign
.text segment byte public use32 'CODE'
__chgsign:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 0Ch]
mov ecx, eax
not ecx
xor ecx, eax
and ecx, 07FFFFFFFh
not eax
xor ecx, eax
mov dword ptr [ebp - 4], ecx
fld qword ptr [ebp - 8]
leave
ret
.text ends
end
