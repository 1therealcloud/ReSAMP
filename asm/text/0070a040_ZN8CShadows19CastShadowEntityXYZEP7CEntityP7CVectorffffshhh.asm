.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwMatrixScaleP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane:near
extern _ZN10CCollision23CalculateTrianglePlanesEP9CColModel:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN15CRealTimeShadow15GetShadowCameraEv:near
extern _ZNK14CCollisionData16GetTrianglePointER7CVectori:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag:near
extern fOne:byte
extern sub_709cf0:near
extern unk_858b8c:byte
extern unk_858bfc:byte
extern unk_858c20:byte
extern unk_858c98:byte
extern unk_858f40:byte
extern unk_871654:byte
extern unk_872720:byte
public _ZN8CShadows19CastShadowEntityXYZEP7CEntityP7CVectorffffshhhffPP10CPolyBunchP15CRealTimeShadowPh
public loc_70a117
public loc_70a1e3
public loc_70a2e0
public loc_70a444
public loc_70a458
public loc_70a45c
.text segment byte public use32 'CODE'
_ZN8CShadows19CastShadowEntityXYZEP7CEntityP7CVectorffffshhhffPP10CPolyBunchP15CRealTimeShadowPh:
mov ecx, dword ptr [esp + 038h]
sub esp, 01DCh
test ecx, ecx
je near ptr loc_70a45c
push ebx
push ebp
push esi
push edi
call near ptr _ZN15CRealTimeShadow15GetShadowCameraEv
mov ebx, dword ptr [esp + 01F0h]
mov esi, eax
movsx eax, word ptr [ebx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov ebp, dword ptr [eax + 02Ch]
test ebp, ebp
mov dword ptr [esp + 020h], esi
je near ptr loc_70a458
push eax
call near ptr _ZN10CCollision23CalculateTrianglePlanesEP9CColModel
mov eax, dword ptr [esi]
mov esi, dword ptr [eax + 4]
push 1
push 0C2340000h
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 0A4h]
add esi, 010h
mov ecx, 010h
lea edi, [esp + 0A4h]
push eax
rep movsd
mov dword ptr [esp + 024h], 03F800000h
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov eax, dword ptr [esp + 0D0h]
mov ecx, dword ptr [esp + 0C8h]
mov edx, dword ptr [esp + 0CCh]
mov dword ptr [esp + 0F0h], eax
mov eax, dword ptr [ebx + 014h]
xor esi, esi
add esp, 014h
cmp eax, esi
mov dword ptr [esp + 0D4h], ecx
mov dword ptr [esp + 0D8h], edx
jne short loc_70a117
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [ebx + 014h]
push ecx
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_70a117:
mov ecx, dword ptr [ebx + 014h]
lea edx, [esp + 012Ch]
push edx
call near ptr _ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag
lea eax, [esp + 094h]
push eax
lea ecx, [esp + 0E4h]
push ecx
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [edx]
fld dword ptr [eax + 068h]
push 2
fld dword ptr ds:[unk_858c20]
lea ecx, [esp + 070h]
fmul st(0), st(1)
push ecx
lea edx, [esp + 0F0h]
push edx
fdivr dword ptr ds:[unk_858f40]
fst dword ptr [esp + 07Ch]
fstp dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858c98]
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 080h]
call near ptr _Z13RwMatrixScaleP11RwMatrixTagPK5RwV3d15RwOpCombineType
push 2
lea eax, [esp + 070h]
push eax
lea ecx, [esp + 0FCh]
push ecx
mov dword ptr [esp + 078h], 03F000000h
mov dword ptr [esp + 07Ch], 0
mov dword ptr [esp + 080h], 0
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
mov eax, dword ptr [ebx + 014h]
mov dl, byte ptr [esp + 0228h]
add esp, 020h
cmp eax, esi
mov dword ptr [esp + 0124h], esi
mov byte ptr [esp + 0120h], dl
jne short loc_70a1e3
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_70a1e3:
lea ecx, [esp + 01ACh]
push ecx
mov ecx, dword ptr [ebx + 014h]
call near ptr _ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag
lea edx, [esp + 01ACh]
push edx
lea eax, [esp + 0170h]
push eax
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
fld dword ptr [esp + 0200h]
fmul dword ptr ds:[unk_871654]
mov eax, dword ptr [esp + 022Ch]
mov ecx, dword ptr [eax + 03Ch]
fld dword ptr [esp + 0204h]
fmul dword ptr ds:[unk_871654]
mov edx, dword ptr [eax + 040h]
add eax, 03Ch
fxch st(1)
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
fadd dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
fstp dword ptr [esp + 018h]
lea ecx, [esp + 0174h]
fld dword ptr [esp + 01Ch]
push ecx
fadd st(0), st(1)
push 1
lea edx, [esp + 020h]
push edx
fstp dword ptr [esp + 028h]
lea eax, [esp + 084h]
push eax
fstp st(0)
fld dword ptr [esp + 030h]
fsub dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov ecx, dword ptr [esp + 088h]
mov edx, dword ptr [esp + 08Ch]
mov eax, dword ptr [esp + 090h]
add esp, 018h
push 0FFh
push esi
mov dword ptr [esp + 018h], ecx
push esi
lea ecx, [esp + 01Ch]
push ecx
push 040000000h
lea ecx, [esp + 094h]
mov dword ptr [esp + 090h], 040000000h
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], eax
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
cmp word ptr [ebp + 4], si
jle near ptr loc_70a458
xor ebx, ebx
mov dword ptr [esp + 020h], ebx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_70a2e0:
mov edx, dword ptr [ebp + 018h]
lea edi, [esi*8]
mov cx, word ptr [edi + edx*1 + 2]
lea eax, [edi + edx*1]
mov dx, word ptr [eax + 4]
movzx eax, word ptr [eax]
mov word ptr [esp + 048h], cx
push eax
lea ecx, [esp + 028h]
push ecx
mov ecx, ebp
mov word ptr [esp + 024h], dx
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
movzx edx, word ptr [esp + 048h]
push edx
lea eax, [esp + 034h]
push eax
mov ecx, ebp
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
movzx ecx, word ptr [esp + 01Ch]
push ecx
lea edx, [esp + 040h]
push edx
mov ecx, ebp
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
mov eax, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ebp + 018h]
mov edx, dword ptr [ebp + 014h]
add eax, ebx
push eax
add ecx, edi
push ecx
push edx
lea eax, [esp + 08Ch]
push eax
call near ptr _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane
add esp, 010h
test al, al
je near ptr loc_70a444
mov ecx, dword ptr [ebp + 01Ch]
movsx edx, word ptr [ebx + ecx*1]
lea eax, [ebx + ecx*1]
movsx ecx, word ptr [eax + 2]
mov dword ptr [esp + 01Ch], edx
movsx edx, word ptr [eax + 4]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
lea edi, [esp + 0D4h]
fmul dword ptr ds:[unk_858bfc]
lea eax, [esp + 010h]
lea ebx, [esp + 024h]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_872720]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_872720]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_872720]
fstp dword ptr [esp + 054h]
fld st(1)
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 02Ch]
fld st(1)
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 034h]
fadd st(0), st(1)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 038h]
fxch st(1)
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 040h]
fadd st(0), st(1)
fstp dword ptr [esp + 040h]
fstp st(0)
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 044h]
call near ptr sub_709cf0
test eax, eax
je short loc_70a458
mov ebx, dword ptr [esp + 020h]
loc_70a444:
movsx eax, word ptr [ebp + 4]
inc esi
add ebx, 0Ah
cmp esi, eax
mov dword ptr [esp + 020h], ebx
jl near ptr loc_70a2e0
loc_70a458:
pop edi
pop esi
pop ebp
pop ebx
loc_70a45c:
add esp, 01DCh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
