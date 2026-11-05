.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _texParticleskid:byte
public _ZN10CSkidmarks8ShutdownEv
.text segment byte public use32 'CODE'
_ZN10CSkidmarks8ShutdownEv:
mov eax, dword ptr ds:[_texParticleskid]
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr ds:[_texParticleskid], 0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
