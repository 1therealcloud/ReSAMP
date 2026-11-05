.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C8200
.text segment byte public use32 'CODE'
_sub_4C8200:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 05Ch]
shl eax, 5
push esi
mov esi, dword ptr [ecx + eax*1 + 0D0h]
xor edx, edx
test esi, esi
setge dl
mov al, dl
pop esi
ret 4
db 090h
.text ends
end
