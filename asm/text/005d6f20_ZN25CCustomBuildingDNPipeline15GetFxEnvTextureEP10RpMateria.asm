.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
public _ZN25CCustomBuildingDNPipeline15GetFxEnvTextureEP10RpMaterial
public loc_5d6f32
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline15GetFxEnvTextureEP10RpMaterial:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
jne short loc_5d6f32
ret
loc_5d6f32:
mov eax, dword ptr [eax + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
