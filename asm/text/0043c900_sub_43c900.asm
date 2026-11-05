.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_43c660:near
extern sub_43c880:near
extern unk_858c80:byte
extern unk_858cdc:byte
public sub_43c900
public loc_43c91e
public loc_43c937
public loc_43c98e
public loc_43c9ad
public loc_43c9e2
public loc_43ca01
public loc_43ca3e
public loc_43ca42
public loc_43ca5b
public loc_43cadc
public loc_43cc6f
public loc_43ccc2
public loc_43cdf5
public loc_43cdfb
.text segment byte public use32 'CODE'
sub_43c900:
fld dword ptr [esp + 014h]
sub esp, 034h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_43c91e
mov dword ptr [esp + 048h], 0
jmp short loc_43c937
loc_43c91e:
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_43c937
mov dword ptr [esp + 048h], 03F800000h
loc_43c937:
push ebx
mov ebx, dword ptr [esp + 040h]
push ebp
mov ebp, dword ptr [esp + 040h]
push esi
mov esi, dword ptr [esp + 050h]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push edi
mov edi, dword ptr [esp + 050h]
mov edx, dword ptr [edi + 4]
push eax
mov eax, dword ptr [edi]
push ecx
push edx
push eax
push ebx
push ebp
call near ptr sub_43c660
fstp dword ptr [esp + 06Ch]
fld dword ptr [esi + 4]
add esp, 018h
fld dword ptr [esi]
fld st(1)
fmul dword ptr [edi]
fld st(1)
fmul dword ptr [edi + 4]
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_43c98e
mov dword ptr [esp + 050h], 0BF800000h
jmp short loc_43c9ad
loc_43c98e:
fld dword ptr [ebp]
fsub dword ptr [ebx]
fmul st(0), st(3)
fld dword ptr [ebp + 4]
fsub dword ptr [ebx + 4]
fmul st(0), st(3)
fsubp st(1), st(0)
fld dword ptr ds:[fMinusOne]
fdiv st(0), st(2)
fmulp st(1), st(0)
fstp dword ptr [esp + 050h]
loc_43c9ad:
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [edi + 4]
fld dword ptr [edi]
fld st(1)
fmul dword ptr [esi]
fchs
fld st(1)
fmul dword ptr [esi + 4]
fchs
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_43c9e2
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr ds:[fMinusOne]
jmp short loc_43ca01
loc_43c9e2:
fld dword ptr [ebx]
fsub dword ptr [ebp]
fmulp st(3), st(0)
fld dword ptr [ebx + 4]
fsub dword ptr [ebp + 4]
fmul st(0), st(2)
fsubp st(3), st(0)
fld dword ptr ds:[fMinusOne]
fdiv st(0), st(1)
fmulp st(3), st(0)
fstp st(0)
fstp st(0)
loc_43ca01:
fld dword ptr [esp + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_43ccc2
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_43ccc2
fld dword ptr [esp + 050h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_43ca3e
mov ecx, dword ptr [esp + 050h]
mov dword ptr [esp + 054h], ecx
jmp short loc_43ca42
loc_43ca3e:
fst dword ptr [esp + 054h]
loc_43ca42:
fld dword ptr ds:[unk_858c80]
fcomp dword ptr [esp + 054h]
fnstsw ax
test ah, 5
jp short loc_43ca5b
mov dword ptr [esp + 054h], 040A00000h
loc_43ca5b:
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 054h]
fstp dword ptr [esp + 050h]
fsub dword ptr [esp + 054h]
fld dword ptr [esp + 054h]
db 0DCh,0C0h ; fadd st(0), st(0)
fst dword ptr [esp + 048h]
fadd st(0), st(1)
fadd dword ptr [esp + 050h]
fst dword ptr [esp + 010h]
fmul dword ptr [esp + 058h]
fst dword ptr [esp + 04Ch]
fcomp dword ptr [esp + 050h]
fnstsw ax
test ah, 5
jp short loc_43cadc
fld dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 060h]
fmul dword ptr [edi]
fld dword ptr [esp + 04Ch]
fmul dword ptr [edi + 4]
fld dword ptr [esp + 04Ch]
fmul dword ptr [edi + 8]
fstp dword ptr [esp + 034h]
fxch st(1)
fadd dword ptr [ebp]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
fadd dword ptr [ebp + 4]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 018h]
fadd dword ptr [ebp + 8]
mov dword ptr [edx], eax
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
jmp near ptr loc_43cdf5
loc_43cadc:
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 050h]
fcomp dword ptr [esp + 04Ch]
fld dword ptr [esp + 04Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_43cc6f
fsub dword ptr [esp + 050h]
fdiv dword ptr [esp + 048h]
fld dword ptr [esp + 050h]
fmul dword ptr [edi]
fld dword ptr [esp + 050h]
fmul dword ptr [edi + 4]
fld dword ptr [esp + 050h]
fmul dword ptr [edi + 8]
fstp dword ptr [esp + 034h]
fxch st(1)
fadd dword ptr [ebp]
fstp dword ptr [esp + 038h]
fadd dword ptr [ebp + 4]
fld dword ptr [esp + 034h]
fadd dword ptr [ebp + 8]
fld st(3)
fmul dword ptr [esi]
fld st(4)
fmul dword ptr [esi + 4]
fld st(5)
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 034h]
fld dword ptr [ebx]
fsub st(0), st(2)
fstp dword ptr [esp + 014h]
fld dword ptr [ebx + 4]
fsub st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fld dword ptr [ebx + 8]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 01Ch]
fld st(2)
fmul dword ptr [edi]
fld st(3)
fmul dword ptr [edi + 4]
fld st(4)
fmul dword ptr [edi + 8]
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr [esp + 054h]
fstp dword ptr [esp + 020h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 054h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 02Ch]
fadd st(0), st(2)
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fld st(0)
fld st(0)
fmul dword ptr [esi]
fld st(1)
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 024h]
fxch st(1)
fmul dword ptr [esi + 8]
mov ecx, dword ptr [esp + 060h]
fstp dword ptr [esp + 028h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 054h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fsub st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fxch st(1)
fmul st(0), st(1)
fxch st(1)
fstp st(0)
fld dword ptr [esp + 020h]
fmul st(0), st(2)
fld dword ptr [esp + 024h]
fmul st(0), st(3)
fld dword ptr [esp + 028h]
fmul st(0), st(4)
fstp dword ptr [esp + 040h]
fxch st(1)
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx], edx
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 040h]
mov eax, dword ptr [esp + 024h]
fadd st(0), st(1)
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
fstp st(0)
mov dword ptr [ecx + 8], edx
fstp st(0)
jmp near ptr loc_43cdfb
loc_43cc6f:
fsub dword ptr [esp + 010h]
mov eax, dword ptr [esp + 060h]
fld st(0)
fmul dword ptr [esi]
fld st(1)
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 034h]
fadd dword ptr [ebx]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fadd dword ptr [ebx + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
mov edx, dword ptr [esp + 024h]
fadd dword ptr [ebx + 8]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
jmp near ptr loc_43cdfb
loc_43ccc2:
fstp st(0)
mov eax, dword ptr [esp + 054h]
fld dword ptr [ebp]
lea edx, [esp + 054h]
fsub dword ptr [ebx]
push edx
fld dword ptr [ebp + 4]
push eax
fsub dword ptr [ebx + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fstp dword ptr [esp + 050h]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 05Ch]
fdivr dword ptr [esp + 050h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 058h]
push ecx
push ecx
fstp dword ptr [esp]
call near ptr sub_43c880
fld st(0)
fmul dword ptr [edi]
add esp, 010h
fld st(1)
fmul dword ptr [edi + 4]
fld st(2)
fmul dword ptr [edi + 8]
fstp dword ptr [esp + 040h]
fxch st(1)
fadd dword ptr [ebp]
fstp dword ptr [esp + 014h]
fadd dword ptr [ebp + 4]
fld dword ptr [esp + 040h]
fadd dword ptr [ebp + 8]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fsub dword ptr [esp + 048h]
fld st(0)
fmul dword ptr [esi]
fld st(1)
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 034h]
fadd dword ptr [ebx]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fadd dword ptr [ebx + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
fadd dword ptr [ebx + 8]
fstp dword ptr [esp + 028h]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 054h]
fst dword ptr [esp + 050h]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 060h]
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 050h]
mov dword ptr [esp + 050h], 0
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 054h]
fstp dword ptr [esp + 034h]
fxch st(1)
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [edx], eax
fadd st(0), st(2)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 024h]
fadd st(0), st(1)
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
fstp st(0)
fstp st(0)
fld dword ptr ds:[fZero]
loc_43cdf5:
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
loc_43cdfb:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 064h]
fsub dword ptr [esp + 058h]
fld dword ptr [esp + 048h]
fadd st(0), st(2)
fadd dword ptr [esp + 050h]
fild dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858cdc]
fld dword ptr [esp + 058h]
fmul dword ptr [esi]
fld st(3)
fmul dword ptr [edi]
faddp st(1), st(0)
fmul st(0), st(2)
fdiv st(0), st(1)
fstp dword ptr [eax]
fld dword ptr [esp + 058h]
fmul dword ptr [esi + 4]
fxch st(3)
fmul dword ptr [edi + 4]
pop edi
pop esi
pop ebp
faddp st(3), st(0)
mov dword ptr [eax + 8], 0
fxch st(2)
pop ebx
fmul st(0), st(1)
fdiv st(0), st(2)
fstp dword ptr [eax + 4]
fstp st(1)
fstp st(0)
fstp st(0)
add esp, 034h
ret
db 090h,090h,090h,090h,090h
.text ends
end
