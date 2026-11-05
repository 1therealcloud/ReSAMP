.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _RpSkinGetNumBones:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z22GetFirstAtomicCallbackP8RpAtomicPv:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _skinAtomicGetHAnimHierarchCB:near
extern pointsIn:byte
public _sub_7352D0
public loc_735337
public loc_735356
.text segment byte public use32 'CODE'
_sub_7352D0:
push ecx
push ebx
push esi
mov esi, dword ptr [esp + 010h]
push edi
lea eax, [esp + 0Ch]
push eax
push offset _Z22GetFirstAtomicCallbackP8RpAtomicPv
xor ebx, ebx
push esi
mov dword ptr [esp + 018h], ebx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ecx + 018h]
push edx
call near ptr RpSkinGeometryGetSkin
mov edi, eax
lea eax, [esp + 01Ch]
push eax
push offset _skinAtomicGetHAnimHierarchCB
push esi
mov dword ptr [esp + 028h], ebx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov ecx, dword ptr [esp + 028h]
push ecx
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
push edi
mov ebx, eax
call near ptr _RpSkinGetNumBones
add esp, 024h
cmp eax, 1
jle short loc_735356
push ebp
mov esi, offset pointsIn
lea edi, [ebx + 070h]
lea ebp, [eax - 1]
loc_735337:
mov edx, dword ptr [esi - 4]
shl edx, 6
add edx, ebx
push edx
push 1
push esi
push edi
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 010h
add esi, 010h
add edi, 040h
dec ebp
jne short loc_735337
pop ebp
loc_735356:
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
