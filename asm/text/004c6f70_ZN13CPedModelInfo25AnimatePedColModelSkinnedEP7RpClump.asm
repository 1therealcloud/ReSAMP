.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN13CPedModelInfo24CreateHitColModelSkinnedEP7RpClump:near
extern _ZN4CBox3SetERK7CVectorS2_:near
extern _ZN5CGame17m_pWorkingMatrix1E:byte
extern _ZN5CGame17m_pWorkingMatrix2E:byte
extern _ZN7CSphere3SetEfRK7CVector:near
extern _componentListCar:byte
extern unk_858f08:byte
extern unk_8a6318:byte
public _ZN13CPedModelInfo25AnimatePedColModelSkinnedEP7RpClump
public loc_4c6f95
public loc_4c6ff2
.text segment byte public use32 'CODE'
_ZN13CPedModelInfo25AnimatePedColModelSkinnedEP7RpClump:
sub esp, 034h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 034h]
test eax, eax
mov dword ptr [esp + 010h], esi
jne short loc_4c6f95
mov eax, dword ptr [esp + 03Ch]
push eax
call near ptr _ZN13CPedModelInfo24CreateHitColModelSkinnedEP7RpClump
mov eax, dword ptr [esi + 034h]
pop esi
add esp, 034h
ret 4
loc_4c6f95:
mov ecx, dword ptr [eax + 02Ch]
push ebx
push ebp
push edi
mov edi, dword ptr [esp + 048h]
push edi
mov dword ptr [esp + 01Ch], ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov edx, dword ptr [edi + 4]
mov esi, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix1E]
mov ebp, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix2E]
add edx, 010h
push edx
push esi
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 01Ch], esi
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
add esp, 0Ch
mov dword ptr [esp + 048h], 0
mov ebx, offset unk_8a6318
loc_4c6ff2:
mov ecx, dword ptr [ebx]
mov eax, dword ptr [ebx - 4]
mov edx, dword ptr [ebx + 4]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 028h], edx
mov ecx, 010h
mov edi, ebp
rep movsd
mov eax, dword ptr [ebx - 0Ch]
mov edi, dword ptr [esp + 014h]
push eax
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov esi, eax
push edi
shl esi, 6
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
add esi, eax
push 1
push esi
push ebp
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
push ebp
push 1
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 044h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 070h]
mov edx, dword ptr [esp + 048h]
mov esi, dword ptr [esp + 038h]
add ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 050h]
add ebx, 01Ch
add eax, 014h
add esp, 028h
cmp ebx, offset _componentListCar
mov dword ptr [ecx + 8], edx
mov dword ptr [esp + 048h], eax
jl near ptr loc_4c6ff2
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 034h]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 028h], edx
mov ecx, 010h
mov edi, ebp
rep movsd
mov edi, dword ptr [esp + 014h]
push 3
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push edi
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl esi, 6
add eax, esi
push 1
push eax
push ebp
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
push ebp
push 1
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 044h]
push ecx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov esi, dword ptr [esp + 044h]
mov ecx, dword ptr [esi + 034h]
add esp, 028h
lea edx, [esp + 020h]
push edx
push 03FC00000h
add ecx, 018h
call near ptr _ZN7CSphere3SetEfRK7CVector
fld dword ptr [esp + 020h]
fadd dword ptr ds:[unk_858f08]
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 03Ch]
fstp dword ptr [esp + 030h]
push ecx
fld dword ptr [esp + 02Ch]
mov ecx, dword ptr [esi + 034h]
fadd dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fsub dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fsub dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 030h]
fsub dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 048h]
call near ptr _ZN4CBox3SetERK7CVectorS2_
mov eax, dword ptr [esi + 034h]
pop edi
pop ebp
pop ebx
pop esi
add esp, 034h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
