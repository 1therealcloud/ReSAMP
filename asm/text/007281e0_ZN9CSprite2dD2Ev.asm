.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
public _ZN9CSprite2dD2Ev
public loc_7281f8
.text segment byte public use32 'CODE'
_ZN9CSprite2dD2Ev:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_7281f8
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], 0
loc_7281f8:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
