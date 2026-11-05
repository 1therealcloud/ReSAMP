.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE:byte
public _Z16GetExtraColorPtrP10RpGeometry
.text segment byte public use32 'CODE'
_Z16GetExtraColorPtrP10RpGeometry:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
lea eax, [ecx + eax*1 + 8]
ret
db 090h
.text ends
end
