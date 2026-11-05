.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
public _ZN18CVisibilityPlugins12RenderAtomicEPvf
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins12RenderAtomicEPvf:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
