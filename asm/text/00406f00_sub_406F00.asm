.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c0ed38:byte
public _sub_406F00
.text segment byte public use32 'CODE'
_sub_406F00:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
imul eax, eax, 017h
add eax, ecx
xor ecx, ecx
cmp word ptr [eax*2 + unk_c0ed38], 07D0h
sete cl
mov al, cl
ret
db 090h
.text ends
end
