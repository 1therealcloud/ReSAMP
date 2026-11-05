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
extern _ZN4CBox3SetERK7CVectorS2_:near
extern _ZN5CGame17m_pWorkingMatrix1E:byte
extern _ZN5CGame17m_pWorkingMatrix2E:byte
extern _ZN7CSphere3SetEfRK7CVector:near
extern _ZN9CColModel12AllocateDataEiiiiib:near
extern _ZN9CColModelC2Ev:near
extern _ZN9CColModelnwEj:near
extern _componentListCar:byte
extern _eh_handler_4c6d90:near
extern unk_8a6318:byte
public _ZN13CPedModelInfo24CreateHitColModelSkinnedEP7RpClump
public loc_4c6de5
public loc_4c6deb
public loc_4c6e34
public loc_4c6e40
.text segment byte public use32 'CODE'
_ZN13CPedModelInfo24CreateHitColModelSkinnedEP7RpClump:
push -1
push offset _eh_handler_4c6d90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 040h
push ebx
mov ebx, dword ptr [esp + 054h]
push ebp
push esi
push edi
push ebx
mov dword ptr [esp + 020h], ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
push 030h
mov dword ptr [esp + 020h], eax
call near ptr _ZN9CColModelnwEj
add esp, 8
mov dword ptr [esp + 060h], eax
xor ebp, ebp
cmp eax, ebp
mov dword ptr [esp + 058h], ebp
je short loc_4c6de5
mov ecx, eax
call near ptr _ZN9CColModelC2Ev
mov edi, eax
mov dword ptr [esp + 060h], edi
jmp short loc_4c6deb
loc_4c6de5:
mov dword ptr [esp + 060h], ebp
mov edi, ebp
loc_4c6deb:
mov esi, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix1E]
mov eax, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix2E]
push ebp
push ebp
push ebp
push ebp
push ebp
push 0Ch
mov ecx, edi
mov dword ptr [esp + 070h], 0FFFFFFFFh
mov dword ptr [esp + 02Ch], esi
mov dword ptr [esp + 028h], eax
call near ptr _ZN9CColModel12AllocateDataEiiiiib
mov ecx, dword ptr [ebx + 4]
add ecx, 010h
push ecx
push esi
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov edx, dword ptr [edi + 02Ch]
mov ebx, dword ptr [edx + 8]
add esp, 8
mov ebp, offset unk_8a6318
add ebx, 010h
jmp short loc_4c6e40
loc_4c6e34:
mov esi, dword ptr [esp + 014h]
jmp short loc_4c6e40
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4c6e40:
mov ecx, dword ptr [ebp]
mov eax, dword ptr [ebp - 4]
mov edx, dword ptr [ebp + 4]
mov edi, dword ptr [esp + 010h]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 028h], edx
mov ecx, 010h
rep movsd
mov eax, dword ptr [ebp - 0Ch]
mov edi, dword ptr [esp + 018h]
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
mov esi, dword ptr [esp + 024h]
push esi
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
push esi
push 1
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 044h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov ecx, dword ptr [esp + 048h]
lea eax, [ebx - 010h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 050h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [ebp + 8]
mov dword ptr [ebx - 4], edx
mov byte ptr [ebx], 03Eh
mov al, byte ptr [ebp - 8]
mov byte ptr [ebx + 1], al
add ebp, 01Ch
add esp, 028h
add ebx, 014h
cmp ebp, offset _componentListCar
jl near ptr loc_4c6e34
mov esi, dword ptr [esp + 060h]
lea ecx, [esp + 02Ch]
push ecx
push 03FC00000h
lea ecx, [esi + 018h]
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
call near ptr _ZN7CSphere3SetEfRK7CVector
lea edx, [esp + 038h]
push edx
lea eax, [esp + 048h]
push eax
mov ecx, esi
mov dword ptr [esp + 040h], 03F000000h
mov dword ptr [esp + 044h], 03F000000h
mov dword ptr [esp + 048h], 03F99999Ah
mov dword ptr [esp + 04Ch], 0BF000000h
mov dword ptr [esp + 050h], 0BF000000h
mov dword ptr [esp + 054h], 0BF99999Ah
call near ptr _ZN4CBox3SetERK7CVectorS2_
mov ecx, dword ptr [esp + 01Ch]
mov byte ptr [esi + 028h], 0
pop edi
mov dword ptr [ecx + 034h], esi
mov ecx, dword ptr [esp + 04Ch]
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 04Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
