.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN10CPlayerPed24DoesTargetHaveToBeBrokenEP7CEntityP7CWeapon:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _radToDeg:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_609de0:near
extern sub_60b550:near
extern unk_8d243c:byte
public _ZN10CPlayerPed14EvaluateTargetEP7CEntityPS1_Pfffb
public loc_60d032
public loc_60d042
public loc_60d045
public loc_60d0b0
public loc_60d0bd
public loc_60d0c6
public loc_60d0c9
public loc_60d0d2
public loc_60d0d5
public loc_60d102
public loc_60d115
public loc_60d122
public loc_60d135
public loc_60d14a
public loc_60d17b
public loc_60d1b2
public loc_60d1b3
.text segment byte public use32 'CODE'
_ZN10CPlayerPed14EvaluateTargetEP7CEntityPS1_Pfffb:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
lea ecx, [eax + 030h]
jne short loc_60d032
lea ecx, [esi + 4]
loc_60d032:
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_60d042
add eax, 030h
jmp short loc_60d045
loc_60d042:
lea eax, [edi + 4]
loc_60d045:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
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
fst dword ptr [esp + 8]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp near ptr loc_60d1b3
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea ecx, [eax + esi*1 + 05A0h]
push ecx
push edi
mov ecx, esi
call near ptr _ZN10CPlayerPed24DoesTargetHaveToBeBrokenEP7CEntityP7CWeapon
test al, al
jne near ptr loc_60d1b3
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
push ebx
lea ebx, [ecx + 030h]
jne short loc_60d0b0
lea ebx, [edi + 4]
loc_60d0b0:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_60d0bd
lea edx, [esi + 4]
loc_60d0bd:
test ecx, ecx
je short loc_60d0c6
add ecx, 030h
jmp short loc_60d0c9
loc_60d0c6:
lea ecx, [edi + 4]
loc_60d0c9:
test eax, eax
je short loc_60d0d2
add eax, 030h
jmp short loc_60d0d5
loc_60d0d2:
lea eax, [esi + 4]
loc_60d0d5:
fld dword ptr [ebx + 4]
sub esp, 8
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsub dword ptr [esp + 02Ch]
add esp, 8
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_60d115
loc_60d102:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_60d102
loc_60d115:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_60d135
loc_60d122:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_60d122
loc_60d135:
fmul dword ptr ds:[_radToDeg]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_60d14a
fchs
loc_60d14a:
fdiv dword ptr ds:[unk_8d243c]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_60d17b
fld dword ptr [esp + 0Ch]
fsqrt
fsqrt
fdivr dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
loc_60d17b:
push edi
mov ecx, esi
call near ptr sub_609de0
fmul dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 01Ch]
fst dword ptr [esp + 014h]
fcomp dword ptr [ebx]
fnstsw ax
test ah, 041h
jne short loc_60d1b2
push edi
push esi
call near ptr sub_60b550
add esp, 8
test al, al
jne short loc_60d1b2
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx], edi
mov dword ptr [ebx], eax
loc_60d1b2:
pop ebx
loc_60d1b3:
pop edi
pop esi
pop ecx
ret 018h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
