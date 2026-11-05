.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins20ms_clumpPluginOffsetE:byte
public _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
mov dword ptr [edx + ecx*1 + 4], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
