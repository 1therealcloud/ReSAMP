.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
public _ZN18CVisibilityPlugins15ClearAtomicFlagEP8RpAtomict
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins15ClearAtomicFlagEP8RpAtomict:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
mov ecx, dword ptr [esp + 4]
not edx
and word ptr [eax + ecx*1 + 2], dx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
