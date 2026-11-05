.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern unk_c1bfd8:byte
public _ZN11CAutomobile33CustomCarPlate_AfterRenderingStopEP17CVehicleModelInfo
public loc_6a2f61
.text segment byte public use32 'CODE'
_ZN11CAutomobile33CustomCarPlate_AfterRenderingStopEP17CVehicleModelInfo:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 024h]
test eax, eax
je short loc_6a2f61
mov ecx, dword ptr ds:[unk_c1bfd8]
push ecx
push eax
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
mov edx, dword ptr ds:[unk_c1bfd8]
push edx
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 0Ch
mov dword ptr ds:[unk_c1bfd8], 0
loc_6a2f61:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
