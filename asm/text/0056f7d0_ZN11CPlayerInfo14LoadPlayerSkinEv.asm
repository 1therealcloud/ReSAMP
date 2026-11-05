.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN11CPlayerSkin14GetSkinTextureEPKc:near
public _ZN11CPlayerInfo14LoadPlayerSkinEv
public loc_56f7f0
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo14LoadPlayerSkinEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0184h]
test eax, eax
je short loc_56f7f0
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 0184h], 0
loc_56f7f0:
lea eax, [esi + 0164h]
push eax
call near ptr _ZN11CPlayerSkin14GetSkinTextureEPKc
add esp, 4
mov dword ptr [esi + 0184h], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
