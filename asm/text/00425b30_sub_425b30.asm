.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fOne:byte
extern fZero:byte
public sub_425b30
public loc_425b47
public loc_425b58
public loc_425b6a
public loc_425b74
public loc_425c00
public loc_425c36
public loc_425c60
public loc_425c64
public loc_425ce6
public loc_425cfb
public loc_425d50
public loc_425d6b
public loc_425d79
public loc_425d8e
public loc_425daf
public loc_425e41
public loc_425e4e
public loc_425eb3
public loc_425ec6
public loc_425ece
public loc_425ef1
public loc_425f16
public loc_425f18
public loc_425f2b
public loc_425f5a
.text segment byte public use32 'CODE'
sub_425b30:
sub esp, 03Ch
push ebx
push esi
push edi
mov edi, dword ptr [esp + 04Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_425b47
lea ebx, [edi + 4]
loc_425b47:
mov edx, dword ptr [esp + 050h]
mov esi, dword ptr [edx + 014h]
test esi, esi
lea ecx, [esi + 030h]
jne short loc_425b58
lea ecx, [edx + 4]
loc_425b58:
test eax, eax
fld dword ptr [ebx]
fsub dword ptr [ecx]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 02Ch]
jne short loc_425b6a
lea ecx, [edi + 4]
loc_425b6a:
test esi, esi
lea eax, [esi + 030h]
jne short loc_425b74
lea eax, [edx + 4]
loc_425b74:
fld dword ptr [ecx + 4]
mov esi, dword ptr [esp + 060h]
fsub dword ptr [eax + 4]
movsx eax, word ptr [edx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax + 010h]
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [eax + 0Ch]
fld dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], edx
movsx edx, word ptr [edi + 022h]
fchs
fstp dword ptr [esp + 020h]
fld dword ptr ds:[fOne]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fld dword ptr [esp + 054h]
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 010h]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [esp + 028h], edx
xor edx, edx
fmul dword ptr [ecx + 4]
mov edi, 2
fld dword ptr [esp + 058h]
fmul dword ptr [ecx]
fsubp st(1), st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 054h]
fmul dword ptr [ecx]
fld dword ptr [esp + 058h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 038h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_425c00:
mov eax, edx
sub eax, 0
je short loc_425c36
dec eax
jne short loc_425c64
fld dword ptr [esp + 024h]
fmul dword ptr [esi]
fadd dword ptr [esp + 02Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esi + 4]
fsubp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esi]
fld dword ptr [esp + 024h]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fadd dword ptr [esp + 030h]
jmp short loc_425c60
loc_425c36:
fld dword ptr [esp + 024h]
fmul dword ptr [esi]
fld dword ptr [esp + 028h]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 024h]
fmul dword ptr [esi + 4]
fadd dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fmul dword ptr [esi]
fsubp st(1), st(0)
loc_425c60:
fstp dword ptr [esp + 040h]
loc_425c64:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 034h]
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 04Ch], eax
fmul dword ptr [ecx + 4]
mov dword ptr [esp + 010h], 0
fld dword ptr [esp + 040h]
fmul dword ptr [ecx]
fsubp st(1), st(0)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 050h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_425cfb
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_425ce6
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 04Ch]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 0Ch]
fmul st(0), st(1)
fchs
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_425d6b
fst dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fmulp st(2), st(0)
fxch st(1)
fsubr st(0), st(1)
jmp short loc_425d50
loc_425ce6:
fstp st(0)
mov dword ptr [esp + 010h], 03F800000h
fld dword ptr ds:[fOne]
jmp near ptr loc_425daf
loc_425cfb:
fld dword ptr [esp + 0Ch]
fchs
fcomp dword ptr [esp + 050h]
fld dword ptr [esp + 04Ch]
fnstsw ax
fcomp dword ptr ds:[fZero]
test ah, 041h
fnstsw ax
jne short loc_425d79
test ah, 041h
jne short loc_425ce6
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 04Ch]
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 0Ch]
fmul st(0), st(1)
fchs
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_425d6b
fst dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fmulp st(2), st(0)
fxch st(1)
fadd st(0), st(1)
loc_425d50:
fst dword ptr [esp + 050h]
fstp st(1)
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_425daf
fstp st(0)
fld dword ptr [esp + 050h]
jmp short loc_425daf
loc_425d6b:
fstp st(0)
mov dword ptr [esp + 010h], 03F800000h
fstp st(0)
jmp short loc_425daf
loc_425d79:
test ah, 041h
jne short loc_425d8e
fstp st(0)
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 050h]
fdiv dword ptr [esp + 04Ch]
jmp short loc_425daf
loc_425d8e:
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_425daf
fstp st(0)
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 0Ch]
fdiv dword ptr [esp + 04Ch]
fchs
loc_425daf:
fld dword ptr ds:[fZero]
mov eax, dword ptr [esp + 038h]
fld dword ptr [esp + 040h]
mov dword ptr [esp + 04Ch], eax
fmul dword ptr [ecx + 4]
mov dword ptr [esp + 014h], 03F800000h
fld dword ptr [esp + 03Ch]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 050h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_425e4e
fstp st(0)
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_425e41
fdiv dword ptr [esp + 04Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
fchs
fst dword ptr [esp + 050h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_425ec6
fld dword ptr [esp + 050h]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
fsubr dword ptr [esp + 050h]
jmp short loc_425eb3
loc_425e41:
mov dword ptr [esp + 014h], 03F800000h
jmp near ptr loc_425f18
loc_425e4e:
fld dword ptr [esp + 020h]
fchs
fcomp dword ptr [esp + 050h]
fnstsw ax
test ah, 041h
jne short loc_425ece
fstp st(0)
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_425e41
fdiv dword ptr [esp + 04Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 020h]
fmul dword ptr [esp + 018h]
fchs
fst dword ptr [esp + 050h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_425ec6
fld dword ptr [esp + 050h]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
fadd dword ptr [esp + 050h]
loc_425eb3:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_425f16
fstp dword ptr [esp + 014h]
jmp short loc_425f18
loc_425ec6:
fld dword ptr ds:[fOne]
jmp short loc_425f18
loc_425ece:
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_425ef1
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 050h]
fdiv dword ptr [esp + 04Ch]
fstp dword ptr [esp + 014h]
jmp short loc_425f18
loc_425ef1:
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_425f18
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 020h]
fdiv dword ptr [esp + 04Ch]
fchs
fstp dword ptr [esp + 014h]
jmp short loc_425f18
loc_425f16:
fstp st(0)
loc_425f18:
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_425f2b
fstp st(0)
fld dword ptr [esp + 010h]
loc_425f2b:
fst dword ptr [esp + 050h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_425f5a
fld dword ptr [esp + 050h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_425f5a
fcom dword ptr [esp + 050h]
fnstsw ax
test ah, 5
jnp short loc_425f5a
fstp st(0)
fld dword ptr [esp + 050h]
loc_425f5a:
inc edx
dec edi
jne near ptr loc_425c00
pop edi
pop esi
pop ebx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
