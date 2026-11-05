.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_4224e0:near
extern sub_427fe0:near
extern sub_4325c0:near
extern unk_858b1c:byte
extern unk_858b34:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858cb0:byte
extern unk_858fe8:byte
extern unk_85901c:byte
public sub_433280
public loc_4332d2
public loc_4332dc
public loc_4332eb
public loc_433333
public loc_433352
public loc_433357
public loc_43335b
public loc_433370
public loc_433387
public loc_4333a0
public loc_4333b7
public loc_4333f4
public loc_433406
public loc_433408
public loc_433428
public loc_43342a
public loc_43343d
public loc_43343f
public loc_433453
public loc_43352b
public loc_433533
public loc_43353b
public loc_433545
public loc_433588
public loc_4335af
public loc_4335c1
public loc_4335c3
.text segment byte public use32 'CODE'
sub_433280:
sub esp, 010h
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 038h]
mov byte ptr [edi], 0
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
mov dword ptr [esp + 038h], eax
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4332d2
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
jmp short loc_4332dc
loc_4332d2:
fstp st(0)
mov dword ptr [esp + 01Ch], 03F800000h
loc_4332dc:
test ecx, ecx
fstp st(0)
lea edx, [ecx + 030h]
jne short loc_433352
lea edx, [esi + 4]
lea eax, [esi + 4]
loc_4332eb:
fld dword ptr [esp + 028h]
sub esp, 8
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 02Ch]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ecx, dword ptr [esp + 040h]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 024h]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 02Ch]
mov al, byte ptr [esi + 03B9h]
add esp, 010h
cmp al, 2
je short loc_433333
cmp al, 5
je short loc_433333
cmp al, 6
jne short loc_433357
loc_433333:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 020h]
push 03F800000h
push eax
push ecx
push edx
push esi
call near ptr sub_4325c0
add esp, 014h
jmp short loc_43335b
loc_433352:
lea eax, [ecx + 030h]
jmp short loc_4332eb
loc_433357:
fld dword ptr [esp + 8]
loc_43335b:
fsub dword ptr [esp + 01Ch]
fcom dword ptr ds:[_minusPi]
fst dword ptr [esp + 038h]
fnstsw ax
test ah, 5
jp short loc_433387
loc_433370:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_433370
fst dword ptr [esp + 038h]
loc_433387:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_4333b7
jmp short loc_4333a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4333a0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_4333a0
fst dword ptr [esp + 038h]
loc_4333b7:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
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
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_433406
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4333f4
fchs
loc_4333f4:
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 041h
jne short loc_433408
mov byte ptr [edi], 1
jmp short loc_433408
loc_433406:
fstp st(0)
loc_433408:
push esi
call near ptr sub_427fe0
fld st(0)
fchs
add esp, 4
fld dword ptr [esp + 038h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_433428
fstp dword ptr [esp + 038h]
jmp short loc_43342a
loc_433428:
fstp st(0)
loc_43342a:
fld dword ptr [esp + 038h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_43343d
fstp dword ptr [esp + 038h]
jmp short loc_43343f
loc_43343d:
fstp st(0)
loc_43343f:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_433533
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_433453:
fld dword ptr [esp + 028h]
push 03ECCCCCDh
fsub dword ptr [ecx + 4]
push 03F99999Ah
push 03ECCCCCDh
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esp + 038h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsub dword ptr [esp + 030h]
add esp, 4
fstp dword ptr [esp]
call near ptr sub_4224e0
mov edx, dword ptr [esi + 04Ch]
mov ecx, dword ptr [esi + 048h]
mov eax, dword ptr [esi + 044h]
mov dword ptr [esp + 024h], edx
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 020h]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr [esp + 020h]
movzx eax, byte ptr [esi + 03D0h]
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + 034h], eax
faddp st(1), st(0)
add esp, 010h
fld dword ptr [esp + 0Ch]
mov dword ptr [ecx], 0
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 028h]
fimul dword ptr [esp + 024h]
fsub dword ptr [esp + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_433588
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_43353b
fld dword ptr ds:[unk_858b1c]
fmul st(0), st(1)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_43352b
fstp st(0)
fld dword ptr ds:[fOne]
loc_43352b:
mov ecx, dword ptr [esp + 030h]
fstp dword ptr [ecx]
jmp short loc_433545
loc_433533:
add eax, 030h
jmp near ptr loc_433453
loc_43353b:
mov edx, dword ptr [esp + 030h]
mov dword ptr [edx], 03F800000h
loc_433545:
cmp dword ptr [esi + 0594h], 0Ah
jne short loc_4335c1
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
jne short loc_4335c3
fld dword ptr [esi + 0818h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_4335c3
fld dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 0818h], 041200000h
fstp dword ptr [ecx]
pop edi
pop esi
add esp, 010h
ret
loc_433588:
fmul dword ptr ds:[unk_85901c]
mov eax, dword ptr [esp + 030h]
fld dword ptr ds:[unk_858b8c]
mov dword ptr [eax], 0
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4335af
fstp st(0)
fld dword ptr ds:[unk_858b8c]
loc_4335af:
fstp dword ptr [ecx]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 038h]
pop edi
fstp dword ptr [ecx]
pop esi
add esp, 010h
ret
loc_4335c1:
fstp st(0)
loc_4335c3:
fld dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 02Ch]
pop edi
fstp dword ptr [ecx]
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
