.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
public _ZN18CVisibilityPlugins12GetUserValueEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins12GetUserValueEP8RpAtomic:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
mov ax, word ptr [ecx + eax*1 + 2]
ret
.text ends
end
