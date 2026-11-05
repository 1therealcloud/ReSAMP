.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic:near
extern _ZN18CVisibilityPlugins17GetModelInfoIndexEP8RpAtomic:near
public _Z24FindReplacementUpgradeCBP8RwObjectPv
public loc_6d34c1
.text segment byte public use32 'CODE'
_Z24FindReplacementUpgradeCBP8RwObjectPv:
push esi
mov esi, dword ptr [esp + 8]
cmp byte ptr [esi], 1
jne short loc_6d34c1
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
add esp, 4
test ah, 8
jne short loc_6d34c1
push esi
call near ptr _ZN18CVisibilityPlugins17GetModelInfoIndexEP8RpAtomic
add esp, 4
cmp eax, -1
je short loc_6d34c1
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [eax + 4], esi
xor eax, eax
pop esi
ret
loc_6d34c1:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
