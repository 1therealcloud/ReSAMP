.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN10CPlayerPed24DoesTargetHaveToBeBrokenEP7CEntityP7CWeapon:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern fZero:byte
extern unk_86d1d0:byte
extern unk_86d1e8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN10CPlayerPed26EvaluateNeighbouringTargetEP7CEntityPS1_Pfffb
public loc_60d1cd
public loc_60d1de
public loc_60d1e1
public loc_60d247
public loc_60d259
public loc_60d263
public loc_60d26f
public loc_60d2a0
public loc_60d2b3
public loc_60d2c0
public loc_60d2d3
public loc_60d2e4
public loc_60d310
public loc_60d31f
public loc_60d321
public loc_60d323
public loc_60d33e
public loc_60d340
.text segment byte public use32 'CODE'
_ZN10CPlayerPed26EvaluateNeighbouringTargetEP7CEntityPS1_Pfffb:
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_60d1cd
lea edx, [ecx + 4]
loc_60d1cd:
push edi
mov edi, dword ptr [esp + 8]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_60d1de
add eax, 030h
jmp short loc_60d1e1
loc_60d1de:
lea eax, [edi + 4]
loc_60d1e1:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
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
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp near ptr loc_60d340
movsx eax, byte ptr [ecx + 0718h]
imul eax, eax, 01Ch
lea edx, [eax + ecx*1 + 05A0h]
push edx
push edi
call near ptr _ZN10CPlayerPed24DoesTargetHaveToBeBrokenEP7CEntityP7CWeapon
test al, al
jne near ptr loc_60d340
mov eax, dword ptr [edi + 014h]
test eax, eax
push ebx
push esi
lea ebx, [eax + 030h]
jne short loc_60d247
lea ebx, [edi + 4]
loc_60d247:
mov edx, dword ptr ds:[unk_b6f03c]
test edx, edx
lea esi, [edx + 030h]
jne short loc_60d259
mov esi, offset unk_b6f02c
loc_60d259:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_60d263
lea ecx, [edi + 4]
loc_60d263:
test edx, edx
lea eax, [edx + 030h]
jne short loc_60d26f
mov eax, offset unk_b6f02c
loc_60d26f:
fld dword ptr [ebx + 4]
sub esp, 8
fsub dword ptr [esi + 4]
fstp dword ptr [esp + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsub dword ptr [esp + 028h]
add esp, 8
pop esi
fcom dword ptr ds:[_Pi]
pop ebx
fnstsw ax
test ah, 041h
jne short loc_60d2b3
mov edi, edi
loc_60d2a0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_60d2a0
loc_60d2b3:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_60d2d3
loc_60d2c0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_60d2c0
loc_60d2d3:
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_60d2e4
fchs
loc_60d2e4:
fcomp dword ptr ds:[unk_86d1d0]
fnstsw ax
test ah, 5
jp short loc_60d33e
fcom dword ptr ds:[fZero]
mov al, byte ptr [esp + 01Ch]
test al, al
fnstsw ax
je short loc_60d310
test ah, 041h
jp short loc_60d321
fstp st(0)
fld dword ptr ds:[unk_86d1e8]
jmp short loc_60d323
loc_60d310:
test ah, 1
jne short loc_60d31f
fstp st(0)
fld dword ptr ds:[unk_86d1e8]
jmp short loc_60d323
loc_60d31f:
fchs
loc_60d321:
fchs
loc_60d323:
mov ecx, dword ptr [esp + 010h]
fld st(0)
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_60d33e
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [eax], edi
fstp dword ptr [ecx]
pop edi
ret 018h
loc_60d33e:
fstp st(0)
loc_60d340:
pop edi
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
