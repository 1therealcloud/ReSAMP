.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _RpHAnimHierarchyUpdateMatrices:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
public _ZN7CEntity13UpdateRpHAnimEv
public loc_532b63
.text segment byte public use32 'CODE'
_ZN7CEntity13UpdateRpHAnimEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_532b63
mov eax, dword ptr [eax + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je short loc_532b63
test dword ptr [esi + 01Ch], 0800000h
jne short loc_532b63
mov esi, dword ptr [esi + 018h]
push esi
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
push eax
call near ptr _RpHAnimHierarchyUpdateMatrices
add esp, 8
loc_532b63:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
