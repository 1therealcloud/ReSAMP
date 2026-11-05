.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
public _ZN18CVisibilityPlugins17AtomicConstructorEPvii
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins17AtomicConstructorEPvii:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
mov word ptr [ecx + eax*1], 0FFFFh
mov edx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
mov word ptr [edx + eax*1 + 2], 0
ret
db 090h,090h
.text ends
end
