.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern gpCrossHairTex:byte
extern gpCrossHairTexFlight:byte
extern unk_c8a814:byte
public _ZN14CWeaponEffects8ShutdownEv
.text segment byte public use32 'CODE'
_ZN14CWeaponEffects8ShutdownEv:
mov eax, dword ptr ds:[unk_c8a814]
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
mov ecx, dword ptr ds:[gpCrossHairTexFlight]
push ecx
mov dword ptr ds:[unk_c8a814], 0
call near ptr _Z16RwTextureDestroyP9RwTexture
mov edx, dword ptr ds:[gpCrossHairTex]
push edx
mov dword ptr ds:[gpCrossHairTexFlight], 0
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 0Ch
mov dword ptr ds:[gpCrossHairTex], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
