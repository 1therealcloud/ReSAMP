.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern _twoPi:byte
extern fZero:byte
extern sub_421a50:near
extern unk_858cc4:byte
extern unk_858fac:byte
public sub_426350
public loc_426384
public loc_42639a
public loc_4263c2
public loc_4263ee
public loc_42640c
public loc_426418
public loc_426426
public loc_426433
public loc_426445
public loc_42644f
public loc_4264b5
public loc_4264be
public loc_426592
public loc_42659a
public loc_42667f
public loc_426688
public loc_426758
public loc_426760
public loc_42682a
public loc_426851
public loc_4268c4
public loc_4268c6
public loc_4268cb
public loc_4268d4
public loc_426947
public loc_426949
public loc_426959
public loc_42695b
public loc_42695c
.text segment byte public use32 'CODE'
sub_426350:
sub esp, 084h
push ebp
push esi
mov esi, dword ptr [esp + 090h]
push edi
mov edi, dword ptr [esp + 098h]
cmp byte ptr [edi + 03BAh], 3
jne short loc_426384
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je near ptr loc_42695c
loc_426384:
mov al, byte ptr [edi + 03BAh]
cmp al, 010h
jne short loc_42639a
cmp esi, dword ptr [edi + 041Ch]
je near ptr loc_42695c
loc_42639a:
cmp al, 035h
jne short loc_4263c2
cmp esi, dword ptr [edi + 041Ch]
je near ptr loc_42695c
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne short loc_4263c2
test byte ptr [esi + 042Bh], 8
jne near ptr loc_42695c
loc_4263c2:
cmp al, 037h
jne short loc_4263ee
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
jne short loc_4263ee
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_4263ee
mov eax, dword ptr [esi + 058Ch]
cmp eax, dword ptr [edi + 041Ch]
je near ptr loc_42695c
loc_4263ee:
mov al, byte ptr [esi + 03BAh]
cmp al, 01Dh
je short loc_42640c
cmp al, 01Eh
je short loc_42640c
cmp al, 020h
je short loc_42640c
cmp al, 01Fh
je short loc_42640c
cmp al, 01Bh
je short loc_42640c
cmp al, 01Ch
jne short loc_426418
loc_42640c:
cmp dword ptr [esi + 041Ch], edi
je near ptr loc_42695c
loc_426418:
mov eax, dword ptr [esi + 014h]
test eax, eax
push ebx
lea ebx, [eax + 030h]
jne short loc_426426
lea ebx, [esi + 4]
loc_426426:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_426433
lea edx, [edi + 4]
loc_426433:
test eax, eax
fld dword ptr [ebx]
fsub dword ptr [edx]
lea edx, [eax + 030h]
fstp dword ptr [esp + 014h]
jne short loc_426445
lea edx, [esi + 4]
loc_426445:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42644f
lea eax, [edi + 4]
loc_42644f:
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
fst dword ptr [esp + 03Ch]
fmul dword ptr [ecx + 014h]
fld dword ptr [esp + 014h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_426959
fld dword ptr [esp + 03Ch]
movsx edx, word ptr [edi + 022h]
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 014h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
lea edx, [esp + 04Ch]
push edx
push ecx
jne short loc_4264b5
fld dword ptr [eax + 010h]
fadd dword ptr ds:[unk_858cc4]
jmp short loc_4264be
loc_4264b5:
fld dword ptr [eax + 4]
fsub dword ptr ds:[unk_858cc4]
loc_4264be:
fld dword ptr [eax]
lea eax, [esp + 048h]
fsub dword ptr ds:[unk_858cc4]
push eax
mov dword ptr [esp + 060h], 0
fstp dword ptr [esp + 058h]
fstp dword ptr [esp + 05Ch]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 064h], ecx
movsx ecx, word ptr [edi + 022h]
mov dword ptr [esp + 068h], edx
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 06Ch], eax
mov eax, dword ptr [edx + 014h]
add esp, 0Ch
lea ecx, [esp + 018h]
fld dword ptr [eax + 0Ch]
push ecx
fadd dword ptr ds:[unk_858cc4]
lea edx, [esp + 044h]
fsub dword ptr [eax]
mov eax, dword ptr [edi + 014h]
push eax
push edx
fsub dword ptr ds:[unk_858cc4]
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
fstp dword ptr [esp + 024h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
fld dword ptr ds:[fZero]
mov edx, dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
mov eax, dword ptr [eax + 8]
fcomp st(1)
mov dword ptr [esp + 058h], ecx
movsx ecx, word ptr [edi + 022h]
mov dword ptr [esp + 060h], eax
mov dword ptr [esp + 05Ch], edx
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fnstsw ax
add esp, 0Ch
test ah, 041h
mov eax, dword ptr [edx + 014h]
lea ecx, [esp + 018h]
push ecx
fld dword ptr [eax + 4]
lea edx, [esp + 044h]
fsub dword ptr ds:[unk_858cc4]
jne short loc_426592
fld dword ptr [eax + 0Ch]
fadd dword ptr ds:[unk_858cc4]
jmp short loc_42659a
loc_426592:
fld dword ptr [eax]
fsub dword ptr ds:[unk_858cc4]
loc_42659a:
mov eax, dword ptr [edi + 014h]
fstp dword ptr [esp + 01Ch]
push eax
fstp dword ptr [esp + 024h]
push edx
fstp dword ptr [esp + 02Ch]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 07Ch], ecx
movsx ecx, word ptr [edi + 022h]
mov dword ptr [esp + 080h], edx
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 084h], eax
mov eax, dword ptr [edx + 014h]
add esp, 0Ch
lea ecx, [esp + 030h]
fld dword ptr [eax + 010h]
push ecx
fadd dword ptr ds:[unk_858cc4]
lea edx, [esp + 044h]
fsub dword ptr [eax + 4]
mov eax, dword ptr [edi + 014h]
push eax
push edx
fsub dword ptr ds:[unk_858cc4]
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 044h], 0
fstp dword ptr [esp + 040h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
fld dword ptr [esp + 048h]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [esi + 014h]
fmul dword ptr [ecx + 4]
mov dword ptr [esp + 02Ch], eax
fld dword ptr [esp + 020h]
mov dword ptr [esp + 028h], edx
fmul dword ptr [ecx]
movsx edx, word ptr [esi + 022h]
add esp, 0Ch
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fld dword ptr ds:[fZero]
fld dword ptr [esp + 03Ch]
fmul dword ptr [ecx + 014h]
fld dword ptr [esp + 014h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp st(1)
fnstsw ax
test ah, 5
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
lea edx, [esp + 030h]
push edx
push ecx
jp short loc_42667f
fld dword ptr [eax + 010h]
fadd dword ptr ds:[unk_858cc4]
jmp short loc_426688
loc_42667f:
fld dword ptr [eax + 4]
fsub dword ptr ds:[unk_858cc4]
loc_426688:
fld dword ptr [eax]
lea eax, [esp + 048h]
fsub dword ptr ds:[unk_858cc4]
push eax
fstp dword ptr [esp + 03Ch]
fstp dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 070h], ecx
movsx ecx, word ptr [esi + 022h]
mov dword ptr [esp + 074h], edx
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 078h], eax
mov eax, dword ptr [edx + 014h]
add esp, 0Ch
lea ecx, [esp + 024h]
fld dword ptr [eax + 0Ch]
push ecx
fadd dword ptr ds:[unk_858cc4]
lea edx, [esp + 044h]
fsub dword ptr [eax]
mov eax, dword ptr [esi + 014h]
push eax
push edx
fsub dword ptr ds:[unk_858cc4]
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
fstp dword ptr [esp + 030h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
fld dword ptr ds:[fZero]
mov edx, dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
mov eax, dword ptr [eax + 8]
fcomp st(1)
mov dword ptr [esp + 03Ch], ecx
movsx ecx, word ptr [esi + 022h]
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fnstsw ax
add esp, 0Ch
test ah, 5
mov eax, dword ptr [edx + 014h]
lea ecx, [esp + 024h]
push ecx
fld dword ptr [eax + 4]
lea edx, [esp + 044h]
fsub dword ptr ds:[unk_858cc4]
jp short loc_426758
fld dword ptr [eax + 0Ch]
fadd dword ptr ds:[unk_858cc4]
jmp short loc_426760
loc_426758:
fld dword ptr [eax]
fsub dword ptr ds:[unk_858cc4]
loc_426760:
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 028h]
push eax
fstp dword ptr [esp + 030h]
push edx
fstp dword ptr [esp + 038h]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 088h], ecx
movsx ecx, word ptr [esi + 022h]
mov dword ptr [esp + 08Ch], edx
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 090h], eax
mov eax, dword ptr [edx + 014h]
add esp, 0Ch
lea ecx, [esp + 040h]
fld dword ptr [eax + 010h]
push ecx
fadd dword ptr ds:[unk_858cc4]
lea edx, [esp + 08Ch]
fsub dword ptr [eax + 4]
mov eax, dword ptr [esi + 014h]
push eax
push edx
fsub dword ptr ds:[unk_858cc4]
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 054h], 0
fstp dword ptr [esp + 050h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], ecx
movsx ecx, word ptr [edi + 022h]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [esi + 022h]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [edx + 014h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [edx + 014h]
fld dword ptr [eax + 0Ch]
add esp, 0Ch
mov byte ptr [esp + 010h], 0
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_42682a
mov byte ptr [esp + 010h], 1
loc_42682a:
fld dword ptr [edi + 048h]
xor ebx, ebx
fld dword ptr [edi + 044h]
mov edi, dword ptr [esp + 0A0h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 014h]
loc_426851:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 048h]
mov ecx, dword ptr [esi + 044h]
push edx
push ebp
push eax
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 090h]
push eax
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 080h]
push edx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 094h]
push ecx
mov ecx, dword ptr [edi]
lea edx, [esp + 074h]
push edx
lea eax, [esp + 084h]
push eax
push ecx
call near ptr sub_421a50
add esp, 034h
test al, al
je short loc_4268cb
fld dword ptr [edi]
inc ebx
fsub dword ptr ds:[unk_858fac]
fcom dword ptr ds:[fZero]
fst dword ptr [edi]
fnstsw ax
test ah, 5
jp short loc_4268c4
fadd dword ptr ds:[_twoPi]
fstp dword ptr [edi]
jmp short loc_4268c6
loc_4268c4:
fstp st(0)
loc_4268c6:
cmp ebx, 8
jl short loc_426851
loc_4268cb:
mov edi, dword ptr [esp + 0A4h]
xor ebx, ebx
loc_4268d4:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 048h]
mov ecx, dword ptr [esi + 044h]
push edx
push ebp
push eax
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 090h]
push eax
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 080h]
push edx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 094h]
push ecx
mov ecx, dword ptr [edi]
lea edx, [esp + 074h]
push edx
lea eax, [esp + 084h]
push eax
push ecx
call near ptr sub_421a50
add esp, 034h
test al, al
je short loc_42695b
fld dword ptr [edi]
inc ebx
fadd dword ptr ds:[unk_858fac]
fcom dword ptr ds:[_twoPi]
fst dword ptr [edi]
fnstsw ax
test ah, 041h
jne short loc_426947
fsub dword ptr ds:[_twoPi]
fstp dword ptr [edi]
jmp short loc_426949
loc_426947:
fstp st(0)
loc_426949:
cmp ebx, 8
jl short loc_4268d4
pop ebx
pop edi
pop esi
pop ebp
add esp, 084h
ret
loc_426959:
fstp st(0)
loc_42695b:
pop ebx
loc_42695c:
pop edi
pop esi
pop ebp
add esp, 084h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
