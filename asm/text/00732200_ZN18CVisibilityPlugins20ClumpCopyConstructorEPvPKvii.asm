.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins20ms_clumpPluginOffsetE:byte
public _ZN18CVisibilityPlugins20ClumpCopyConstructorEPvPKvii
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins20ClumpCopyConstructorEPvPKvii:
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx + eax*1]
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + eax*1], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
