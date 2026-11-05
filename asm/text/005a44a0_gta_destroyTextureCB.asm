.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTexDictionaryRemoveTexture:near
extern _Z16RwTextureDestroyP9RwTexture:near
public gta_destroyTextureCB
.text segment byte public use32 'CODE'
gta_destroyTextureCB:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _RwTexDictionaryRemoveTexture
push esi
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
