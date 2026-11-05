.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTextureStreamGetSize:near
extern __rwPluginRegistryGetSize:near
extern _materialTKList:byte
public _RpMaterialStreamGetSize
public loc_74e02f
.text segment byte public use32 'CODE'
_RpMaterialStreamGetSize:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, 028h
mov eax, dword ptr [edi]
test eax, eax
je short loc_74e02f
push eax
call near ptr _RwTextureStreamGetSize
mov esi, eax
add esp, 4
add esi, 034h
loc_74e02f:
push edi
push offset _materialTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
lea eax, [eax + esi*1 + 0Ch]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
