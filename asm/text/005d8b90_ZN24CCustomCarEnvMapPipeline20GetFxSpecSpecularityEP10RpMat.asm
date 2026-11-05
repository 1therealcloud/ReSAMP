.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
extern fZero:byte
public _ZN24CCustomCarEnvMapPipeline20GetFxSpecSpecularityEP10RpMaterial
public loc_5d8ba8
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline20GetFxSpecSpecularityEP10RpMaterial:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
jne short loc_5d8ba8
fld dword ptr ds:[fZero]
ret
loc_5d8ba8:
fld dword ptr [eax]
ret
db 090h,090h,090h,090h,090h
.text ends
end
