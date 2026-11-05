.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN17CVehicleModelInfo17ms_pLightsTextureE:byte
extern _ZN17CVehicleModelInfo19ms_pLightsOnTextureE:byte
public _ZN17CVehicleModelInfo20ShutdownLightTextureEv
public loc_4c748c
public loc_4c74a8
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo20ShutdownLightTextureEv:
mov eax, dword ptr ds:[_ZN17CVehicleModelInfo17ms_pLightsTextureE]
test eax, eax
je short loc_4c748c
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr ds:[_ZN17CVehicleModelInfo17ms_pLightsTextureE], 0
loc_4c748c:
mov eax, dword ptr ds:[_ZN17CVehicleModelInfo19ms_pLightsOnTextureE]
test eax, eax
je short loc_4c74a8
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr ds:[_ZN17CVehicleModelInfo19ms_pLightsOnTextureE], 0
loc_4c74a8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
