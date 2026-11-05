.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
public _ZN18CVisibilityPlugins19RenderWheelAtomicCBEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins19RenderWheelAtomicCBEP8RpAtomic:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
