.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern _Z25RpMatFXMaterialGetEffectsPK10RpMaterial:near
extern _Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags:near
extern _Z29RpMatFXMaterialSetEnvMapFrameP10RpMaterialP7RwFrame:near
extern _Z35RpMatFXMaterialSetEnvMapCoefficientP10RpMaterialf:near
extern _carFrame:byte
extern gpWhiteTexture:byte
extern unk_8a7780:byte
public _ZN17CVehicleModelInfo19SetEnvironmentMapCBEP10RpMaterialPv
public loc_4c885e
public loc_4c8891
public loc_4c88a1
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo19SetEnvironmentMapCBEP10RpMaterialPv:
cmp dword ptr [esp + 8], 0FFFFh
push esi
mov esi, dword ptr [esp + 8]
jne short loc_4c885e
push 0
push esi
call near ptr _Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags
add esp, 8
mov eax, esi
pop esi
ret
loc_4c885e:
push esi
call near ptr _Z25RpMatFXMaterialGetEffectsPK10RpMaterial
add esp, 4
cmp eax, 2
jne short loc_4c88a1
mov eax, dword ptr ds:[_carFrame]
push eax
push esi
call near ptr _Z29RpMatFXMaterialSetEnvMapFrameP10RpMaterialP7RwFrame
mov eax, dword ptr [esi]
add esp, 8
test eax, eax
jne short loc_4c8891
mov ecx, dword ptr ds:[gpWhiteTexture]
push ecx
push esi
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 8
loc_4c8891:
mov edx, dword ptr ds:[unk_8a7780]
push edx
push esi
call near ptr _Z35RpMatFXMaterialSetEnvMapCoefficientP10RpMaterialf
add esp, 8
loc_4c88a1:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
