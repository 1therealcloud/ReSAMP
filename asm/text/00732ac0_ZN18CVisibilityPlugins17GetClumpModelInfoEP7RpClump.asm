.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins20ms_framePluginOffsetE:byte
public _ZN18CVisibilityPlugins17GetClumpModelInfoEP7RpClump
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins17GetClumpModelInfoEP7RpClump:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_framePluginOffsetE]
mov eax, dword ptr [edx + ecx*1]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
