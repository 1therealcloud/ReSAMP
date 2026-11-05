.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPedType11FindPedTypeEPc:near
public _isValidPedTypeName
public loc_608a8c
.text segment byte public use32 'CODE'
_isValidPedTypeName:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN8CPedType11FindPedTypeEPc
mov ecx, eax
add esp, 4
cmp ecx, 020h
jge short loc_608a8c
mov eax, 1
shl eax, cl
ret
loc_608a8c:
xor eax, eax
ret
db 090h
.text ends
end
