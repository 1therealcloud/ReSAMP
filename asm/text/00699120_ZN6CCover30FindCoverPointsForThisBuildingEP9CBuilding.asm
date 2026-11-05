.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN14CBaseModelInfo11Get2dEffectEi:near
extern _ZN6CCover13AddCoverPointEiP7CEntityP7CVectorah:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern unk_85a778:byte
public _ZN6CCover30FindCoverPointsForThisBuildingEP9CBuilding
public loc_699148
public loc_69918c
public loc_6991eb
public loc_699215
public loc_699223
.text segment byte public use32 'CODE'
_ZN6CCover30FindCoverPointsForThisBuildingEP9CBuilding:
sub esp, 034h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 044h]
movsx eax, word ptr [esi + 022h]
mov ebx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx eax, byte ptr [ebx + 0Dh]
xor ebp, ebp
test eax, eax
mov dword ptr [esp + 0Ch], eax
jle near ptr loc_699223
push edi
loc_699148:
push ebp
mov ecx, ebx
call near ptr _ZN14CBaseModelInfo11Get2dEffectEi
mov edi, eax
cmp byte ptr [edi + 0Ch], 9
jne near ptr loc_699215
fld dword ptr [edi + 014h]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [edi + 010h]
fstp dword ptr [esp + 024h]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 028h], 0
jne short loc_69918c
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_69918c:
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 020h]
push ecx
push eax
lea edx, [esp + 040h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 020h]
fchs
mov dword ptr [esp + 024h], edx
fld dword ptr [esp + 024h]
mov eax, dword ptr [eax + 8]
fpatan
add esp, 0Ch
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_85a778]
call near ptr __ftol2
mov byte ptr [esp + 048h], al
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_6991eb
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_6991eb:
mov edx, dword ptr [esi + 014h]
push edi
push edx
lea eax, [esp + 034h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [esp + 054h]
xor edx, edx
mov dl, byte ptr [edi + 018h]
push ecx
lea eax, [esp + 03Ch]
push edx
push eax
push esi
push 3
call near ptr _ZN6CCover13AddCoverPointEiP7CEntityP7CVectorah
add esp, 020h
loc_699215:
mov eax, dword ptr [esp + 010h]
inc ebp
cmp ebp, eax
jl near ptr loc_699148
pop edi
loc_699223:
pop esi
pop ebp
pop ebx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
