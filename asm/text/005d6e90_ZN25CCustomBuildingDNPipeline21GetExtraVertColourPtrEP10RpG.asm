.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE:byte
public _ZN25CCustomBuildingDNPipeline21GetExtraVertColourPtrEP10RpGeometry
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline21GetExtraVertColourPtrEP10RpGeometry:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
mov eax, dword ptr [ecx + eax*1]
ret
db 090h,090h
.text ends
end
