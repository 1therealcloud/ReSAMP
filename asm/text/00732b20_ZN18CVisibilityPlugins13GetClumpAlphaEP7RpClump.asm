.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins20ms_clumpPluginOffsetE:byte
public _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
mov eax, dword ptr [ecx + eax*1 + 4]
ret
db 090h
.text ends
end
