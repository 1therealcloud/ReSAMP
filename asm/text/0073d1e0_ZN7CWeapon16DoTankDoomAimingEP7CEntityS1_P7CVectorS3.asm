.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision10DistToLineEPK7CVectorS2_S2_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern fZero:byte
extern unk_858b3c:byte
extern unk_858c24:byte
extern unk_872c30:byte
public _ZN7CWeapon16DoTankDoomAimingEP7CEntityS1_P7CVectorS3_
public loc_73d2f5
public loc_73d346
public loc_73d360
public loc_73d383
public loc_73d3a4
public loc_73d3c7
public loc_73d3e8
public loc_73d40b
public loc_73d428
public loc_73d44b
public loc_73d4a0
public loc_73d4c3
public loc_73d503
public loc_73d526
public loc_73d537
public loc_73d54e
public loc_73d571
public loc_73d57e
public loc_73d5ad
public loc_73d5b0
public loc_73d638
public loc_73d63a
public loc_73d648
public loc_73d6a2
public loc_73d6af
public loc_73d6bc
public loc_73d6c8
public loc_73d6cb
public loc_73d6f3
public loc_73d6f6
public loc_73d712
public loc_73d714
.text segment byte public use32 'CODE'
_ZN7CWeapon16DoTankDoomAimingEP7CEntityS1_P7CVectorS3_:
sub esp, 0A0h
push ebp
mov ebp, dword ptr [esp + 0B4h]
fld dword ptr [ebp]
push edi
mov edi, dword ptr [esp + 0B4h]
fsub dword ptr [edi]
push 0
push 0
push 0
fst dword ptr [esp + 02Ch]
mov eax, edi
fld dword ptr [ebp + 4]
mov ecx, dword ptr [eax]
fsub dword ptr [edi + 4]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 068h], ecx
fst dword ptr [esp + 030h]
push 1
fld dword ptr [ebp + 8]
mov dword ptr [esp + 070h], edx
fsub dword ptr [edi + 8]
mov ecx, ebp
mov edx, dword ptr [ecx]
push 0
fst dword ptr [esp + 02Ch]
mov dword ptr [esp + 078h], eax
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [ecx + 4]
fxch st(1)
mov ecx, dword ptr [ecx + 8]
fstp dword ptr [esp + 040h]
mov dword ptr [esp + 064h], edx
fld dword ptr [esp + 02Ch]
lea edx, [esp + 07Ch]
fld st(0)
push edx
fmul st(0), st(1)
push 0Fh
fld st(2)
mov dword ptr [esp + 070h], eax
fmul st(0), st(3)
lea eax, [esp + 030h]
push eax
push 1
faddp st(1), st(0)
push ecx
fld dword ptr [esp + 054h]
mov dword ptr [esp + 080h], ecx
fmul dword ptr [esp + 054h]
mov dword ptr [esp + 08Ch], 0
mov dword ptr [esp + 080h], 0
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp]
push edi
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
fld dword ptr [ebp + 8]
fsub dword ptr [edi + 8]
add esp, 02Ch
fld dword ptr [esp + 028h]
mov dword ptr [esp + 018h], 0461C4000h
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fsqrt
fxch st(1)
fxch st(1)
fdivp st(1), st(0)
xor eax, eax
cmp word ptr [esp + 014h], ax
mov dword ptr [esp + 01Ch], eax
fstp dword ptr [esp + 048h]
jle near ptr loc_73d714
push ebx
push esi
mov esi, dword ptr [esp + 0B4h]
loc_73d2f5:
movsx ebx, ax
mov edx, dword ptr [esp + ebx*4 + 070h]
cmp esi, edx
lea ebx, [esp + ebx*4 + 070h]
mov dword ptr [esp + 018h], ebx
je near ptr loc_73d648
cmp dword ptr [esp + 0B8h], edx
je near ptr loc_73d648
mov al, byte ptr [edx + 036h]
mov cl, al
shr cl, 3
cmp cl, 6
je near ptr loc_73d648
cmp cl, 7
je near ptr loc_73d648
and al, 7
cmp al, 2
jne short loc_73d346
test dword ptr [edx + 040h], 020000000h
jne near ptr loc_73d648
loc_73d346:
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_73d360
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d360:
mov edi, dword ptr [ebx]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov edx, dword ptr [esi + 014h]
mov dword ptr [esp + 048h], edx
jne short loc_73d383
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d383:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [edi + 014h]
mov dword ptr [esp + 044h], ecx
jne short loc_73d3a4
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d3a4:
mov eax, dword ptr [esi + 014h]
mov edi, dword ptr [ebx]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_73d3c7
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d3c7:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov edx, dword ptr [edi + 014h]
mov dword ptr [esp + 010h], edx
jne short loc_73d3e8
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d3e8:
mov edi, dword ptr [ebx]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esp + 040h], ecx
jne short loc_73d40b
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [edi + 014h]
push edx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d40b:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ebp, dword ptr [edi + 014h]
jne short loc_73d428
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d428:
mov ecx, dword ptr [esp + 018h]
mov edi, dword ptr [ecx]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, dword ptr [esi + 014h]
jne short loc_73d44b
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [edi + 014h]
push edx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d44b:
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax + 030h]
mov ecx, dword ptr [esp + 010h]
fsub dword ptr [ecx + 030h]
mov edx, dword ptr [esp + 048h]
fld dword ptr [edx + 030h]
mov eax, dword ptr [esp + 044h]
fsub dword ptr [eax + 030h]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [edi + 014h]
fmulp st(1), st(0)
fld dword ptr [ecx + 034h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fsub dword ptr [ebp + 034h]
fld dword ptr [ebx + 034h]
fsub dword ptr [edx + 034h]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 014h]
jne short loc_73d4a0
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d4a0:
mov ecx, dword ptr [esp + 018h]
mov edi, dword ptr [ecx]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, dword ptr [esi + 014h]
jne short loc_73d4c3
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [edi + 014h]
push edx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d4c3:
fld dword ptr [esp + 014h]
mov eax, dword ptr [edi + 014h]
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 010h]
fadd dword ptr [eax + 038h]
fsubr dword ptr [ebx + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
mov eax, dword ptr [esi + 014h]
jp short loc_73d537
test eax, eax
jne short loc_73d503
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d503:
mov edx, dword ptr [esp + 018h]
mov edi, dword ptr [edx]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, dword ptr [esi + 014h]
jne short loc_73d526
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d526:
mov ecx, dword ptr [edi + 014h]
fld dword ptr [esp + 010h]
fadd dword ptr [ecx + 038h]
fsubr dword ptr [ebx + 038h]
fchs
jmp short loc_73d57e
loc_73d537:
test eax, eax
jne short loc_73d54e
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d54e:
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [eax]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, dword ptr [esi + 014h]
jne short loc_73d571
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d571:
mov edx, dword ptr [edi + 014h]
fld dword ptr [esp + 010h]
fadd dword ptr [edx + 038h]
fsubr dword ptr [ebx + 038h]
loc_73d57e:
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b3c]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_73d63a
mov eax, dword ptr [esp + 018h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_73d5ad
add ecx, 030h
jmp short loc_73d5b0
loc_73d5ad:
lea ecx, [eax + 4]
loc_73d5b0:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 038h], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 03Ch], ecx
mov dword ptr [esp + 03Ch], 0
movsx edx, word ptr [eax + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 024h]
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 05Ch]
mov dword ptr [esp + 050h], edx
push ecx
lea edx, [esp + 06Ch]
push edx
call near ptr _ZN10CCollision10DistToLineEPK7CVectorS2_S2_
add esp, 0Ch
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b3c]
fcompp
fnstsw ax
test ah, 041h
jne short loc_73d63a
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fsqrt
fcom dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_73d638
mov eax, dword ptr [esp + 024h]
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 054h], eax
jmp short loc_73d63a
loc_73d638:
fstp st(0)
loc_73d63a:
mov ebp, dword ptr [esp + 0C0h]
mov edi, dword ptr [esp + 0BCh]
loc_73d648:
mov eax, dword ptr [esp + 024h]
inc eax
cmp ax, word ptr [esp + 01Ch]
mov dword ptr [esp + 024h], eax
jl near ptr loc_73d2f5
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_872c30]
fnstsw ax
test ah, 5
jp near ptr loc_73d712
fld dword ptr [ebp + 4]
movsx ecx, word ptr [esp + 054h]
fsub dword ptr [edi + 4]
mov eax, dword ptr [esp + ecx*4 + 070h]
fld dword ptr [ebp]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fsub dword ptr [edi]
lea ebx, [ecx + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
jne short loc_73d6a2
lea ebx, [eax + 4]
loc_73d6a2:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_73d6af
lea esi, [eax + 4]
loc_73d6af:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_73d6bc
lea edx, [eax + 4]
loc_73d6bc:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_73d6c8
add ecx, 030h
jmp short loc_73d6cb
loc_73d6c8:
lea ecx, [eax + 4]
loc_73d6cb:
fld dword ptr [ecx + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fsub dword ptr [edi + 4]
fld dword ptr [edx + 4]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
fld dword ptr [esi]
fsub dword ptr [edi]
fld dword ptr [ebx]
fsub dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
je short loc_73d6f3
lea eax, [ecx + 030h]
jmp short loc_73d6f6
loc_73d6f3:
add eax, 4
loc_73d6f6:
fld dword ptr [eax + 8]
fadd dword ptr ds:[unk_858c24]
fsub dword ptr [edi + 8]
fxch st(2)
fdiv st(0), st(1)
fmulp st(2), st(0)
fxch st(1)
fadd dword ptr [edi + 8]
fstp dword ptr [ebp + 8]
fstp st(0)
loc_73d712:
pop esi
pop ebx
loc_73d714:
pop edi
pop ebp
add esp, 0A0h
ret
db 090h,090h,090h
.text ends
end
