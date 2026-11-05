.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE:byte
public _ZN25CCustomBuildingDNPipeline34pluginExtraVertColourConstructorCBEPvii
public loc_5d6d2a
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline34pluginExtraVertColourConstructorCBEPvii:
mov ecx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
test ecx, ecx
mov eax, dword ptr [esp + 4]
jle short loc_5d6d2a
xor edx, edx
add ecx, eax
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], edx
loc_5d6d2a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
