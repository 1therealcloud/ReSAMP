.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
public _Z12SetTextureCBP10RpMaterialPv
.text segment byte public use32 'CODE'
_Z12SetTextureCBP10RpMaterialPv:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
push esi
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
