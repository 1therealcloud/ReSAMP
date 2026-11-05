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
extern _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame:near
public _Z15RemoveObjectsCBP8RwObjectPv
public loc_6d3401
public loc_6d340d
.text segment byte public use32 'CODE'
_Z15RemoveObjectsCBP8RwObjectPv:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
cmp byte ptr [esi], 1
jne short loc_6d340d
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
mov ecx, dword ptr [esp + 014h]
add esp, 4
test ah, 8
mov dword ptr [ecx], eax
jne short loc_6d340d
push edi
push esi
call near ptr _ZN18CVisibilityPlugins12GetModelInfoEP8RpAtomic
mov edx, dword ptr [esi + 03Ch]
mov edi, dword ptr [esi + 4]
push esi
push edx
mov ebx, eax
call near ptr _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic
push esi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
push edi
call near ptr _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame
add esp, 014h
test eax, eax
jne short loc_6d3401
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 4
loc_6d3401:
test ebx, ebx
pop edi
je short loc_6d340d
mov ecx, ebx
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_6d340d:
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
