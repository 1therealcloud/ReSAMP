.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
public _ZN24CCustomCarEnvMapPipeline20SetFxSpecSpecularityEP10RpMaterialf
public loc_5d8b87
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline20SetFxSpecSpecularityEP10RpMaterialf:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_5d8b87
mov edx, dword ptr [esp + 8]
mov dword ptr [eax], edx
loc_5d8b87:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
