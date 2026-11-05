.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins20ms_framePluginOffsetE:byte
public _ZN18CVisibilityPlugins20FrameCopyConstructorEPvPKvii
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins20FrameCopyConstructorEPvPKvii:
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_framePluginOffsetE]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx + eax*1]
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + eax*1], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
