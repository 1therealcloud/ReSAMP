.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic:near
extern _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic:near
public _Z15RemoveUpgradeCBP8RpAtomicPv
public loc_6d3367
.text segment byte public use32 'CODE'
_Z15RemoveUpgradeCBP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
add esp, 4
test ah, 8
je short loc_6d3367
push esi
call near ptr _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic
movzx eax, word ptr [eax + 012h]
mov edx, dword ptr [esp + 014h]
mov ecx, eax
shr ecx, 0Ah
and ecx, 01Fh
add esp, 4
cmp edx, ecx
jne short loc_6d3367
test ah, 1
jne short loc_6d3367
push ebx
push esi
call near ptr _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic
mov edx, dword ptr [esi + 03Ch]
mov ebx, dword ptr [esi + 4]
push esi
push edx
mov edi, eax
call near ptr _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic
push esi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
push ebx
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 014h
test edi, edi
pop ebx
je short loc_6d3367
mov ecx, edi
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_6d3367:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
