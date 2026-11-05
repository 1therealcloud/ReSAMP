.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN11CPlayerSkin14GetSkinTextureEPKc:near
extern strncpy:near
public _ZN11CPlayerInfo13SetPlayerSkinEPKc
public loc_571827
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo13SetPlayerSkinEPKc:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov esi, ecx
push 020h
push eax
lea edi, [esi + 0164h]
push edi
call near ptr strncpy
mov eax, dword ptr [esi + 0184h]
add esp, 0Ch
test eax, eax
je short loc_571827
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 0184h], 0
loc_571827:
push edi
call near ptr _ZN11CPlayerSkin14GetSkinTextureEPKc
add esp, 4
pop edi
mov dword ptr [esi + 0184h], eax
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
