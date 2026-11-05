.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
public _ZN8CVehicle29CustomCarPlate_TextureDestroyEv
public loc_6d1170
.text segment byte public use32 'CODE'
_ZN8CVehicle29CustomCarPlate_TextureDestroyEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0588h]
test eax, eax
je short loc_6d1170
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 0588h], 0
loc_6d1170:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
