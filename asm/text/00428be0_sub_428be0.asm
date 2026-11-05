.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_858b34:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c84:byte
extern unk_858f40:byte
extern unk_858fc8:byte
public sub_428be0
public loc_428c2a
public loc_428c34
public loc_428c47
public loc_428c90
public loc_428ca3
public loc_428cb0
public loc_428cc3
public loc_428cda
public loc_428ce2
public loc_428cf7
public loc_428d6a
public loc_428d84
public loc_428da1
public loc_428dbb
.text segment byte public use32 'CODE'
sub_428be0:
sub esp, 010h
push esi
mov esi, dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
mov dword ptr [esp + 018h], eax
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_428c2a
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 4]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
jmp short loc_428c34
loc_428c2a:
fstp st(0)
mov dword ptr [esp + 4], 03F800000h
loc_428c34:
test ecx, ecx
fstp st(0)
lea edx, [ecx + 030h]
jne near ptr loc_428cda
lea edx, [esi + 4]
lea eax, [esi + 4]
loc_428c47:
fld dword ptr [esp + 020h]
sub esp, 8
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 024h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ecx, dword ptr [esp + 020h]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsubr dword ptr [esp + 030h]
add esp, 010h
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_428ca3
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_428c90:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_428c90
loc_428ca3:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_428cc3
loc_428cb0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_428cb0
loc_428cc3:
fcom dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp short loc_428ce2
fstp st(0)
fld dword ptr ds:[unk_858f40]
jmp short loc_428cf7
loc_428cda:
lea eax, [ecx + 030h]
jmp near ptr loc_428c47
loc_428ce2:
fcom dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_428cf7
fstp st(0)
fld dword ptr ds:[unk_858b8c]
loc_428cf7:
lea eax, [esi + 044h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 8], ecx
movzx ecx, byte ptr [esi + 03D0h]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax + 8]
fild dword ptr [esp + 018h]
mov dword ptr [esp + 010h], eax
pop esi
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_858b34]
fsubr dword ptr [esp + 014h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_428d84
fcomp dword ptr ds:[unk_858fc8]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [ecx], 0BDCCCCCDh
fnstsw ax
test ah, 5
jp short loc_428d6a
mov dword ptr [ecx], 0BE4CCCCDh
loc_428d6a:
fmul dword ptr ds:[fMinusOne]
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx], 0
fstp dword ptr [edx]
add esp, 010h
ret
loc_428d84:
fdiv dword ptr [esp + 014h]
fcom dword ptr ds:[unk_858c84]
fnstsw ax
test ah, 041h
jne short loc_428da1
mov edx, dword ptr [esp + 024h]
mov dword ptr [edx], 03F800000h
jmp short loc_428dbb
loc_428da1:
fld dword ptr ds:[unk_858c84]
mov eax, dword ptr [esp + 024h]
fsub st(0), st(1)
fmul dword ptr ds:[unk_858b90]
fsubr dword ptr ds:[fOne]
fstp dword ptr [eax]
loc_428dbb:
mov ecx, dword ptr [esp + 028h]
fstp st(0)
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx], 0
fstp dword ptr [edx]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
