.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
public _clearAtomicVisibilityFlagsCB
.text segment byte public use32 'CODE'
_clearAtomicVisibilityFlagsCB:
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
mov eax, dword ptr [esp + 4]
not edx
and word ptr [ecx + eax*1 + 2], dx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
