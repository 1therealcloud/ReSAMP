.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern TheText:byte
extern _Z13FindPlayerPedi:near
extern _ZN11CWeaponInfo17GetSkillStatIndexE11eWeaponType:near
extern _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CClock10CurrentDayE:byte
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern __floor:near
extern __ftol2:near
extern aCurwskl:byte
extern aDay_D:byte
extern aFeh_sta:byte
extern aStat021:byte
extern aStat022:byte
extern aStat023:byte
extern aStat025:byte
extern aStat068:byte
extern aStat225:byte
extern fVehicleLODDistance:byte
extern gString:byte
extern sprintf:near
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858970:byte
extern unk_858a10:byte
extern unk_858b1c:byte
extern unk_858b3c:byte
extern unk_858b48:byte
extern unk_858c20:byte
extern unk_858c80:byte
extern unk_858cb0:byte
extern unk_858cdc:byte
extern unk_858f98:byte
extern unk_858f9c:byte
extern unk_85951c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85991c:byte
extern unk_86532c:byte
extern unk_865374:byte
extern unk_866bec:byte
extern unk_b6f065:byte
extern unk_b78eb4:byte
extern unk_b78f40:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud14DrawVitalStatsEv
public loc_5896a1
public loc_589780
public loc_589834
public loc_5898d7
public loc_589b50
public loc_589bdb
public loc_589c0b
public loc_589c95
public loc_589cbf
public loc_58a155
.text segment byte public use32 'CODE'
_ZN4CHud14DrawVitalStatsEv:
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
sub esp, 028h
cmp al, 1
je near ptr loc_58a155
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne near ptr loc_58a155
push ebx
push ebp
push esi
push edi
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov edi, dword ptr [ecx + eax*1 + 05A0h]
add esp, 4
cmp edi, 020h
mov dword ptr [esp + 018h], edi
jne short loc_5896a1
mov dword ptr [esp + 018h], 01Ch
mov edi, dword ptr [esp + 018h]
loc_5896a1:
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
add esp, 8
push 0FFh
push 0E1h
push 0E1h
push 0E1h
lea ecx, [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85951c]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
push 0
call near ptr _ZN5CFont19SetRightJustifyWrapEf
push 1
call near ptr _ZN5CFont15SetProportionalEh
fild dword ptr ds:[unk_c17044]
add esp, 0Ch
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_85862c]
fmul st(0), st(1)
fadd dword ptr ds:[unk_858a10]
call near ptr __ftol2
fmul dword ptr ds:[unk_85991c]
fadd dword ptr ds:[unk_858a10]
mov ebx, eax
call near ptr __ftol2
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858c80]
mov dword ptr [esp + 020h], eax
call near ptr __ftol2
mov esi, eax
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov ecx, dword ptr [ecx + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne near ptr loc_589834
cmp edi, 016h
jl short loc_589780
cmp edi, 020h
jle near ptr loc_589834
loc_589780:
fild dword ptr ds:[unk_c17048]
push 0BEh
fld dword ptr ds:[unk_859524]
push 0
push 0
fmul st(0), st(1)
push 0
fld dword ptr ds:[unk_865374]
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 038h], 042200000h
fmul st(0), st(1)
fsubr st(0), st(2)
fld st(1)
fmul dword ptr ds:[unk_858b48]
fadd st(0), st(1)
fstp dword ptr [esp + 044h]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858f98]
fadd dword ptr ds:[unk_858a10]
fstp dword ptr [esp + 040h]
fxch st(1)
fmul dword ptr ds:[unk_86532c]
fadd st(0), st(1)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fstp st(0)
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push 1
push 0
push edx
push 0
push offset aFeh_sta
lea eax, [esp + 03Ch]
push eax
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fld dword ptr ds:[unk_865374]
fmul st(0), st(1)
fsubr st(0), st(2)
fxch st(1)
fmul dword ptr ds:[unk_858b48]
db 0DCh,0C0h ; fadd st(0), st(0)
jmp near ptr loc_5898d7
loc_589834:
fild dword ptr ds:[unk_c17048]
push 0BEh
fld dword ptr ds:[unk_859524]
push 0
push 0
fmul st(0), st(1)
push 0
fld dword ptr ds:[unk_865374]
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 038h], 042200000h
fmul st(0), st(1)
fsubr st(0), st(2)
fst dword ptr [esp + 044h]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858f98]
fadd dword ptr ds:[unk_858a10]
fstp dword ptr [esp + 040h]
fxch st(1)
fmul dword ptr ds:[unk_86532c]
fadd st(0), st(1)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fstp st(0)
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push 1
push 0
push ecx
push 0
push offset aFeh_sta
lea edx, [esp + 03Ch]
push edx
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fld dword ptr ds:[unk_865374]
fmul st(0), st(1)
fsubr st(0), st(2)
fxch st(1)
fmul dword ptr ds:[unk_858b48]
loc_5898d7:
faddp st(1), st(0)
call near ptr __ftol2
fstp st(0)
push 1
mov edi, eax
call near ptr _ZN5CFont12SetFontStyleEh
push 1
call near ptr _ZN5CFont14SetOrientationEh
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858f9c]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
add esp, 8
push 0FFh
push 0E1h
push 0E1h
push 0E1h
lea ecx, [esp + 02Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
push 0
call near ptr _ZN5CFont7SetEdgeEa
movsx edi, di
mov dword ptr [esp + 01Ch], edi
movsx ecx, bx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 018h]
add esp, 8
fild dword ptr [esp + 01Ch]
push offset aStat068
mov ecx, offset TheText
fstp dword ptr [esp + 020h]
call near ptr _ZN5CText3GetEPKc
mov edx, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 01Ch]
push eax
push edx
push ebx
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 0
push 0
push 0
push 0
lea ecx, [esp + 024h]
call near ptr _ZN5CRGBAC2Ehhhh
push 0FFh
push 0C8h
push 0C8h
push 0C8h
lea ecx, [esp + 034h]
mov ebp, eax
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [ebp]
mov eax, dword ptr [eax]
movsx ecx, word ptr [esp + 020h]
push edx
push eax
push 1
mov dword ptr [esp + 02Ch], ecx
push 0
fild dword ptr [esp + 030h]
push 0
push 040h
movsx esi, si
fstp dword ptr [esp + 034h]
call near ptr _ZN6CStats12GetStatValueEt
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fVehicleLODDistance]
push eax
call near ptr __ftol2
lea ecx, [esi + edi*1]
mov edi, dword ptr [esp + 038h]
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
push eax
push ecx
fstp dword ptr [esp]
push edi
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
fild dword ptr ds:[unk_c17048]
add esp, 028h
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858b48]
fadd dword ptr [esp + 010h]
call near ptr __ftol2
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov ebp, eax
mov eax, dword ptr [edx + _ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
je near ptr loc_589b50
movsx ebp, bp
mov dword ptr [esp + 014h], ebp
push offset aStat225
fild dword ptr [esp + 018h]
mov ecx, offset TheText
fstp dword ptr [esp + 014h]
call near ptr _ZN5CText3GetEPKc
mov ecx, dword ptr [esp + 010h]
push eax
push ecx
push ebx
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 0
push 0
push 0
push 0
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
push 0FFh
push 0C8h
push 0C8h
push 0C8h
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [edx]
mov edx, dword ptr [eax]
push ecx
push edx
push 1
push 0
push 0
push 0E1h
call near ptr _ZN6CStats12GetStatValueEt
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fVehicleLODDistance]
push eax
call near ptr __ftol2
push eax
lea eax, [esi + ebp*1]
mov dword ptr [esp + 040h], eax
fild dword ptr [esp + 040h]
jmp near ptr loc_589c95
loc_589b50:
mov eax, dword ptr [esp + 018h]
cmp eax, 016h
jl near ptr loc_589cbf
cmp eax, 020h
jg near ptr loc_589cbf
movsx ecx, bp
mov dword ptr [esp + 014h], ecx
push offset aCurwskl
fild dword ptr [esp + 018h]
mov ecx, offset TheText
fstp dword ptr [esp + 014h]
call near ptr _ZN5CText3GetEPKc
mov edx, dword ptr [esp + 010h]
push eax
push edx
push ebx
call near ptr _ZN5CFont11PrintStringEffPc
mov eax, dword ptr [esp + 024h]
push eax
call near ptr _ZN11CWeaponInfo17GetSkillStatIndexE11eWeaponType
fld dword ptr [eax*4 + unk_b78eb4]
sub eax, 045h
fmul dword ptr [eax*4 + unk_b78f40]
lea ebp, [eax*4 + unk_b78f40]
add eax, 045h
push eax
fstp dword ptr [esp + 030h]
call near ptr _ZN6CStats12GetStatValueEt
fcom dword ptr ds:[unk_866bec]
add esp, 014h
fnstsw ax
test ah, 041h
jne short loc_589bdb
fstp st(0)
mov dword ptr [esp + 018h], 03F800000h
jmp short loc_589c0b
loc_589bdb:
fld dword ptr [ebp]
fmul dword ptr ds:[unk_858b1c]
fadd st(0), st(1)
fdiv dword ptr [esp + 01Ch]
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
push ecx
fstp st(0)
call near ptr __floor
fmul dword ptr [esp + 020h]
add esp, 4
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [esp + 018h]
loc_589c0b:
push 0
push 0
push 0
push 0
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
push 0FFh
push 0C8h
push 0C8h
push 0C8h
lea ecx, [esp + 02Ch]
mov ebp, eax
call near ptr _ZN5CRGBAC2Ehhhh
fld dword ptr [esp + 018h]
mov edx, dword ptr [ebp]
fmul dword ptr ds:[unk_858628]
mov eax, dword ptr [eax]
push edx
push eax
push 1
push 0
push 0
push ecx
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fVehicleLODDistance]
push eax
call near ptr __ftol2
mov ecx, dword ptr [esp + 030h]
lea edx, [esi + ecx*1]
mov dword ptr [esp + 03Ch], edx
fild dword ptr [esp + 03Ch]
push eax
loc_589c95:
push ecx
fstp dword ptr [esp]
push edi
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
fild dword ptr ds:[unk_c17048]
add esp, 028h
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858b48]
fadd dword ptr [esp + 010h]
call near ptr __ftol2
mov ebp, eax
loc_589cbf:
movsx ebp, bp
mov dword ptr [esp + 014h], ebp
push offset aStat022
fild dword ptr [esp + 018h]
mov ecx, offset TheText
fstp dword ptr [esp + 014h]
call near ptr _ZN5CText3GetEPKc
push eax
mov eax, dword ptr [esp + 014h]
push eax
push ebx
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 0
push 0
push 0
push 0
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
push 0FFh
push 0C8h
push 0C8h
push 0C8h
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [eax]
push edx
push eax
push 1
push 0
push 0
push 016h
call near ptr _ZN6CStats12GetStatValueEt
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fVehicleLODDistance]
push eax
call near ptr __ftol2
lea ecx, [esi + ebp*1]
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
push eax
push ecx
fstp dword ptr [esp]
push edi
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
fild dword ptr ds:[unk_c17048]
add esp, 028h
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858b48]
fadd dword ptr [esp + 010h]
call near ptr __ftol2
movsx ebp, ax
mov dword ptr [esp + 014h], ebp
push offset aStat023
fild dword ptr [esp + 018h]
mov ecx, offset TheText
fstp dword ptr [esp + 014h]
call near ptr _ZN5CText3GetEPKc
mov edx, dword ptr [esp + 010h]
push eax
push edx
push ebx
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 0
push 0
push 0
push 0
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
push 0FFh
push 0C8h
push 0C8h
push 0C8h
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [eax]
push edx
push eax
push 1
push 0
push 0
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fVehicleLODDistance]
push eax
call near ptr __ftol2
lea ecx, [esi + ebp*1]
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
push eax
push ecx
fstp dword ptr [esp]
push edi
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
fild dword ptr ds:[unk_c17048]
add esp, 028h
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858b48]
fadd dword ptr [esp + 010h]
call near ptr __ftol2
movsx ebp, ax
mov dword ptr [esp + 014h], ebp
push offset aStat021
fild dword ptr [esp + 018h]
mov ecx, offset TheText
fstp dword ptr [esp + 014h]
call near ptr _ZN5CText3GetEPKc
mov edx, dword ptr [esp + 010h]
push eax
push edx
push ebx
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 0
push 0
push 0
push 0
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
push 0FFh
push 0C8h
push 0C8h
push 0C8h
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [eax]
push edx
push eax
push 1
push 0
push 0
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fVehicleLODDistance]
push eax
call near ptr __ftol2
lea ecx, [esi + ebp*1]
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
push eax
push ecx
fstp dword ptr [esp]
push edi
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
fild dword ptr ds:[unk_c17048]
add esp, 028h
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858b48]
fadd dword ptr [esp + 010h]
call near ptr __ftol2
movsx ebp, ax
mov dword ptr [esp + 014h], ebp
push offset aStat025
fild dword ptr [esp + 018h]
mov ecx, offset TheText
fstp dword ptr [esp + 014h]
call near ptr _ZN5CText3GetEPKc
mov edx, dword ptr [esp + 010h]
push eax
push edx
push ebx
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 0
push 0
push 0
push 0
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
push 0FFh
push 0C8h
push 0C8h
push 0C8h
lea ecx, [esp + 02Ch]
mov ebx, eax
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [ebx]
mov edx, dword ptr [eax]
push ecx
push edx
push 1
push 0
push 0
push 019h
call near ptr _ZN6CStats12GetStatValueEt
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fVehicleLODDistance]
push eax
call near ptr __ftol2
add esi, ebp
mov dword ptr [esp + 03Ch], esi
fild dword ptr [esp + 03Ch]
push eax
push ecx
fstp dword ptr [esp]
push edi
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[unk_858b48]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr ds:[unk_858b3c]
faddp st(1), st(0)
fadd dword ptr [esp + 038h]
call near ptr __ftol2
push 3
mov esi, eax
call near ptr _ZN5CFont12SetFontStyleEh
push 2
call near ptr _ZN5CFont14SetOrientationEh
fild dword ptr ds:[unk_c17048]
add esp, 028h
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858cb0]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 1
call near ptr _ZN5CFont7SetEdgeEa
add esp, 0Ch
push 0FFh
push 0C8h
push 0C8h
push 0C8h
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
movzx edx, byte ptr ds:[_ZN6CClock10CurrentDayE]
push edx
push offset aDay_D
push offset gString
call near ptr sprintf
add esp, 010h
push offset gString
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
movsx eax, si
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858970]
fadd dword ptr ds:[unk_858a10]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
loc_58a155:
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
