.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic:near
public _Z28SetVehicleAtomicVisibilityCBP8RwObjectPv
public loc_6d26bf
.text segment byte public use32 'CODE'
_Z28SetVehicleAtomicVisibilityCBP8RwObjectPv:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
add esp, 4
test al, 3
je short loc_6d26bf
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
mov ecx, dword ptr [esp + 010h]
and eax, 3
add esp, 4
cmp eax, ecx
setne al
dec al
and eax, 4
mov byte ptr [esi + 2], al
loc_6d26bf:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
