.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpMorphTargetCalcBoundingSphere:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z27_rpMaterialListDeinitializeP14RpMaterialList:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rpMeshDestroy:near
extern __rwV3dNormalize:near
extern _geometryTKList:byte
public _RpGeometryTransform
public loc_74c002
public loc_74c042
public loc_74c054
public loc_74c080
public loc_74c0ad
public loc_74c0ce
public loc_74c0f5
public loc_74c118
public loc_74c123
.text segment byte public use32 'CODE'
_RpGeometryTransform:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
xor edi, edi
mov eax, dword ptr [esi + 018h]
or byte ptr [esi + 0Ch], 6
cmp eax, edi
mov dword ptr [esp + 8], edi
jle near ptr loc_74c080
push ebx
push ebp
mov dword ptr [esp + 018h], edi
loc_74c002:
mov ebx, dword ptr [esi + 05Ch]
mov edx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ebx + edx*1 + 014h]
mov edi, dword ptr [ebx + edx*1 + 018h]
add ebx, edx
push ebp
push ecx
push eax
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 010h
test edi, edi
je short loc_74c054
mov edx, dword ptr [esi + 014h]
push ebp
push edx
push edi
push edi
call near ptr _Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag
mov eax, dword ptr [esi + 014h]
add esp, 010h
test eax, eax
je short loc_74c054
mov ebp, eax
loc_74c042:
push edi
push edi
call near ptr __rwV3dNormalize
add esp, 8
add edi, 0Ch
dec ebp
fstp st(0)
jne short loc_74c042
loc_74c054:
lea eax, [ebx + 4]
push eax
push ebx
call near ptr _RpMorphTargetCalcBoundingSphere
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esi + 018h]
add esp, 8
inc eax
add edx, 01Ch
cmp eax, ecx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 018h], edx
jl short loc_74c002
pop ebp
xor edi, edi
pop ebx
loc_74c080:
push esi
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 4
test eax, eax
jne near ptr loc_74c123
mov ax, word ptr [esi + 0Eh]
movsx ecx, ax
dec ecx
test ecx, ecx
jg short loc_74c118
mov eax, dword ptr [esi + 058h]
cmp eax, edi
je short loc_74c0ad
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74c0ad:
mov eax, dword ptr [esi + 054h]
mov dx, word ptr [esi + 0Eh]
or word ptr [esi + 0Ch], 0FFFh
cmp eax, edi
mov word ptr [esi + 0Eh], dx
je short loc_74c0ce
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [esi + 054h], edi
loc_74c0ce:
push esi
push offset _geometryTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 05Ch]
add esp, 8
cmp eax, edi
je short loc_74c0f5
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi + 05Ch], edi
loc_74c0f5:
lea ecx, [esi + 020h]
push ecx
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
dec word ptr [esi + 0Eh]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ecx
ret
loc_74c118:
dec eax
pop edi
mov word ptr [esi + 0Eh], ax
xor eax, eax
pop esi
pop ecx
ret
loc_74c123:
mov eax, esi
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
