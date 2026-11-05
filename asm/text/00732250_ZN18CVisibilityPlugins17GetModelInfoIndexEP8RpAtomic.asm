.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
public _ZN18CVisibilityPlugins17GetModelInfoIndexEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins17GetModelInfoIndexEP8RpAtomic:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
movsx eax, word ptr [ecx + eax*1]
ret
db 090h
.text ends
end
