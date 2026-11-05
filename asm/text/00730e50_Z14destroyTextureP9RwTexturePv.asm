.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
public _Z14destroyTextureP9RwTexturePv
.text segment byte public use32 'CODE'
_Z14destroyTextureP9RwTexturePv:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
xor eax, eax
ret
.text ends
end
