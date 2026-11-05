.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z15FindPlayerCoorsi:near
extern _Z15FindPlayerSpeedi:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZN8CVehicle20FireFixedMachineGunsEv:near
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858a10:byte
extern unk_858b34:byte
extern unk_858b90:byte
extern unk_858c84:byte
extern unk_858ca0:byte
extern unk_858fc8:byte
extern unk_858fcc:byte
public _ZN8CCarCtrl37SteerAIBoatWithPhysicsAttackingPlayerEP8CVehiclePfS2_S2_Pb
public loc_428df6
public loc_428e4a
public loc_428e54
public loc_428e96
public loc_428ea0
public loc_428f0b
public loc_428f50
public loc_428f63
public loc_428f70
public loc_428f83
public loc_428ff7
public loc_428fff
public loc_42901c
public loc_429036
public loc_429038
public loc_429084
public loc_429086
.text segment byte public use32 'CODE'
_ZN8CCarCtrl37SteerAIBoatWithPhysicsAttackingPlayerEP8CVehiclePfS2_S2_Pb:
sub esp, 01Ch
push esi
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
lea edi, [eax + 030h]
jne short loc_428df6
lea edi, [esi + 4]
loc_428df6:
lea eax, [esp + 018h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr [edi]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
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
fst dword ptr [esp + 010h]
fmul dword ptr ds:[g_blendDistInv_]
fcom dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_428e4a
fstp dword ptr [esp + 8]
jmp short loc_428e54
loc_428e4a:
fstp st(0)
mov dword ptr [esp + 8], 040000000h
loc_428e54:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
mov dword ptr [esp + 028h], ecx
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_428e96
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 0Ch]
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
jmp short loc_428ea0
loc_428e96:
fstp st(0)
mov dword ptr [esp + 0Ch], 03F800000h
loc_428ea0:
push -1
fstp st(0)
call near ptr _Z15FindPlayerSpeedi
lea edx, [esp + 01Ch]
push -1
push edx
mov edi, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esp + 014h]
fmul dword ptr [edi]
push -1
fmul dword ptr ds:[unk_858b34]
fadd dword ptr [eax]
fstp dword ptr [esp + 024h]
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [esp + 018h]
push -1
fmul dword ptr [eax + 4]
lea eax, [esp + 02Ch]
push eax
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 020h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esp + 020h]
add esp, 018h
fadd dword ptr [eax + 4]
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_428ff7
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_428f0b:
fsub dword ptr [ecx + 4]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ecx, dword ptr [esp + 030h]
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 014h]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsubr dword ptr [esp + 024h]
add esp, 010h
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_428f63
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_428f50:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_428f50
loc_428f63:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_428f83
loc_428f70:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_428f70
loc_428f83:
lea eax, [esi + 044h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], ecx
movzx ecx, byte ptr [esi + 03D0h]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [eax + 8]
fild dword ptr [esp + 028h]
mov dword ptr [esp + 020h], eax
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_858b34]
fsubr dword ptr [esp + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_428fff
fcomp dword ptr ds:[unk_858fc8]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [ecx], 0BDCCCCCDh
fnstsw ax
test ah, 5
jp short loc_429038
mov dword ptr [ecx], 0BE4CCCCDh
jmp short loc_429038
loc_428ff7:
add eax, 030h
jmp near ptr loc_428f0b
loc_428fff:
fdiv dword ptr [esp + 028h]
fcom dword ptr ds:[unk_858c84]
fnstsw ax
test ah, 041h
jne short loc_42901c
mov edx, dword ptr [esp + 030h]
mov dword ptr [edx], 03F800000h
jmp short loc_429036
loc_42901c:
fld dword ptr ds:[unk_858c84]
mov eax, dword ptr [esp + 030h]
fsub st(0), st(1)
fmul dword ptr ds:[unk_858b90]
fsubr dword ptr ds:[fOne]
fstp dword ptr [eax]
loc_429036:
fstp st(0)
loc_429038:
mov ecx, dword ptr [esp + 034h]
fld st(0)
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 038h]
mov dword ptr [ecx], 0
fstp dword ptr [edx]
mov byte ptr [eax], 0
cmp word ptr [esi + 022h], 01AEh
jne short loc_429084
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 5
jp short loc_429084
fcomp dword ptr ds:[unk_858fcc]
fnstsw ax
test ah, 5
jp short loc_429086
mov ecx, esi
call near ptr _ZN8CVehicle20FireFixedMachineGunsEv
pop edi
pop esi
add esp, 01Ch
ret
loc_429084:
fstp st(0)
loc_429086:
pop edi
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h
.text ends
end
