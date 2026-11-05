.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins20ms_clumpPluginOffsetE:byte
public _ZN18CVisibilityPlugins14IsClumpVisibleEP7RpClump
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins14IsClumpVisibleEP7RpClump:
mov eax, dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
jmp dword ptr [ecx + eax*1]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
