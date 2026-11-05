.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z20RpClumpGetNumAtomicsP7RpClump:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern fOne:byte
extern sub_734970:near
extern sub_734ed0:near
extern unk_8d60bc:byte
public _Z24RpClumpGetBoundingSphereP7RpClumpP8RwSphereb
public loc_7350e8
public loc_7350fc
public loc_735138
.text segment byte public use32 'CODE'
_Z24RpClumpGetBoundingSphereP7RpClumpP8RwSphereb:
mov al, byte ptr [esp + 0Ch]
sub esp, 05Ch
push esi
push edi
mov edi, dword ptr [esp + 068h]
test edi, edi
mov byte ptr ds:[unk_8d60bc], al
je near ptr loc_735138
mov esi, dword ptr [esp + 06Ch]
test esi, esi
je near ptr loc_735138
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [esp + 0Ch]
mov ecx, esi
mov dword ptr [ecx], edx
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], eax
push edi
mov dword ptr [esi + 0Ch], 0
mov dword ptr [ecx + 8], edx
call near ptr _Z20RpClumpGetNumAtomicsP7RpClump
mov dword ptr [esp + 074h], eax
fild dword ptr [esp + 074h]
add esp, 4
fst dword ptr [esp + 070h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp near ptr loc_735138
lea eax, [esp + 8]
push eax
push offset sub_734970
push edi
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 07Ch]
mov dword ptr [esp + 02Ch], 0
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
mov dword ptr [esp + 020h], ecx
fmul st(0), st(1)
lea ecx, [esp + 020h]
push ecx
push offset sub_734ed0
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
push edi
fmul st(0), st(1)
mov dword ptr [esp + 030h], edx
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 034h], eax
fstp st(0)
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov al, byte ptr ds:[unk_8d60bc]
add esp, 018h
test al, al
je short loc_7350e8
mov edx, dword ptr [edi + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
lea eax, [esp + 02Ch]
push eax
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
add esp, 0Ch
jmp short loc_7350fc
loc_7350e8:
mov ecx, dword ptr [edi + 4]
add ecx, 010h
push ecx
lea edx, [esp + 028h]
push edx
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
add esp, 8
loc_7350fc:
lea eax, [esp + 024h]
push eax
push 1
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 020h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], edx
add esp, 010h
mov dword ptr [esi + 8], eax
mov eax, edi
pop edi
pop esi
add esp, 05Ch
ret
loc_735138:
pop edi
xor eax, eax
pop esi
add esp, 05Ch
ret
.text ends
end
