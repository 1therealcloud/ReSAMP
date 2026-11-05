.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _gtaD3D9IndexBufferCreate:near
public _RwD3D9IndexBufferCreate
.text segment byte public use32 'CODE'
_RwD3D9IndexBufferCreate:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push 065h
push ecx
call near ptr _gtaD3D9IndexBufferCreate
xor edx, edx
add esp, 0Ch
test eax, eax
setge dl
mov eax, edx
ret
db 090h,090h
.text ends
end
