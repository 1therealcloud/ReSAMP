.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins19DefaultVisibilityCBEP7RpClump:near
extern _ZN18CVisibilityPlugins20ms_clumpPluginOffsetE:byte
public _ZN18CVisibilityPlugins16ClumpConstructorEPvii
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins16ClumpConstructorEPvii:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
mov dword ptr [ecx + eax*1], offset _ZN18CVisibilityPlugins19DefaultVisibilityCBEP7RpClump
mov edx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
mov dword ptr [edx + eax*1 + 4], 0FFh
ret
.text ends
end
