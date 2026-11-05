.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
public _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic
public loc_732277
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
mov ax, word ptr [ecx + eax*1]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_732277
xor eax, eax
ret
loc_732277:
movsx edx, ax
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
