.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic:near
public _Z23GetOkAndDamagedAtomicCBP8RwObjectPv
public loc_4c7bec
public loc_4c7c00
.text segment byte public use32 'CODE'
_Z23GetOkAndDamagedAtomicCBP8RwObjectPv:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
add esp, 4
test al, 1
je short loc_4c7bec
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [eax], esi
mov eax, esi
pop esi
ret
loc_4c7bec:
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
add esp, 4
test al, 2
je short loc_4c7c00
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], esi
loc_4c7c00:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
