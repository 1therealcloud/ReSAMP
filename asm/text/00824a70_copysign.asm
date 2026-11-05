.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __copysign
.text segment byte public use32 'CODE'
__copysign:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 014h]
xor eax, dword ptr [ebp + 0Ch]
and eax, 07FFFFFFFh
xor eax, dword ptr [ebp + 014h]
mov dword ptr [ebp - 4], eax
fld qword ptr [ebp - 8]
leave
ret
.text ends
end
