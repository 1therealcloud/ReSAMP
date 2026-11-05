.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwD3D9ChangeVideoMode:near
extern _ZN12CPostEffects21SetupBackBufferVertexEv:near
extern unk_c17044:byte
extern unk_c17048:byte
public CSettings__SetCurrentVideoMode
.text segment byte public use32 'CODE'
CSettings__SetCurrentVideoMode:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _RwD3D9ChangeVideoMode
add esp, 4
call near ptr _ZN12CPostEffects21SetupBackBufferVertexEv
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 060h]
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr ds:[unk_c17044], edx
mov eax, dword ptr [eax + 060h]
mov ecx, dword ptr [eax + 010h]
mov dword ptr ds:[unk_c17048], ecx
ret
.text ends
end
