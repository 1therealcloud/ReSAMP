.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK7CEntity14GetBoundCentreEv:near
extern fZero:byte
extern unk_858c24:byte
extern unk_858cb0:byte
extern unk_859ad8:byte
public _sub_453370
public loc_4533db
public loc_4533fc
public loc_45341d
public loc_45343d
public loc_45345e
public loc_453486
public loc_453590
public loc_4535a0
public loc_4535df
public loc_453613
public loc_453615
public loc_453617
public loc_45363a
public loc_45363b
.text segment byte public use32 'CODE'
_sub_453370:
sub esp, 03Ch
push esi
mov esi, dword ptr [esp + 044h]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jne near ptr loc_45363b
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 010h]
fadd dword ptr ds:[unk_858c24]
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 4]
mov ecx, esi
fsub dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 018h]
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 0Ch]
mov eax, dword ptr [esi + 014h]
test eax, eax
fadd dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 010h]
jne short loc_4533db
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_4533db:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov edx, dword ptr [eax + 010h]
mov dword ptr [esp + 028h], edx
jne short loc_4533fc
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_4533fc:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [eax + 014h]
mov dword ptr [esp + 02Ch], ecx
jne short loc_45341d
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_45341d:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
jne short loc_45343d
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_45343d:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
jne short loc_45345e
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_45345e:
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
mov edi, dword ptr [esp + 050h]
fld dword ptr [edi]
fsub dword ptr [eax + 030h]
fstp dword ptr [esp + 0Ch]
jne short loc_453486
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_453486:
movsx edx, word ptr [esi + 022h]
fld dword ptr [edi + 4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [ecx + 034h]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 024h]
lea eax, [esp + 038h]
push eax
fstp dword ptr [esp + 014h]
mov ecx, esi
mov dword ptr [esp + 04Ch], edx
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [esp + 048h]
fadd dword ptr [eax]
fcomp dword ptr [edi]
fnstsw ax
test ah, 5
jnp near ptr loc_45363a
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov ecx, dword ptr [eax + 024h]
lea edx, [esp + 038h]
mov dword ptr [esp + 048h], ecx
push edx
mov ecx, esi
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [esp + 048h]
fadd dword ptr [eax + 4]
fcomp dword ptr [edi + 4]
fnstsw ax
test ah, 5
jnp near ptr loc_45363a
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + 024h]
lea ecx, [esp + 038h]
push ecx
mov ecx, esi
mov dword ptr [esp + 04Ch], eax
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [eax]
fsub dword ptr [esp + 048h]
fld dword ptr [edi]
fadd dword ptr ds:[unk_859ad8]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_45363a
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 024h]
lea eax, [esp + 038h]
push eax
mov ecx, esi
mov dword ptr [esp + 04Ch], edx
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [eax + 4]
fsub dword ptr [esp + 048h]
fld dword ptr [edi + 4]
fadd dword ptr ds:[unk_859ad8]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_45363a
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 8], 0
mov edi, 028h
jmp short loc_453590
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_453590:
mov dword ptr [esp + 048h], 0
mov esi, 028h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4535a0:
mov dl, byte ptr [ecx]
test dl, dl
jne short loc_453617
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858cb0]
fadd dword ptr [esp + 0Ch]
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858cb0]
fadd dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
fmul st(0), st(1)
fld st(2)
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4535df
fchs
loc_4535df:
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_453613
fmul dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_453615
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_453617
or dl, 1
mov byte ptr [ecx], dl
jmp short loc_453617
loc_453613:
fstp st(0)
loc_453615:
fstp st(0)
loc_453617:
mov eax, dword ptr [esp + 048h]
inc eax
add ecx, 010h
dec esi
mov dword ptr [esp + 048h], eax
jne near ptr loc_4535a0
mov edx, dword ptr [esp + 8]
inc edx
dec edi
mov dword ptr [esp + 8], edx
jne near ptr loc_453590
loc_45363a:
pop edi
loc_45363b:
pop esi
add esp, 03Ch
ret
.text ends
end
