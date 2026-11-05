.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
public _destroyTexture
.text segment byte public use32 'CODE'
_destroyTexture:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
