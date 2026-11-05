.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_427fe0:near
extern sub_4325c0:near
extern unk_85862c:byte
extern unk_858b1c:byte
extern unk_858b34:byte
extern unk_858b3c:byte
extern unk_858b48:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858fd8:byte
extern unk_858fe8:byte
extern unk_859000:byte
extern unk_85901c:byte
extern unk_859024:byte
extern unk_859028:byte
public sub_4336d0
public loc_433780
public loc_43378a
public loc_4337c3
public loc_433821
public loc_433838
public loc_433850
public loc_433869
public loc_433871
public loc_433873
public loc_433893
public loc_433895
public loc_4338a8
public loc_4338aa
public loc_4338be
public loc_4338f3
public loc_43391c
public loc_43392d
public loc_4339c6
public loc_4339ce
public loc_4339d6
public loc_4339de
public loc_4339e6
public loc_4339e8
public loc_433a20
public loc_433a26
public loc_433a2e
public loc_433a36
public loc_433a57
public loc_433a95
public loc_433aa5
public loc_433aad
public loc_433b35
public loc_433b4b
public loc_433b67
public loc_433b8e
.text segment byte public use32 'CODE'
sub_4336d0:
sub esp, 024h
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 034h]
push ebx
mov ebx, dword ptr [esp + 030h]
push esi
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [ebx + 014h]
lea edx, [esp + 014h]
push edx
push eax
lea eax, [esp + 028h]
push eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], 0
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [ebx + 044h]
fld dword ptr [ebx + 048h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
fxch st(1)
mov eax, dword ptr [eax + 8]
mov esi, dword ptr [esp + 03Ch]
mov dword ptr [esp + 014h], ecx
fadd dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 058h]
mov dword ptr [esp + 018h], edx
fstp dword ptr [esp + 014h]
mov byte ptr [ecx], 0
mov ecx, dword ptr [esi + 014h]
fadd dword ptr [esp + 018h]
mov edx, dword ptr [ecx + 014h]
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 01Ch], eax
fstp dword ptr [esp + 018h]
add esp, 0Ch
fld dword ptr [ecx + 010h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 03Ch]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_433780
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 034h]
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
jmp short loc_43378a
loc_433780:
fstp st(0)
mov dword ptr [esp + 034h], 03F800000h
loc_43378a:
mov eax, dword ptr [ebx + 014h]
fstp st(0)
fld dword ptr [eax + 010h]
add eax, 010h
test ecx, ecx
fmul dword ptr ds:[unk_858b3c]
fld dword ptr [eax + 4]
lea edx, [ecx + 030h]
fmul dword ptr ds:[unk_858b3c]
fxch st(1)
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 014h]
fadd dword ptr [esp + 0Ch]
jne near ptr loc_433869
lea edx, [esi + 4]
lea eax, [esi + 4]
loc_4337c3:
fsub dword ptr [edx + 4]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esp + 044h]
fstp dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 03Ch]
push eax
push ecx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 048h]
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 05Ch]
push 03F800000h
push edx
push eax
push 0
push esi
call near ptr sub_4325c0
fsub dword ptr [esp + 05Ch]
add esp, 024h
fcom dword ptr ds:[_minusPi]
fst dword ptr [esp + 038h]
fnstsw ax
test ah, 5
jp short loc_433838
loc_433821:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_433821
fst dword ptr [esp + 038h]
loc_433838:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_433871
jmp short loc_433850
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_433850:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_433850
fstp dword ptr [esp + 038h]
jmp short loc_433873
loc_433869:
lea eax, [ecx + 030h]
jmp near ptr loc_4337c3
loc_433871:
fstp st(0)
loc_433873:
push esi
call near ptr sub_427fe0
fld st(0)
fchs
add esp, 4
fld dword ptr [esp + 038h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_433893
fstp dword ptr [esp + 038h]
jmp short loc_433895
loc_433893:
fstp st(0)
loc_433895:
fld dword ptr [esp + 038h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4338a8
fstp dword ptr [esp + 038h]
jmp short loc_4338aa
loc_4338a8:
fstp st(0)
loc_4338aa:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_4339c6
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_4338be:
fld dword ptr [esp + 0Ch]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 010h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esi + 014h]
fstp st(0)
add esp, 8
test eax, eax
lea edx, [eax + 030h]
jne near ptr loc_4339ce
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_4338f3:
test eax, eax
fld dword ptr [esp + 0Ch]
fsub dword ptr [ecx + 4]
push edi
lea edi, [eax + 030h]
fmul dword ptr [esp + 040h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [edx]
fmul dword ptr [esp + 038h]
faddp st(1), st(0)
jne near ptr loc_4339d6
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_43391c:
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_4339de
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_43392d:
fld dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 010h]
fsub dword ptr [ecx + 4]
fmulp st(1), st(0)
fld dword ptr [esp + 0Ch]
fsub dword ptr [edi]
pop edi
fld dword ptr [esp + 8]
fsub dword ptr [edx]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 034h]
fld st(1)
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne near ptr loc_433a57
fld dword ptr [ebx + 04Ch]
fld dword ptr [ebx + 048h]
fld dword ptr [ebx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 03Ch]
fcomp dword ptr ds:[unk_858b48]
fnstsw ax
test ah, 5
jp near ptr loc_433a2e
fsub dword ptr ds:[unk_858b8c]
fsub dword ptr ds:[unk_858b1c]
fld dword ptr ds:[unk_858b90]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4339e6
fld dword ptr ds:[unk_858b90]
jmp short loc_4339e8
loc_4339c6:
add eax, 030h
jmp near ptr loc_4338be
loc_4339ce:
lea ecx, [eax + 030h]
jmp near ptr loc_4338f3
loc_4339d6:
lea edx, [eax + 030h]
jmp near ptr loc_43391c
loc_4339de:
add eax, 030h
jmp near ptr loc_43392d
loc_4339e6:
fld st(0)
loc_4339e8:
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859028]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 03Ch]
fadd st(0), st(1)
fcomp dword ptr [esp + 034h]
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_433a26
fld dword ptr ds:[unk_858b90]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_433a20
fstp st(0)
fld dword ptr ds:[unk_858b90]
loc_433a20:
fadd dword ptr [esp + 03Ch]
jmp short loc_433a36
loc_433a26:
fstp st(0)
fld dword ptr [esp + 034h]
jmp short loc_433a36
loc_433a2e:
fstp st(0)
fld dword ptr ds:[unk_858fd8]
loc_433a36:
fld dword ptr [esp + 03Ch]
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 03Ch]
fcom dword ptr [esp + 03Ch]
fnstsw ax
test ah, 5
jnp short loc_433aad
fstp st(0)
fld dword ptr [esp + 03Ch]
jmp short loc_433aad
loc_433a57:
fcomp dword ptr ds:[unk_858b48]
fnstsw ax
test ah, 5
jp short loc_433aa5
fcomp dword ptr ds:[unk_859024]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 044h]
mov dword ptr [ecx], 0
mov dword ptr [edx], 0
fnstsw ax
test ah, 5
jp short loc_433a95
mov eax, dword ptr [esp + 048h]
pop esi
mov dword ptr [eax], 03F800000h
pop ebx
add esp, 024h
ret
loc_433a95:
mov ecx, dword ptr [esp + 048h]
pop esi
mov dword ptr [ecx], 03DCCCCCDh
pop ebx
add esp, 024h
ret
loc_433aa5:
fstp st(0)
fld dword ptr ds:[unk_859000]
loc_433aad:
add esi, 044h
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
mov dword ptr [esp + 010h], ecx
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 0Ch], eax
fld dword ptr [esp + 0Ch]
mov dword ptr [esp + 8], edx
fmul dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [ecx], 0
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 03Ch]
fsub dword ptr [esp + 03Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_433b67
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_433b4b
fmul dword ptr ds:[unk_858b1c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_433b35
fstp st(0)
fld dword ptr ds:[fOne]
loc_433b35:
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 040h]
fstp dword ptr [edx]
fld dword ptr [esp + 038h]
pop esi
fstp dword ptr [eax]
pop ebx
add esp, 024h
ret
loc_433b4b:
mov eax, dword ptr [esp + 044h]
fstp st(0)
fld dword ptr [esp + 038h]
mov dword ptr [eax], 03F800000h
mov eax, dword ptr [esp + 040h]
pop esi
fstp dword ptr [eax]
pop ebx
add esp, 024h
ret
loc_433b67:
fmul dword ptr ds:[unk_85901c]
mov edx, dword ptr [esp + 044h]
fld dword ptr ds:[unk_858b8c]
mov dword ptr [edx], 0
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_433b8e
fstp st(0)
fld dword ptr ds:[unk_858b8c]
loc_433b8e:
mov eax, dword ptr [esp + 040h]
fstp dword ptr [ecx]
fld dword ptr [esp + 038h]
pop esi
fstp dword ptr [eax]
pop ebx
add esp, 024h
ret
.text ends
end
