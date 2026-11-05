.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_43c660:near
extern unk_858c80:byte
public sub_43c710
public loc_43c763
public loc_43c785
public loc_43c7a6
public loc_43c7c8
public loc_43c803
public loc_43c807
public loc_43c81e
public loc_43c83f
.text segment byte public use32 'CODE'
sub_43c710:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esp + 018h]
push ecx
push edx
push eax
push esi
push edi
call near ptr sub_43c660
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 038h]
add esp, 018h
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 01Ch]
fld st(1)
fsub st(0), st(1)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_43c763
mov dword ptr [esp + 020h], 0BF800000h
jmp short loc_43c785
loc_43c763:
fld dword ptr [edi]
fsub dword ptr [esi]
fmul dword ptr [esp + 020h]
fld dword ptr [edi + 4]
fsub dword ptr [esi + 4]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fld dword ptr ds:[fMinusOne]
fdiv st(0), st(2)
fmulp st(1), st(0)
fstp dword ptr [esp + 020h]
loc_43c785:
fstp st(0)
fchs
fxch st(1)
fchs
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_43c7a6
mov dword ptr [esp + 01Ch], 0BF800000h
jmp short loc_43c7c8
loc_43c7a6:
fld dword ptr [esi]
fsub dword ptr [edi]
fmul dword ptr [esp + 018h]
fld dword ptr [esi + 4]
fsub dword ptr [edi + 4]
fmul dword ptr [esp + 014h]
fsubp st(1), st(0)
fld dword ptr ds:[fMinusOne]
fdiv st(0), st(2)
fmulp st(1), st(0)
fstp dword ptr [esp + 01Ch]
loc_43c7c8:
fstp st(0)
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_43c83f
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_43c83f
fstp st(0)
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_43c803
fld dword ptr [esp + 020h]
jmp short loc_43c807
loc_43c803:
fld dword ptr [esp + 01Ch]
loc_43c807:
fld dword ptr ds:[unk_858c80]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_43c81e
fstp st(0)
fld dword ptr ds:[unk_858c80]
loc_43c81e:
fld dword ptr [esp + 020h]
pop edi
fsub st(0), st(1)
pop esi
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fsub st(0), st(1)
fstp dword ptr [esp + 018h]
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
ret
loc_43c83f:
fld dword ptr [edi]
mov dword ptr [esp + 020h], 0
fsub dword ptr [esi]
mov dword ptr [esp + 018h], 0
fld dword ptr [edi + 4]
pop edi
fsub dword ptr [esi + 4]
pop esi
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp st(1)
fadd dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
ret
.text ends
end
