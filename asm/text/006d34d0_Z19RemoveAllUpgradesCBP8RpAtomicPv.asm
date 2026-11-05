.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic:near
public _Z19RemoveAllUpgradesCBP8RpAtomicPv
public loc_6d34ff
.text segment byte public use32 'CODE'
_Z19RemoveAllUpgradesCBP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
call near ptr _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic
mov edi, eax
add esp, 4
test edi, edi
je short loc_6d34ff
mov eax, dword ptr [esi + 03Ch]
push esi
push eax
call near ptr _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic
push esi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 0Ch
mov ecx, edi
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_6d34ff:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
