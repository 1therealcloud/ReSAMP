.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__GetNearestCarDoor:near
extern CVector__Magnitude:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN11CPlayerInfo19EvaluateCarPositionEP7CEntityP4CPedfPfPP8CVehicle:near
extern _ZN20CPedGeometryAnalyser21LiesInsideBoundingBoxERK4CPedRK7CVectorR7CEntity:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CCranes31IsThisCarBeingCarriedByAnyCraneEP8CVehicle:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK7CEntity14GetBoundCentreEv:near
extern fOne:byte
extern fZero:byte
extern unk_85862c:byte
extern unk_858b90:byte
extern unk_858c24:byte
extern unk_858ca0:byte
public _ZN11CPlayerInfo24FindClosestCarSectorListER8CPtrListP4CPedffffPfPP8CVehicle
public loc_56f501
public loc_56f510
public loc_56f574
public loc_56f5a3
public loc_56f5bb
public loc_56f5be
public loc_56f5f6
public loc_56f5f9
public loc_56f651
public loc_56f654
public loc_56f66e
public loc_56f69d
public loc_56f6b5
public loc_56f6c9
public loc_56f6de
public loc_56f718
public loc_56f725
public loc_56f763
public loc_56f77c
public loc_56f78d
public loc_56f7b4
public loc_56f7c1
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo24FindClosestCarSectorListER8CPtrListP4CPedffffPfPP8CVehicle:
sub esp, 038h
mov eax, dword ptr [esp + 03Ch]
mov eax, dword ptr [eax]
push ebx
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 8], ecx
je near ptr loc_56f7c1
push ebp
mov ebp, dword ptr [esp + 048h]
push esi
push edi
jmp short loc_56f510
loc_56f501:
mov eax, dword ptr [esp + 050h]
jmp short loc_56f510
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_56f510:
mov esi, dword ptr [eax]
mov di, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], di
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 050h], ecx
je near ptr loc_56f7b4
test byte ptr [esi + 01Ch], 1
je near ptr loc_56f7b4
mov al, byte ptr [esi + 036h]
mov dl, al
and dl, 7
cmp dl, 2
jne near ptr loc_56f7b4
shr al, 3
cmp al, 5
mov word ptr [esi + 02Ch], di
je near ptr loc_56f7b4
cmp al, 6
je near ptr loc_56f7b4
cmp dword ptr [esi + 014h], ebx
jne short loc_56f574
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_56f574:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
je short loc_56f5a3
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
jne near ptr loc_56f7b4
cmp dword ptr [esi + 0590h], 9
jne near ptr loc_56f7b4
loc_56f5a3:
lea eax, [esp + 018h]
push eax
mov ecx, esi
call near ptr _ZNK7CEntity14GetBoundCentreEv
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_56f5bb
add eax, 030h
jmp short loc_56f5be
loc_56f5bb:
lea eax, [esi + 4]
loc_56f5be:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esi]
mov ecx, esi
mov dword ptr [esp + 020h], eax
call dword ptr [edx + 0D4h]
fsubr dword ptr [esp + 020h]
mov eax, dword ptr [ebp + 014h]
cmp eax, ebx
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 020h]
je short loc_56f5f6
add eax, 030h
jmp short loc_56f5f9
loc_56f5f6:
lea eax, [ebp + 4]
loc_56f5f9:
cmp word ptr [esi + 022h], 0241h
fld dword ptr [eax]
fsub dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 01Ch]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 020h]
fxch st(1)
fadd st(0), st(2)
fmul dword ptr ds:[fZero]
fadd st(0), st(1)
fstp dword ptr [esp + 04Ch]
fstp st(0)
fstp st(0)
jne short loc_56f66e
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 034h]
push ecx
push esi
push ebp
mov dword ptr [esp + 020h], ebx
call near ptr CCarEnterExit__GetNearestCarDoor
add esp, 010h
test al, al
je short loc_56f66e
mov eax, dword ptr [ebp + 014h]
cmp eax, ebx
je short loc_56f651
add eax, 030h
jmp short loc_56f654
loc_56f651:
lea eax, [ebp + 4]
loc_56f654:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 038h]
fabs
fst dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_56f6de
loc_56f66e:
fld dword ptr [esp + 04Ch]
fabs
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jnp short loc_56f6de
mov edx, dword ptr [esi + 0590h]
cmp edx, 5
jne near ptr loc_56f7b4
mov ecx, dword ptr [ebp + 014h]
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_56f69d
lea eax, [ebp + 4]
loc_56f69d:
fld dword ptr [esp + 020h]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 5
jp short loc_56f6c9
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_56f6b5
lea eax, [ebp + 4]
loc_56f6b5:
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858b90]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jnp short loc_56f6de
loc_56f6c9:
cmp edx, 5
jne near ptr loc_56f7b4
cmp dword ptr [ebp + 0584h], esi
jne near ptr loc_56f7b4
loc_56f6de:
test byte ptr [esi + 042Eh], 020h
je near ptr loc_56f7b4
lea edx, [esp + 010h]
push edx
lea eax, [esp + 040h]
push eax
push esi
push ebp
mov dword ptr [esp + 020h], ebx
call near ptr CCarEnterExit__GetNearestCarDoor
add esp, 010h
test al, al
je near ptr loc_56f7b4
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
lea ecx, [eax + 030h]
jne short loc_56f718
lea ecx, [esi + 4]
loc_56f718:
mov edi, dword ptr [ebp + 014h]
cmp edi, ebx
lea eax, [edi + 030h]
jne short loc_56f725
lea eax, [ebp + 4]
loc_56f725:
fld dword ptr [eax]
mov dword ptr [esp + 02Ch], 0
fsub dword ptr [ecx]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
lea ecx, [esp + 024h]
fstp dword ptr [esp + 028h]
call near ptr CVector__Magnitude
fst dword ptr [esp + 04Ch]
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
jne short loc_56f77c
cmp edi, ebx
lea eax, [edi + 030h]
jne short loc_56f763
lea eax, [ebp + 4]
loc_56f763:
push esi
push eax
push ebp
call near ptr _ZN20CPedGeometryAnalyser21LiesInsideBoundingBoxERK4CPedRK7CVectorR7CEntity
add esp, 0Ch
test al, al
je short loc_56f77c
mov dword ptr [esp + 04Ch], 041200000h
jmp short loc_56f78d
loc_56f77c:
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
jp short loc_56f7b4
loc_56f78d:
push esi
call near ptr _ZN7CCranes31IsThisCarBeingCarriedByAnyCraneEP8CVehicle
add esp, 4
test al, al
jne short loc_56f7b4
mov ecx, dword ptr [esp + 068h]
mov edx, dword ptr [esp + 064h]
mov eax, dword ptr [esp + 04Ch]
push ecx
mov ecx, dword ptr [esp + 018h]
push edx
push eax
push ebp
push esi
call near ptr _ZN11CPlayerInfo19EvaluateCarPositionEP7CEntityP4CPedfPfPP8CVehicle
loc_56f7b4:
cmp dword ptr [esp + 050h], ebx
jne near ptr loc_56f501
pop edi
pop esi
pop ebp
loc_56f7c1:
pop ebx
add esp, 038h
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
