.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _RpSkinGetNumBones:near
extern _RpSkinGetSkinToBoneMatrices:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z22GetFirstAtomicCallbackP8RpAtomicPv:near
extern _skinAtomicGetHAnimHierarchCB:near
public sub_735360
public loc_735402
public loc_735485
public loc_73549c
public loc_7354a4
public loc_7354d2
public loc_7354d4
.text segment byte public use32 'CODE'
sub_735360:
sub esp, 015Ch
push ebp
push esi
mov esi, dword ptr [esp + 016Ch]
xor ebp, ebp
cmp esi, ebp
je near ptr loc_7354d4
push ebx
push edi
mov edi, dword ptr [esp + 0170h]
lea eax, [esp + 010h]
push eax
push offset _Z22GetFirstAtomicCallbackP8RpAtomicPv
push edi
mov dword ptr [esp + 01Ch], ebp
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx + 018h]
push edx
call near ptr RpSkinGeometryGetSkin
mov ebx, eax
lea eax, [esp + 034h]
push eax
push offset _skinAtomicGetHAnimHierarchCB
push edi
mov dword ptr [esp + 040h], ebp
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push ebx
mov dword ptr [esp + 034h], ebp
mov dword ptr [esi], ebp
mov dword ptr [esi + 4], ebp
mov dword ptr [esi + 8], ebp
call near ptr _RpSkinGetNumBones
add esp, 020h
cmp eax, 1
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 01Ch], 1
jle near ptr loc_7354d2
lea ecx, [esp + 0ECh]
add esi, 0Ch
mov dword ptr [esp + 010h], 010h
mov ebp, 040h
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 020h], esi
loc_735402:
push ebx
call near ptr _RpSkinGetSkinToBoneMatrices
lea esi, [eax + ebp*1]
lea edx, [esp + 0B0h]
push edx
lea eax, [esp + 074h]
mov ecx, 010h
lea edi, [esp + 0B4h]
push eax
rep movsd
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
push ebx
call near ptr _RpSkinGetSkinToBoneMatrices
mov esi, dword ptr [esp + 024h]
shl esi, 6
add esi, eax
mov eax, dword ptr [esp + 030h]
mov ecx, 010h
lea edi, [esp + 03Ch]
rep movsd
lea ecx, [esp + 03Ch]
push ecx
push 1
lea edx, [esp + 0B4h]
push edx
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 030h]
mov eax, dword ptr [edx + eax*1 + 8]
add esp, 020h
test al, 2
je short loc_735485
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
add ecx, 4
mov dword ptr [esp + 018h], ecx
mov dword ptr [ecx], edx
loc_735485:
test al, 1
je short loc_73549c
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax]
sub eax, 4
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], eax
jmp short loc_7354a4
loc_73549c:
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 014h], edx
loc_7354a4:
mov eax, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 028h]
inc eax
add esi, 0Ch
add edx, 010h
add ebp, 040h
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 010h], edx
jl near ptr loc_735402
loc_7354d2:
pop edi
pop ebx
loc_7354d4:
pop esi
pop ebp
add esp, 015Ch
ret
db 090h,090h,090h
.text ends
end
