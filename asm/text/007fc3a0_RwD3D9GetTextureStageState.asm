.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c980f8:byte
public _RwD3D9GetTextureStageState
.text segment byte public use32 'CODE'
_RwD3D9GetTextureStageState:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov ecx, eax
shl ecx, 5
add edx, ecx
mov ecx, dword ptr [esp + 0Ch]
add eax, edx
mov eax, dword ptr [eax*8 + unk_c980f8]
mov dword ptr [ecx], eax
ret
db 090h
.text ends
end
