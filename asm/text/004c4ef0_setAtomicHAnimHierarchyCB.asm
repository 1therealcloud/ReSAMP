.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpSkinAtomicSetHAnimHierarchy:near
extern _Z25GetAnimHierarchyFromFrameP7RwFrame:near
public _setAtomicHAnimHierarchyCB
public loc_4c4f09
.text segment byte public use32 'CODE'
_setAtomicHAnimHierarchyCB:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_4c4f09
push eax
mov eax, dword ptr [esp + 8]
push eax
call near ptr _RpSkinAtomicSetHAnimHierarchy
add esp, 8
xor eax, eax
ret
loc_4c4f09:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _Z25GetAnimHierarchyFromFrameP7RwFrame
push eax
push esi
call near ptr _RpSkinAtomicSetHAnimHierarchy
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
