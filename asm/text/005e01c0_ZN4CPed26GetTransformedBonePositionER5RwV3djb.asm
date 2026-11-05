.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern unkBonePosStuff:byte
public _ZN4CPed26GetTransformedBonePositionER5RwV3djb
public loc_5e01e9
public loc_5e0225
.text segment byte public use32 'CODE'
_ZN4CPed26GetTransformedBonePositionER5RwV3djb:
mov al, byte ptr [esp + 0Ch]
sub esp, 0Ch
push esi
mov esi, ecx
test al, al
mov eax, dword ptr [esi + 0474h]
push edi
je short loc_5e0225
mov edi, 0400h
db 085h,0C7h ; test edi, eax
jne short loc_5e01e9
call near ptr _ZN7CEntity13UpdateRpHAnimEv
or dword ptr [esi + 0474h], edi
loc_5e01e9:
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov edx, dword ptr [esp + 020h]
mov edi, eax
push edx
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push edi
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl esi, 6
add eax, esi
push eax
mov eax, dword ptr [esp + 02Ch]
push 1
push eax
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 020h
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_5e0225:
test ah, 4
jne short loc_5e01e9
mov eax, dword ptr [esp + 01Ch]
mov esi, dword ptr [esi + 014h]
lea eax, [eax + eax*2]
lea ecx, [eax*4 + unkBonePosStuff]
push ecx
lea edx, [esp + 0Ch]
push esi
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
add esp, 0Ch
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
pop edi
mov dword ptr [ecx + 8], eax
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
