.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern unk_c1bfd8:byte
public _ZN11CAutomobile35CustomCarPlate_BeforeRenderingStartEP17CVehicleModelInfo
public loc_6a2f26
.text segment byte public use32 'CODE'
_ZN11CAutomobile35CustomCarPlate_BeforeRenderingStartEP17CVehicleModelInfo:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 024h]
test eax, eax
je short loc_6a2f26
mov edx, dword ptr [eax]
inc dword ptr [edx + 054h]
mov ecx, dword ptr [ecx + 0588h]
push ecx
push eax
mov dword ptr ds:[unk_c1bfd8], edx
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 8
loc_6a2f26:
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
