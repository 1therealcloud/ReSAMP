.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinAtomicGetHAnimHierarchy:near
extern RpSkinGeometryGetSkin:near
extern _RtAnimAnimationDestroy:near
public _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv
public loc_734bc7
public loc_734bd0
.text segment byte public use32 'CODE'
_Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
je short loc_734bd0
push edi
call near ptr RpSkinAtomicGetHAnimHierarchy
mov esi, eax
add esp, 4
test esi, esi
je short loc_734bd0
mov ecx, dword ptr [esi + 020h]
mov eax, dword ptr [ecx]
test eax, eax
je short loc_734bc7
push eax
call near ptr _RtAnimAnimationDestroy
add esp, 4
loc_734bc7:
mov edx, dword ptr [esi + 020h]
mov dword ptr [edx], 0
loc_734bd0:
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
