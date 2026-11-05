.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern g_texture_gras07Si_:byte
public setGrassMaterial
.text segment byte public use32 'CODE'
setGrassMaterial:
mov edx, dword ptr ds:[g_texture_gras07Si_]
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
push esi
mov esi, dword ptr [esp + 8]
push edx
push esi
mov dword ptr [esi + 4], ecx
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
