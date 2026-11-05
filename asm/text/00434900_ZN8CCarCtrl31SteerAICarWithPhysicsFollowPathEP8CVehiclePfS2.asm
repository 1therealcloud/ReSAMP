.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern CVector__Sub:near
extern _Pi:byte
extern _Z15FindPlayerCoorsi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CCarCtrl24StopCarIfNodesAreInvalidEP8CVehicle:near
extern _ZN8CCarCtrl29PickNextNodeAccordingStrategyEP8CVehicle:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern dotProduct:near
extern dummy_41C050:near
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern sub_4224e0:near
extern sub_427fe0:near
extern sub_4325c0:near
extern sub_433280:near
extern sub_434400:near
extern sub_44db00:near
extern sub_49d420:near
extern sub_49d610:near
extern unk_858a10:byte
extern unk_858b10:byte
extern unk_858b34:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858c48:byte
extern unk_858c50:byte
extern unk_858c58:byte
extern unk_858c80:byte
extern unk_858c84:byte
extern unk_858ca0:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858f9c:byte
extern unk_859000:byte
extern unk_859010:byte
extern unk_859034:byte
extern unk_859038:byte
extern unk_96f854:byte
extern unk_96f974:byte
public _ZN8CCarCtrl31SteerAICarWithPhysicsFollowPathEP8CVehiclePfS2_S2_Pb
public loc_43495c
public loc_434966
public loc_434b10
public loc_434c05
public loc_434c15
public loc_434c8f
public loc_434cb1
public loc_434ce5
public loc_434d23
public loc_434d61
public loc_434d6f
public loc_434db4
public loc_434dc4
public loc_434dd4
public loc_434ded
public loc_434df0
public loc_434e30
public loc_434e49
public loc_434e63
public loc_434ee2
public loc_434f21
public loc_435055
public loc_4351b0
public loc_4351b2
public loc_4351bf
public loc_435207
public loc_435223
public loc_435228
public loc_43522c
public loc_435241
public loc_435258
public loc_435270
public loc_435289
public loc_43528b
public loc_4352ab
public loc_4352ad
public loc_4352c0
public loc_4352c2
public loc_435301
public loc_43531f
public loc_435327
public loc_435341
public loc_435361
public loc_43537f
public loc_4353d0
public loc_4354f2
public loc_4354fa
public loc_435500
public loc_435513
public loc_435515
public loc_435533
public loc_43553b
public loc_43553d
public loc_435597
public loc_4355de
public loc_4355e6
public loc_435603
public loc_435609
public loc_435642
public loc_43566d
public loc_43566f
public loc_435695
public loc_4356b0
public loc_4356eb
public loc_435707
public loc_43573c
public loc_43576b
public loc_435793
public loc_435794
public loc_43579c
public loc_4357c0
public loc_435804
public loc_43580c
public loc_435814
public loc_43581c
.text segment byte public use32 'CODE'
_ZN8CCarCtrl31SteerAICarWithPhysicsFollowPathEP8CVehiclePfS2_S2_Pb:
sub esp, 060h
push ebp
push esi
mov esi, dword ptr [esp + 06Ch]
push esi
call near ptr _ZN8CCarCtrl24StopCarIfNodesAreInvalidEP8CVehicle
add esp, 4
test al, al
db 0Fh,085h,07Ah,0Eh,00h,00h ; jne 0x435794
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
mov eax, dword ptr [eax + 014h]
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
jnp short loc_43495c
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 02Ch]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
jmp short loc_434966
loc_43495c:
fstp st(0)
mov dword ptr [esp + 02Ch], 03F800000h
loc_434966:
mov cx, word ptr [esi + 03A4h]
fstp st(0)
movzx edx, cx
shr edx, 0Ah
mov eax, dword ptr [edx*4 + unk_96f854]
test eax, eax
push edi
db 0Fh,084h,0E6h,0Dh,00h,00h ; je 0x43576b
mov dx, word ptr [esi + 03A6h]
movzx eax, dx
shr eax, 0Ah
mov edi, dword ptr [eax*4 + unk_96f854]
test edi, edi
db 0Fh,084h,0CAh,0Dh,00h,00h ; je 0x43576b
movsx edi, byte ptr [esi + 03B5h]
mov dword ptr [esp + 02Ch], edi
movzx eax, cx
fild dword ptr [esp + 02Ch]
mov edi, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx eax, byte ptr [edi + eax*1 + 8]
mov dword ptr [esp + 02Ch], eax
movzx eax, cx
fild dword ptr [esp + 02Ch]
mov edi, eax
and eax, 03FFh
fmul dword ptr ds:[unk_858c58]
imul eax, eax, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx eax, byte ptr [edi + eax*1 + 9]
movsx edi, byte ptr [esi + 03B6h]
mov dword ptr [esp + 02Ch], eax
movzx eax, dx
movzx ecx, cx
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], edi
mov edi, eax
and eax, 03FFh
fmul dword ptr ds:[unk_858c58]
imul eax, eax, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
fmul st(0), st(1)
movsx eax, byte ptr [edi + eax*1 + 8]
fstp dword ptr [esp + 014h]
fstp st(0)
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
movzx eax, dx
mov edx, eax
and eax, 03FFh
fmul dword ptr ds:[unk_858c58]
imul eax, eax, 0Eh
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, byte ptr [edx + eax*1 + 9]
mov dword ptr [esp + 02Ch], eax
fmul st(0), st(1)
mov edx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c58]
shr edx, 0Ah
mov edi, dword ptr [edx*4 + unk_96f974]
fmul st(0), st(1)
add ecx, edi
fstp dword ptr [esp + 024h]
fstp st(0)
call near ptr sub_44db00
movsx eax, byte ptr [esi + 03B7h]
movzx ecx, word ptr [esi + 03A6h]
mov edx, ecx
mov dword ptr [esp + 02Ch], eax
and ecx, 03FFh
imul ecx, ecx, 0Eh
fiadd dword ptr [esp + 02Ch]
shr edx, 0Ah
fmul dword ptr ds:[unk_858c50]
mov edi, dword ptr [edx*4 + unk_96f974]
add ecx, edi
fstp dword ptr [esp + 0Ch]
call near ptr sub_44db00
movsx eax, byte ptr [esi + 03B8h]
mov dword ptr [esp + 02Ch], eax
cmp dword ptr [esi + 0594h], 0Ah
fiadd dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c50]
jne short loc_434b10
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_859010]
fstp dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_859010]
loc_434b10:
mov cx, word ptr [esi + 03A4h]
movzx eax, cx
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1]
mov dword ptr [esp + 02Ch], eax
mov di, word ptr [esi + 03A6h]
movzx eax, cx
fild dword ptr [esp + 02Ch]
mov edx, eax
fmul dword ptr ds:[unk_858c48]
and eax, 03FFh
fld dword ptr [esp + 0Ch]
imul eax, eax, 0Eh
fmul dword ptr [esp + 014h]
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1 + 2]
mov dword ptr [esp + 02Ch], eax
movzx eax, di
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
faddp st(1), st(0)
movsx eax, word ptr [edx + eax*1]
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 02Ch]
movzx eax, di
fmul dword ptr ds:[unk_858c48]
mov edx, eax
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 018h]
and eax, 03FFh
imul eax, eax, 0Eh
fsubp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
fld st(1)
fmul dword ptr [esp + 024h]
movsx eax, word ptr [edx + eax*1 + 2]
mov edx, dword ptr [esi + 014h]
test edx, edx
mov dword ptr [esp + 010h], eax
faddp st(1), st(0)
lea eax, [edx + 030h]
fstp dword ptr [esp + 034h]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fxch st(1)
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fstp dword ptr [esp + 038h]
jne short loc_434c05
lea eax, [esi + 4]
loc_434c05:
test edx, edx
fld dword ptr [eax]
fsub dword ptr [esp + 020h]
lea eax, [edx + 030h]
jne short loc_434c15
lea eax, [esi + 4]
loc_434c15:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 02Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 020h]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 02Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 038h]
fmul st(0), st(2)
fxch st(1)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jnp short loc_434cb1
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_434c8f
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_859000]
fnstsw ax
test ah, 5
jnp short loc_434cb1
loc_434c8f:
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 010h]
fdivr dword ptr [esp + 02Ch]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 041h
je short loc_434cb1
cmp di, cx
db 0Fh,085h,0A4h,03h,00h,00h ; jne 0x435055
loc_434cb1:
push esi
call near ptr _ZN8CCarCtrl29PickNextNodeAccordingStrategyEP8CVehicle
add esp, 4
test al, al
db 0Fh,084h,0A1h,01h,00h,00h ; je 0x434e63
mov al, byte ptr [esi + 03BAh]
movsx ecx, al
add ecx, -2
cmp ecx, 042h
db 0Fh,087h,08Ch,01h,00h,00h ; ja 0x434e63
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x4357c0]
dd offset loc_4357c0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x43579c]
dd offset loc_43579c
loc_434ce5:
mov edx, dword ptr [esp + 080h]
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esp + 078h]
push eax
mov eax, dword ptr [esi + 03F0h]
push ecx
mov ecx, dword ptr [esi + 03ECh]
push edx
push eax
push ecx
push 0
push esi
mov byte ptr [esi + 03BAh], 9
call near ptr sub_433280
add esp, 020h
pop edi
pop esi
pop ebp
add esp, 060h
ret
loc_434d23:
mov edx, dword ptr [esp + 080h]
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esp + 078h]
push eax
mov eax, dword ptr [esi + 03F0h]
push ecx
mov ecx, dword ptr [esi + 03ECh]
push edx
push eax
push ecx
push 0
push esi
mov byte ptr [esi + 03BAh], 0Dh
call near ptr sub_433280
add esp, 020h
pop edi
pop esi
pop ebp
add esp, 060h
ret
loc_434d61:
push -1
lea edx, [esp + 040h]
mov byte ptr [esi + 03BAh], 5
push edx
loc_434d6f:
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push eax
push edx
push ecx
push 0
push esi
call near ptr sub_433280
add esp, 028h
pop edi
pop esi
pop ebp
add esp, 060h
ret
loc_434db4:
push -1
lea ecx, [esp + 058h]
mov byte ptr [esi + 03BAh], 02Ch
push ecx
jmp short loc_434d6f
loc_434dc4:
push -1
lea ecx, [esp + 064h]
mov byte ptr [esi + 03BAh], 3
push ecx
jmp short loc_434d6f
loc_434dd4:
mov eax, dword ptr [esi + 041Ch]
mov byte ptr [esi + 03BAh], 010h
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_434ded
lea eax, [ecx + 030h]
jmp short loc_434df0
loc_434ded:
add eax, 4
loc_434df0:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [esp + 080h]
push eax
mov eax, dword ptr [esp + 080h]
push eax
mov eax, dword ptr [esp + 080h]
push eax
mov eax, dword ptr [esp + 080h]
push eax
push edx
push ecx
push 0
push esi
call near ptr sub_433280
add esp, 020h
pop edi
pop esi
pop ebp
add esp, 060h
ret
loc_434e30:
mov eax, dword ptr [esi + 041Ch]
mov byte ptr [esi + 03BAh], 012h
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_434ded
lea eax, [ecx + 030h]
jmp short loc_434df0
loc_434e49:
sub al, 024h
mov byte ptr [esi + 03BAh], al
mov eax, dword ptr [esi + 041Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_434ded
lea eax, [ecx + 030h]
jmp short loc_434df0
loc_434e63:
mov ax, word ptr [esi + 03A4h]
movzx ecx, ax
shr ecx, 0Ah
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
db 0Fh,084h,0BDh,08h,00h,00h ; je 0x43573c
movzx edx, word ptr [esi + 03A6h]
shr edx, 0Ah
mov ecx, dword ptr [edx*4 + unk_96f854]
test ecx, ecx
db 0Fh,084h,0A4h,08h,00h,00h ; je 0x43573c
movzx ecx, ax
mov eax, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr eax, 0Ah
add ecx, dword ptr [eax*4 + unk_96f974]
call near ptr sub_44db00
movsx ecx, byte ptr [esi + 03B7h]
mov edx, dword ptr [esi + 014h]
test edx, edx
mov dword ptr [esp + 038h], ecx
mov cx, word ptr [esi + 03A4h]
lea edi, [edx + 030h]
fiadd dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c50]
fstp dword ptr [esp + 0Ch]
jne short loc_434ee2
lea edi, [esi + 4]
loc_434ee2:
movzx eax, cx
mov ebp, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebp, 0Ah
test edx, edx
mov ebp, dword ptr [ebp*4 + unk_96f974]
movsx eax, word ptr [eax + ebp*1]
mov dword ptr [esp + 038h], eax
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c48]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fsub dword ptr [edi]
lea edi, [edx + 030h]
jne short loc_434f21
lea edi, [esi + 4]
loc_434f21:
movzx eax, cx
mov ebp, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebp, 0Ah
mov ebp, dword ptr [ebp*4 + unk_96f974]
movsx eax, word ptr [eax + ebp*1 + 2]
mov dword ptr [esp + 038h], eax
movzx eax, cx
fild dword ptr [esp + 038h]
movsx ebp, byte ptr [esi + 03B6h]
fmul dword ptr ds:[unk_858c48]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fsub dword ptr [edi + 4]
movsx edi, byte ptr [esi + 03B5h]
mov dword ptr [esp + 038h], edi
mov edi, eax
fld st(0)
and eax, 03FFh
fmul st(0), st(1)
imul eax, eax, 0Eh
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx eax, byte ptr [edi + eax*1 + 8]
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 038h]
mov dword ptr [esp + 038h], eax
fild dword ptr [esp + 038h]
movzx eax, cx
mov edi, eax
and eax, 03FFh
fmul dword ptr ds:[unk_858c58]
imul eax, eax, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx eax, byte ptr [edi + eax*1 + 9]
mov di, word ptr [esi + 03A6h]
mov dword ptr [esp + 038h], eax
movzx eax, di
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 038h]
mov dword ptr [esp + 038h], ebp
mov ebp, eax
and eax, 03FFh
fmul dword ptr ds:[unk_858c58]
imul eax, eax, 0Eh
shr ebp, 0Ah
mov ebp, dword ptr [ebp*4 + unk_96f974]
fmul st(0), st(1)
movsx eax, byte ptr [eax + ebp*1 + 8]
fstp dword ptr [esp + 014h]
fstp st(0)
fild dword ptr [esp + 038h]
mov dword ptr [esp + 038h], eax
fild dword ptr [esp + 038h]
movzx eax, di
mov edi, eax
and eax, 03FFh
fmul dword ptr ds:[unk_858c58]
shr edi, 0Ah
imul eax, eax, 0Eh
mov edi, dword ptr [edi*4 + unk_96f974]
movsx eax, byte ptr [edi + eax*1 + 9]
mov dword ptr [esp + 038h], eax
fmul st(0), st(1)
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
loc_435055:
fld dword ptr [esp + 0Ch]
movzx eax, cx
fmul dword ptr [esp + 014h]
mov edi, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx eax, word ptr [edi + eax*1]
mov dword ptr [esp + 038h], eax
movzx eax, cx
fild dword ptr [esp + 038h]
mov edi, eax
and eax, 03FFh
fmul dword ptr ds:[unk_858c48]
imul eax, eax, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
fadd st(0), st(1)
movsx eax, word ptr [edi + eax*1 + 2]
fstp dword ptr [esp + 048h]
mov dword ptr [esp + 038h], eax
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 048h]
fmul dword ptr [esp + 018h]
mov dword ptr [esp + 03Ch], eax
mov dword ptr [esp + 050h], 0
fstp dword ptr [esp + 02Ch]
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c48]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 04Ch]
fmul dword ptr [esp + 018h]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [esp + 044h], eax
fmul dword ptr ds:[unk_858f9c]
fsubr dword ptr [esp + 048h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858f9c]
fsubr dword ptr [esp + 040h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 041h
jne near ptr loc_4351b0
movzx eax, cx
mov edi, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx eax, word ptr [edi + eax*1]
mov dword ptr [esp + 038h], eax
movzx eax, cx
fild dword ptr [esp + 038h]
mov ecx, eax
shr ecx, 0Ah
fmul dword ptr ds:[unk_858c48]
mov ecx, dword ptr [ecx*4 + unk_96f974]
and eax, 03FFh
imul eax, eax, 0Eh
movsx eax, word ptr [ecx + eax*1 + 2]
mov dword ptr [esp + 038h], eax
fadd st(0), st(1)
mov dword ptr [esp + 050h], 0
fstp dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [esp + 050h]
fstp st(0)
fild dword ptr [esp + 038h]
mov dword ptr [esp + 044h], ecx
fmul dword ptr ds:[unk_858c48]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 040h], eax
jmp short loc_4351b2
loc_4351b0:
fstp st(0)
loc_4351b2:
test edx, edx
lea ecx, [edx + 030h]
jne short loc_435223
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_4351bf:
fld dword ptr [esp + 040h]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 044h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov edx, dword ptr [esp + 024h]
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 038h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 02Ch]
mov al, byte ptr [esi + 03B9h]
add esp, 010h
cmp al, 2
je short loc_435207
cmp al, 5
je short loc_435207
cmp al, 6
jne short loc_435228
loc_435207:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 02Ch]
push 03F800000h
push ecx
push edx
push 0
push esi
call near ptr sub_4325c0
add esp, 014h
jmp short loc_43522c
loc_435223:
lea eax, [edx + 030h]
jmp short loc_4351bf
loc_435228:
fld dword ptr [esp + 02Ch]
loc_43522c:
fsub dword ptr [esp + 01Ch]
fcom dword ptr ds:[_minusPi]
fst dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_435258
loc_435241:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_435241
fst dword ptr [esp + 0Ch]
loc_435258:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_435289
jmp short loc_435270
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_435270:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_435270
fstp dword ptr [esp + 0Ch]
jmp short loc_43528b
loc_435289:
fstp st(0)
loc_43528b:
push esi
call near ptr sub_427fe0
fld st(0)
fchs
add esp, 4
fld dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4352ab
fstp dword ptr [esp + 0Ch]
jmp short loc_4352ad
loc_4352ab:
fstp st(0)
loc_4352ad:
fld dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4352c0
fstp dword ptr [esp + 0Ch]
jmp short loc_4352c2
loc_4352c0:
fstp st(0)
loc_4352c2:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
add eax, 010h
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax]
movsx eax, byte ptr [esi + 03B9h]
cmp eax, 6
faddp st(1), st(0)
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 030h]
db 077h,02Ch ; ja 0x43531f
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x43580c]
dd offset loc_43580c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x435804]
dd offset loc_435804
loc_435301:
push esi
call near ptr sub_434400
movzx ecx, byte ptr [esi + 03D0h]
mov dword ptr [esp + 03Ch], ecx
add esp, 4
fidiv dword ptr [esp + 038h]
fstp dword ptr [esp + 020h]
jmp short loc_435327
loc_43531f:
mov dword ptr [esp + 020h], 03F800000h
loc_435327:
movsx eax, byte ptr [esi + 03B9h]
cmp eax, 6
db 077h,02Eh ; ja 0x435361
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x43581c]
dd offset loc_43581c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x435814]
dd offset loc_435814
loc_435341:
push 0
push esi
call near ptr sub_49d610
add esp, 8
test al, al
je short loc_435361
push esi
call near ptr dummy_41C050
add esp, 4
mov dword ptr [esp + 020h], 0
loc_435361:
push esi
call near ptr sub_49d420
add esp, 4
test al, al
je short loc_43537f
push esi
call near ptr dummy_41C050
add esp, 4
mov dword ptr [esp + 020h], 0
loc_43537f:
movzx ecx, word ptr [esi + 03A4h]
mov eax, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr eax, 0Ah
add ecx, dword ptr [eax*4 + unk_96f974]
call near ptr sub_44db00
movsx ecx, byte ptr [esi + 03B7h]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 038h], ecx
mov cx, word ptr [esi + 03A4h]
lea edi, [eax + 030h]
fiadd dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c50]
jne near ptr loc_4354f2
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_4353d0:
movzx eax, cx
mov ebp, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebp, 0Ah
mov ebp, dword ptr [ebp*4 + unk_96f974]
movsx eax, word ptr [eax + ebp*1 + 2]
movzx ecx, cx
mov dword ptr [esp + 038h], eax
mov eax, ecx
and ecx, 03FFh
fild dword ptr [esp + 038h]
imul ecx, ecx, 0Eh
fmul dword ptr ds:[unk_858c48]
fld st(1)
fmul dword ptr [esp + 018h]
push 03ECCCCCDh
shr eax, 0Ah
mov eax, dword ptr [eax*4 + unk_96f974]
fsubp st(1), st(0)
movsx ecx, word ptr [eax + ecx*1]
fsub dword ptr [edi + 4]
push 03F99999Ah
push 03ECCCCCDh
sub esp, 8
mov dword ptr [esp + 04Ch], ecx
fstp dword ptr [esp + 4]
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858c48]
fxch st(1)
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fsub dword ptr [edx]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsub dword ptr [esp + 030h]
add esp, 4
fstp dword ptr [esp]
call near ptr sub_4224e0
mov edx, dword ptr [esp + 024h]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 028h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
add esp, 018h
push 03ECCCCCDh
push 03F99999Ah
push 03DCCCCCDh
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsubr dword ptr [esp + 04Ch]
add esp, 4
fstp dword ptr [esp]
call near ptr sub_4224e0
fstp dword ptr [esp + 048h]
add esp, 010h
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 041h
je short loc_4354fa
cmp byte ptr [esi + 03D0h], 0Ch
jb short loc_4354fa
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859038]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 038h]
fmulp st(1), st(0)
fsubr dword ptr ds:[fOne]
jmp short loc_435500
loc_4354f2:
lea edx, [eax + 030h]
jmp near ptr loc_4353d0
loc_4354fa:
fld dword ptr ds:[fOne]
loc_435500:
fld dword ptr [esp + 01Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_435513
fld dword ptr [esp + 01Ch]
jmp short loc_435515
loc_435513:
fld st(0)
loc_435515:
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_435533
fld dword ptr [esp + 01Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_43553b
fstp dword ptr [esp + 01Ch]
jmp short loc_43553d
loc_435533:
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 01Ch], eax
loc_43553b:
fstp st(0)
loc_43553d:
movzx ecx, byte ptr [esi + 03D0h]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [ecx], 0
fild dword ptr [esp + 038h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 030h]
fsubr st(0), st(1)
fstp dword ptr [esp + 01Ch]
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_435597
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858b10]
fnstsw ax
test ah, 5
jp short loc_435597
mov edx, dword ptr [esp + 078h]
mov dword ptr [ecx], 03F800000h
mov dword ptr [edx], 0
jmp near ptr loc_43566f
loc_435597:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_435642
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_858ca0]
fld dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_4355e6
fmul dword ptr ds:[unk_858c84]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4355de
fstp st(0)
fld dword ptr ds:[fOne]
loc_4355de:
mov eax, dword ptr [esp + 078h]
fstp dword ptr [eax]
jmp short loc_435609
loc_4355e6:
fmul dword ptr ds:[unk_858c48]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_435603
fstp st(0)
fld dword ptr ds:[fOne]
loc_435603:
mov ecx, dword ptr [esp + 078h]
fstp dword ptr [ecx]
loc_435609:
cmp dword ptr [esi + 0594h], 0Ah
jne short loc_43566f
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
jne short loc_43566f
fld dword ptr [esi + 0818h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_43566f
mov dword ptr [esi + 0818h], 041200000h
jmp short loc_43566f
loc_435642:
fld dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 078h]
fmul dword ptr ds:[unk_859034]
mov dword ptr [edx], 0
fld dword ptr ds:[unk_858b8c]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_43566d
fstp st(0)
fld dword ptr ds:[unk_858b8c]
loc_43566d:
fstp dword ptr [ecx]
loc_43566f:
mov eax, dword ptr [esp + 074h]
fld dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 080h]
fstp dword ptr [eax]
mov byte ptr [ecx], 0
mov al, byte ptr [esi + 03BAh]
cmp al, 8
je short loc_435695
cmp al, 0Ch
jne near ptr loc_435793
loc_435695:
mov al, byte ptr [esi + 03BBh]
test al, al
jne near ptr loc_435793
mov edi, dword ptr [esi + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_4356b0
lea eax, [esi + 4]
loc_4356b0:
lea edx, [esi + 03ECh]
push edx
push eax
lea eax, [esp + 068h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
fst dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_859000]
fnstsw ax
test ah, 5
jp near ptr loc_435793
test edi, edi
lea eax, [edi + 030h]
jne short loc_4356eb
lea eax, [esi + 4]
loc_4356eb:
add edi, 010h
push edi
push eax
call near ptr dotProduct
fcom dword ptr ds:[fZero]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_435707
fchs
loc_435707:
fld dword ptr [esp + 030h]
fdivr st(0), st(1)
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_435793
mov byte ptr [esi + 03BBh], 3
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 07D0h
pop edi
mov dword ptr [esi + 03BCh], ecx
pop esi
pop ebp
add esp, 060h
ret
loc_43573c:
mov edx, dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 074h]
mov dword ptr [edx], 03F800000h
mov edx, dword ptr [esp + 080h]
pop edi
mov dword ptr [eax], 0
pop esi
mov dword ptr [ecx], 0
mov byte ptr [edx], 0
pop ebp
add esp, 060h
ret
loc_43576b:
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 078h]
mov edx, dword ptr [esp + 074h]
mov dword ptr [eax], 03F800000h
mov eax, dword ptr [esp + 080h]
mov dword ptr [ecx], 0
mov dword ptr [edx], 0
mov byte ptr [eax], 0
loc_435793:
pop edi
loc_435794:
pop esi
pop ebp
add esp, 060h
ret
mov edi, edi
loc_43579c:
dd offset loc_434dc4
dd offset loc_434d61
dd offset loc_434ce5
dd offset loc_434d23
dd offset loc_434dd4
dd offset loc_434e30
dd offset loc_434db4
dd offset loc_434e49
dd offset loc_434e63
loc_4357c0:
db 00h,08h,01h,08h,08h,08h,02h,08h,08h,08h,03h,08h,08h,04h,08h,05h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,06h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,07h
db 07h,07h,07h,090h
loc_435804:
dd offset loc_435301
dd offset loc_43531f
loc_43580c:
db 00h,00h,01h,01h,00h,01h,00h,090h
loc_435814:
dd offset loc_435341
dd offset loc_435361
loc_43581c:
db 00h,00h,01h,01h,01h,00h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
