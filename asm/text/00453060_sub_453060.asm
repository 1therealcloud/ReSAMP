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
public _sub_453060
public loc_4530bf
public loc_4530e0
public loc_453101
public loc_453121
public loc_453142
public loc_453169
public loc_453270
public loc_453280
public loc_4532bf
public loc_4532f3
public loc_4532f5
public loc_4532f7
public loc_45331a
.text segment byte public use32 'CODE'
_sub_453060:
sub esp, 038h
push esi
mov esi, dword ptr [esp + 040h]
push edi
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
jne short loc_4530bf
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_4530bf:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [eax + 010h]
mov dword ptr [esp + 028h], ecx
jne short loc_4530e0
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_4530e0:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [eax + 014h]
mov dword ptr [esp + 02Ch], ecx
jne short loc_453101
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_453101:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
jne short loc_453121
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_453121:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
jne short loc_453142
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_453142:
mov edi, dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 014h]
fld dword ptr [edi]
test eax, eax
fsub dword ptr [eax + 030h]
fstp dword ptr [esp + 8]
jne short loc_453169
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_453169:
movsx edx, word ptr [esi + 022h]
fld dword ptr [edi + 4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [ecx + 034h]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 024h]
lea eax, [esp + 034h]
push eax
fstp dword ptr [esp + 010h]
mov ecx, esi
mov dword ptr [esp + 048h], edx
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [esp + 044h]
fadd dword ptr [eax]
fcomp dword ptr [edi]
fnstsw ax
test ah, 5
jnp near ptr loc_45331a
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov ecx, dword ptr [eax + 024h]
lea edx, [esp + 034h]
mov dword ptr [esp + 044h], ecx
push edx
mov ecx, esi
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [esp + 044h]
fadd dword ptr [eax + 4]
fcomp dword ptr [edi + 4]
fnstsw ax
test ah, 5
jnp near ptr loc_45331a
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + 024h]
lea ecx, [esp + 034h]
push ecx
mov ecx, esi
mov dword ptr [esp + 048h], eax
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [eax]
fsub dword ptr [esp + 044h]
fld dword ptr [edi]
fadd dword ptr ds:[unk_859ad8]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_45331a
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 024h]
lea eax, [esp + 034h]
push eax
mov ecx, esi
mov dword ptr [esp + 048h], edx
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [eax + 4]
fsub dword ptr [esp + 044h]
fld dword ptr [edi + 4]
fadd dword ptr ds:[unk_859ad8]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_45331a
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 04Ch], 0
mov edi, 028h
jmp short loc_453270
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_453270:
mov dword ptr [esp + 044h], 0
mov esi, 028h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_453280:
mov dl, byte ptr [ecx]
test dl, dl
jne short loc_4532f7
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858cb0]
fadd dword ptr [esp + 8]
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858cb0]
fadd dword ptr [esp + 0Ch]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fld st(2)
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4532bf
fchs
loc_4532bf:
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_4532f3
fmul dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_4532f5
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_4532f7
or dl, 1
mov byte ptr [ecx], dl
jmp short loc_4532f7
loc_4532f3:
fstp st(0)
loc_4532f5:
fstp st(0)
loc_4532f7:
mov eax, dword ptr [esp + 044h]
inc eax
add ecx, 010h
dec esi
mov dword ptr [esp + 044h], eax
jne near ptr loc_453280
mov edx, dword ptr [esp + 04Ch]
inc edx
dec edi
mov dword ptr [esp + 04Ch], edx
jne near ptr loc_453270
loc_45331a:
pop edi
pop esi
add esp, 038h
ret
.text ends
end
