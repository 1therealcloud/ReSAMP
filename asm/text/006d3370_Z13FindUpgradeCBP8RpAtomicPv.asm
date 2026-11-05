.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic:near
extern _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic:near
public _Z13FindUpgradeCBP8RpAtomicPv
public loc_6d33a9
.text segment byte public use32 'CODE'
_Z13FindUpgradeCBP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
add esp, 4
test ah, 8
je short loc_6d33a9
push esi
call near ptr _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic
xor ecx, ecx
mov cx, word ptr [eax + 012h]
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [eax]
add esp, 4
shr ecx, 0Ah
and ecx, 01Fh
cmp edx, ecx
jne short loc_6d33a9
mov dword ptr [eax + 4], esi
xor eax, eax
pop esi
ret
loc_6d33a9:
mov eax, esi
pop esi
ret
db 090h,090h,090h
.text ends
end
