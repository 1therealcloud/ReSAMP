.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
public _ZN11CPlayerInfo16DeletePlayerSkinEv
public loc_56eaa0
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo16DeletePlayerSkinEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0184h]
test eax, eax
je short loc_56eaa0
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 0184h], 0
loc_56eaa0:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
