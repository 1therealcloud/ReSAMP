.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic:near
public _Z12RemoveRefsCBP8RpAtomicPv
.text segment byte public use32 'CODE'
_Z12RemoveRefsCBP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic
add esp, 4
mov ecx, eax
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
