.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RpLightRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern __rpD3D9LightConstructor:near
extern __rpD3D9LightCopy:near
extern __rpD3D9LightDestructor:near
extern unk_c926b0:byte
public __rpD3D9LightPluginAttach
.text segment byte public use32 'CODE'
__rpD3D9LightPluginAttach:
push offset __rpD3D9LightCopy
push offset __rpD3D9LightDestructor
push offset __rpD3D9LightConstructor
push 0505h
push 010h
call near ptr _Z21RpLightRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 014h
xor ecx, ecx
test eax, eax
setge cl
mov dword ptr ds:[unk_c926b0], eax
mov eax, ecx
ret
db 090h,090h,090h
.text ends
end
