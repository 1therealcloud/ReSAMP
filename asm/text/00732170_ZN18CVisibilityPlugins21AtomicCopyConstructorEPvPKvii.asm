.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
public _ZN18CVisibilityPlugins21AtomicCopyConstructorEPvPKvii
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins21AtomicCopyConstructorEPvPKvii:
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push esi
mov si, word ptr [ecx + edx*1]
mov word ptr [ecx + eax*1], si
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
mov dx, word ptr [ecx + edx*1 + 2]
mov word ptr [ecx + eax*1 + 2], dx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
