.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZN8CIdleCam25GetLookAtPositionOnTargetEP7CEntityP7CVector:near
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern unk_858b8c:byte
extern unk_858c54:byte
extern unk_859070:byte
extern unk_8595ec:byte
extern unk_85a994:byte
public _ZN8CIdleCam12ProcessSlerpEPfS0_
public loc_5179fb
public loc_517a2d
public loc_517b24
public loc_517b37
public loc_517b58
public loc_517b6b
public loc_517b8f
.text segment byte public use32 'CODE'
_ZN8CIdleCam12ProcessSlerpEPfS0_:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esp, 034h
test eax, eax
push esi
mov esi, ecx
jge short loc_5179fb
fadd dword ptr ds:[unk_858c54]
loc_5179fb:
mov edx, dword ptr [esi]
fstp dword ptr [esp + 010h]
lea ecx, [esp + 02Ch]
push ecx
push edx
mov ecx, esi
call near ptr _ZN8CIdleCam25GetLookAtPositionOnTargetEP7CEntityP7CVector
mov eax, dword ptr [esi + 054h]
cmp eax, dword ptr [esi + 050h]
jl short loc_517a2d
lea ecx, [esi + 018h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 034h], ecx
loc_517a2d:
mov eax, dword ptr [esi + 098h]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 019Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esi + 8]
fsub dword ptr [eax + 01A0h]
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 0Ch]
mov edx, dword ptr [esp + 018h]
fsub dword ptr [eax + 01A4h]
push edx
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fsub dword ptr [eax + 019Ch]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
fsub dword ptr [eax + 01A0h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 038h]
fsub dword ptr [eax + 01A4h]
mov eax, dword ptr [esp + 018h]
push eax
fstp dword ptr [esp + 030h]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fadd dword ptr ds:[_Pi]
mov ecx, dword ptr [esp + 024h]
add esp, 8
fstp dword ptr [esp + 0Ch]
push ecx
fld dword ptr [esp + 018h]
push ecx
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 028h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
fadd dword ptr ds:[_Pi]
mov ecx, dword ptr [esp + 038h]
add esp, 010h
fstp dword ptr [esp + 4]
push ecx
fld dword ptr [esp + 028h]
push ecx
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fld dword ptr [esp + 010h]
fsubr st(0), st(1)
add esp, 8
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_517b24
fstp st(0)
fsub dword ptr ds:[_twoPi]
jmp short loc_517b37
loc_517b24:
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_517b37
fadd dword ptr ds:[_twoPi]
loc_517b37:
fld dword ptr [esp + 4]
fld dword ptr [esp + 0Ch]
fsubr st(0), st(1)
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_517b58
fstp st(0)
fsub dword ptr ds:[_twoPi]
jmp short loc_517b6b
loc_517b58:
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_517b6b
fadd dword ptr ds:[_twoPi]
loc_517b6b:
fld dword ptr [esp + 010h]
fsub dword ptr [esi + 034h]
fdiv dword ptr [esi + 014h]
pop esi
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_517b8f
db 0C7h,044h,024h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp], 0x3f800000
loc_517b8f:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov edx, dword ptr [esp + 038h]
fmul dword ptr ds:[unk_85a994]
mov eax, dword ptr [esp + 03Ch]
fsubr dword ptr ds:[unk_859070]
fmul dword ptr ds:[unk_8595ec]
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fxch st(2)
fsub dword ptr [esp + 4]
fmul st(0), st(2)
fadd dword ptr [esp + 4]
fstp dword ptr [edx]
fsub dword ptr [esp + 8]
fmul st(0), st(1)
fadd dword ptr [esp + 8]
fstp dword ptr [eax]
fstp st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
add esp, 034h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
