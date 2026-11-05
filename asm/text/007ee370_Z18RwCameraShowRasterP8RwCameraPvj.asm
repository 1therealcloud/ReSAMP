.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z18RwRasterShowRasterP8RwRasterPvj:near
public _Z18RwCameraShowRasterP8RwCameraPvj
.text segment byte public use32 'CODE'
_Z18RwCameraShowRasterP8RwCameraPvj:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
push ecx
mov edx, dword ptr [esi + 060h]
push edx
call near ptr _Z18RwRasterShowRasterP8RwRasterPvj
add esp, 0Ch
neg eax
sbb eax, eax
and eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
