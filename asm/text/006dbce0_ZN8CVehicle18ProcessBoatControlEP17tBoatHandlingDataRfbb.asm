.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern CVector__MagnitudeSqr:near
extern CVector__Scale:near
extern CVector__Scale_0:near
extern CVector__Scale_1:near
extern CVector__Sub:near
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN10CPlayerPed18HandlePlayerBreathEbf:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN4CPad12GetHandBrakeEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZN9cBuoyancy19ProcessBuoyancyBoatEP8CVehiclefP7CVectorS3_b:near
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern __CIpow:near
extern __ftol2:near
extern _eh_handler_6dbce0:near
extern _vectorOpPlus:near
extern dotProduct:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern gravity:byte
extern mod_Buoyancy:byte
extern sub_6d2740:near
extern sub_6f2550:near
extern unk_858a48:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858c58:byte
extern unk_858c80:byte
extern unk_858cc4:byte
extern unk_858cdc:byte
extern unk_858ef4:byte
extern unk_858f08:byte
extern unk_858f30:byte
extern unk_858f40:byte
extern unk_859068:byte
extern unk_859aa4:byte
extern unk_863a4c:byte
extern unk_866cac:byte
extern unk_86c310:byte
extern unk_871658:byte
extern unk_871dbc:byte
extern unk_871dc0:byte
extern unk_871dc4:byte
extern unk_871dc8:byte
extern unk_871dcc:byte
extern unk_871dd0:byte
extern unk_871dd4:byte
extern unk_871dd8:byte
extern unk_871fb8:byte
extern unk_871fbc:byte
extern unk_c1c94c:byte
public _ZN8CVehicle18ProcessBoatControlEP17tBoatHandlingDataRfbb
public loc_6dbd46
public loc_6dbe2c
public loc_6dbea3
public loc_6dbeab
public loc_6dbef2
public loc_6dbf03
public loc_6dbf0a
public loc_6dbf89
public loc_6dbfa2
public loc_6dc00b
public loc_6dc0b1
public loc_6dc1aa
public loc_6dc1b8
public loc_6dc1c7
public loc_6dc1e0
public loc_6dc1e2
public loc_6dc265
public loc_6dc27a
public loc_6dc282
public loc_6dc2ac
public loc_6dc366
public loc_6dc396
public loc_6dc3f5
public loc_6dc420
public loc_6dc450
public loc_6dc4a5
public loc_6dc4ce
public loc_6dc4e7
public loc_6dc556
public loc_6dc559
public loc_6dc5f1
public loc_6dc5f9
public loc_6dc606
public loc_6dc63c
public loc_6dc657
public loc_6dc73c
public loc_6dc86d
public loc_6dc89c
public loc_6dc8b5
public loc_6dc8e4
public loc_6dc940
public loc_6dc944
public loc_6dc99d
public loc_6dc99f
public loc_6dc9cf
public loc_6dc9d5
public loc_6dc9d9
public loc_6dc9ff
public loc_6dca23
public loc_6dca31
public loc_6dcb2d
public loc_6dcb33
public loc_6dcb8f
public loc_6dcb9a
public loc_6dcc97
public loc_6dcd36
public loc_6dcd38
public loc_6dcd63
public loc_6dcd82
public loc_6dced0
public loc_6dcf4d
public loc_6dcfa7
public loc_6dcfc0
public loc_6dd071
public loc_6dd0a2
public loc_6dd0d0
public loc_6dd0df
public loc_6dd0ef
public loc_6dd110
.text segment byte public use32 'CODE'
_ZN8CVehicle18ProcessBoatControlEP17tBoatHandlingDataRfbb:
push -1
push offset _eh_handler_6dbce0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0108h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0594h]
push edi
xor edi, edi
cmp eax, 5
mov dword ptr [esp + 060h], 0
mov dword ptr [esp + 064h], 0
mov dword ptr [esp + 068h], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 054h], edi
jne short loc_6dbd46
mov dword ptr [esp + 054h], esi
loc_6dbd46:
mov eax, dword ptr [esp + 0130h]
push eax
mov eax, dword ptr [esi + 0A0h]
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 068h]
push edx
push eax
push esi
mov ecx, offset mod_Buoyancy
call near ptr _ZN9cBuoyancy19ProcessBuoyancyBoatEP8CVehiclefP7CVectorS3_b
test al, al
je near ptr loc_6dd0df
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_871fbc]
fcomp dword ptr [esp + 050h]
fnstsw ax
test ah, 5
jp near ptr loc_6dbef2
or dword ptr [esi + 040h], 0100h
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
mov byte ptr [esp + 013h], 1
fcomp dword ptr ds:[unk_871658]
fnstsw ax
test ah, 5
jp near ptr loc_6dbf03
fld dword ptr [esi + 044h]
fabs
fcomp qword ptr ds:[unk_859068]
fnstsw ax
test ah, 5
jp near ptr loc_6dbf03
fld dword ptr [esi + 048h]
fabs
fcomp qword ptr ds:[unk_859068]
fnstsw ax
test ah, 5
jp near ptr loc_6dbf03
mov dl, byte ptr [esi + 042Bh]
mov eax, dword ptr [esi + 0460h]
or dl, 040h
cmp eax, edi
mov byte ptr [esi + 042Bh], dl
je near ptr loc_6dbf0a
or dword ptr [eax + 040h], 08000000h
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6dbe2c
mov ecx, dword ptr [esi + 0460h]
push 03F800000h
push 1
call near ptr _ZN10CPlayerPed18HandlePlayerBreathEbf
jmp near ptr loc_6dbf0a
loc_6dbe2c:
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
push 3
push 035h
push ecx
push esi
lea ecx, [esp + 080h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 1
push edi
push edi
push 3
push 035h
push edx
push esi
lea ecx, [esp + 0C0h]
mov dword ptr [esp + 013Ch], edi
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
mov eax, dword ptr [esi + 0460h]
push eax
lea ecx, [esp + 0A8h]
mov byte ptr [esp + 0124h], 1
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_6dbea3
mov edx, dword ptr [esi + 0460h]
push 1
lea ecx, [esp + 0E0h]
push ecx
push edx
lea ecx, [esp + 078h]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
jmp short loc_6dbeab
loc_6dbea3:
mov byte ptr [esp + 0E6h], 1
loc_6dbeab:
mov eax, dword ptr [esi + 0460h]
mov eax, dword ptr [eax + 047Ch]
push edi
lea ecx, [esp + 0A8h]
push ecx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 0A4h]
mov byte ptr [esp + 0120h], 0
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 06Ch]
mov dword ptr [esp + 0120h], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
jmp short loc_6dbf0a
loc_6dbef2:
mov ecx, dword ptr [esi + 040h]
and ecx, 0FFFFFEFFh
mov byte ptr [esp + 013h], 0
mov dword ptr [esi + 040h], ecx
loc_6dbf03:
and byte ptr [esi + 042Bh], 0BFh
loc_6dbf0a:
cmp word ptr [esi + 022h], 01CCh
mov edx, dword ptr ds:[unk_c1c94c]
mov edi, dword ptr [esp + 060h]
mov ebp, dword ptr [esp + 064h]
mov ebx, dword ptr [esp + 068h]
mov dword ptr [esp + 05Ch], edx
jne short loc_6dbf89
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp short loc_6dbf89
fld dword ptr [esi + 044h]
fabs
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_6dbf89
fld dword ptr [esi + 048h]
fabs
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_6dbf89
mov edx, dword ptr ds:[unk_871dbc]
lea ecx, [esp + 048h]
push ecx
push edx
lea eax, [esp + 02Ch]
push eax
call near ptr CVector__Scale
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
jmp short loc_6dbfa2
loc_6dbf89:
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 04Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
loc_6dbfa2:
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov al, byte ptr [esp + 0130h]
test al, al
je short loc_6dc00b
fld dword ptr [esp + 048h]
sub esp, 0Ch
fmul dword ptr ds:[unk_871dd8]
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [eax + 4], ebp
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fld dword ptr [esp + 058h]
mov dword ptr [eax + 8], ebx
fmul dword ptr ds:[unk_871dd8]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
fstp dword ptr [esp + 030h]
fld dword ptr ds:[unk_871dd8]
mov eax, dword ptr [esp + 030h]
fmul dword ptr [esp + 068h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6dc00b:
cmp word ptr [esi + 022h], 01CCh
jne near ptr loc_6dc1e2
fld dword ptr [esi + 0498h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6dc0b1
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_871dc4]
fnstsw ax
test ah, 5
jp near ptr loc_6dc1e2
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 041h
jne near ptr loc_6dc1e2
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[unk_871dc8]
fnstsw ax
test ah, 5
jp near ptr loc_6dc1e2
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 08Ch]
fld dword ptr ds:[unk_871fb8]
fmul st(0), st(1)
fcomp dword ptr [esp + 050h]
fnstsw ax
test ah, 5
jp near ptr loc_6dc1e0
fld dword ptr ds:[unk_871dc0]
fmul st(0), st(1)
fmul dword ptr ds:[gravity]
fld dword ptr [esp + 050h]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_6dc1e2
loc_6dc0b1:
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 018h]
add eax, 020h
fmul dword ptr [esi + 090h]
sub esp, 0Ch
mov ecx, esp
sub esp, 0Ch
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871dcc]
fmul dword ptr [esp + 068h]
fld st(0)
fmul dword ptr [eax - 010h]
fstp dword ptr [esp + 02Ch]
fld st(0)
fmul dword ptr [eax - 0Ch]
fstp dword ptr [esp + 030h]
fmul dword ptr [eax - 8]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 030h]
mov ecx, esp
mov dword ptr [ecx], edx
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
fld dword ptr [esi + 04Ch]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [eax + 018h]
sub esp, 0Ch
fld dword ptr [esi + 048h]
mov byte ptr [esp + 01Fh], 0
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [eax + 010h]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fmul dword ptr ds:[unk_871dd0]
fmul dword ptr [esi + 08Ch]
fld st(0)
fmul dword ptr [eax + 010h]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
fld st(0)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fmul dword ptr [eax + 018h]
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr [esi + 0498h]
fcomp dword ptr ds:[fZero]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fnstsw ax
test ah, 044h
jp short loc_6dc1b8
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test edx, edx
jge short loc_6dc1aa
fadd dword ptr ds:[unk_858c54]
loc_6dc1aa:
fadd dword ptr ds:[unk_871dd4]
fstp dword ptr [esi + 0498h]
jmp short loc_6dc1e2
loc_6dc1b8:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_6dc1c7
fadd dword ptr ds:[unk_858c54]
loc_6dc1c7:
fcomp dword ptr [esi + 0498h]
fnstsw ax
test ah, 041h
jne short loc_6dc1e2
mov dword ptr [esi + 0498h], 0
jmp short loc_6dc1e2
loc_6dc1e0:
fstp st(0)
loc_6dc1e2:
mov al, byte ptr [esp + 0134h]
test al, al
mov ebp, dword ptr [esp + 0128h]
jne near ptr loc_6dc366
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_6dc366
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6dc366
cmp word ptr [esi + 022h], 01CCh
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
fmul dword ptr [ebp + 010h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858b8c]
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 049Ch]
jne short loc_6dc265
fadd dword ptr ds:[fOne]
fmulp st(1), st(0)
jmp short loc_6dc282
loc_6dc265:
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jne short loc_6dc27a
fmul dword ptr [esi + 049Ch]
jmp short loc_6dc282
loc_6dc27a:
fstp st(0)
fld dword ptr ds:[fZero]
loc_6dc282:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [ebp + 014h]
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[gravity]
fstp dword ptr [esp + 020h]
fcom dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_6dc2ac
fstp st(0)
fld dword ptr [esp + 020h]
loc_6dc2ac:
fld st(0)
sub esp, 0Ch
fmul dword ptr [ecx + 020h]
fstp dword ptr [esp + 020h]
mov edi, dword ptr [esp + 020h]
fld st(0)
fmul dword ptr [ecx + 024h]
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fmul dword ptr [ecx + 028h]
mov ecx, esp
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], ebp
fstp dword ptr [esp + 028h]
mov ebx, dword ptr [esp + 028h]
mov dword ptr [ecx + 8], ebx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov edx, dword ptr [esp + 0128h]
fld dword ptr [edx + 018h]
mov eax, dword ptr [esi + 014h]
fld st(0)
add eax, 010h
fmul dword ptr [eax]
sub esp, 0Ch
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr [eax + 8]
mov eax, esp
sub esp, 0Ch
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 078h]
fsub st(0), st(1)
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax], ecx
fstp st(0)
fld dword ptr [esp + 07Ch]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 080h]
mov edx, dword ptr [esp + 030h]
fsub dword ptr [esp + 044h]
mov dword ptr [eax + 4], edx
mov edx, esp
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 8], ecx
mov dword ptr [edx], edi
mov dword ptr [edx + 4], ebp
mov ecx, esi
mov dword ptr [edx + 8], ebx
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
mov ebp, dword ptr [esp + 0128h]
loc_6dc366:
test byte ptr [esi + 036h], 0F8h
mov dword ptr [esp + 020h], 0
jne short loc_6dc396
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je short loc_6dc396
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6dc396
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov dword ptr [esp + 020h], eax
loc_6dc396:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 028h]
mov dword ptr [esp + 034h], 03F800000h
fcomp dword ptr ds:[unk_871658]
fnstsw ax
test ah, 041h
jne near ptr loc_6dcb9a
fld dword ptr [esi + 049Ch]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
je short loc_6dc3f5
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fst dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne near ptr loc_6dcb9a
loc_6dc3f5:
mov edi, dword ptr [esp + 054h]
test edi, edi
je short loc_6dc450
mov al, byte ptr [esp + 013h]
test al, al
je short loc_6dc450
fld dword ptr [esp + 034h]
fcomp qword ptr ds:[unk_859068]
fnstsw ax
test ah, 041h
jne short loc_6dc450
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6dc420
lea eax, [esi + 4]
loc_6dc420:
mov edi, dword ptr [eax]
mov ebp, dword ptr [eax + 4]
mov ebx, dword ptr [eax + 8]
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esp + 054h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [eax + 4], ebp
mov dword ptr [eax + 8], ebx
call near ptr sub_6f2550
mov ebp, dword ptr [esp + 0128h]
mov edi, dword ptr [esp + 054h]
loc_6dc450:
test byte ptr [esi + 036h], 0F8h
mov dword ptr [esp + 038h], 03F800000h
jne near ptr loc_6dc4e7
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [esi + 048h]
add eax, 010h
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax]
faddp st(1), st(0)
fmul dword ptr [ecx + 0A8h]
mov ecx, dword ptr [esp + 020h]
fstp dword ptr [esp + 038h]
call near ptr _ZN4CPad12GetHandBrakeEv
test ax, ax
fld dword ptr [esp + 038h]
je short loc_6dc4a5
fmul dword ptr ds:[unk_858b8c]
loc_6dc4a5:
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fstp dword ptr [esp + 038h]
fstp st(0)
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6dc4ce
mov dword ptr [esp + 038h], 0
jmp short loc_6dc4e7
loc_6dc4ce:
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6dc4e7
mov dword ptr [esp + 038h], 03F800000h
loc_6dc4e7:
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [eax]
mov dword ptr [esp + 014h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], ecx
fld dword ptr [esp + 018h]
mov edx, dword ptr [eax + 8]
fmul dword ptr [ebp + 4]
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 01Ch], edx
fstp dword ptr [esp + 018h]
lea ecx, [esp + 014h]
fld dword ptr [esp + 01Ch]
push ecx
fmul dword ptr [ebp + 8]
push eax
lea edx, [esp + 02Ch]
push edx
fstp dword ptr [esp + 028h]
mov dword ptr [esp + 020h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esi + 014h]
add esp, 0Ch
test eax, eax
je short loc_6dc556
add eax, 030h
jmp short loc_6dc559
loc_6dc556:
lea eax, [esi + 4]
loc_6dc559:
fld dword ptr [esp + 014h]
push 0
fadd dword ptr [eax]
push 1
lea ecx, [esp + 03Ch]
push ecx
fstp dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 048h]
fld dword ptr [esp + 024h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 028h]
fadd dword ptr [eax + 8]
mov eax, dword ptr [esp + 04Ch]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 044h]
mov edx, dword ptr [esp + 050h]
fmul dword ptr [esi + 0494h]
push edx
push eax
push ecx
fchs
fld st(0)
fsin
fstp dword ptr [esp + 070h]
fcos
fstp dword ptr [esp + 048h]
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
fld dword ptr [esp + 05Ch]
fsub dword ptr ds:[unk_858b8c]
add esp, 018h
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 5
jp near ptr loc_6dcb8f
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 044h]
fadd dword ptr ds:[unk_858b8c]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6dc5f1
mov dword ptr [esp + 034h], 03F800000h
jmp short loc_6dc5f9
loc_6dc5f1:
fld st(0)
fmul st(0), st(1)
fstp dword ptr [esp + 034h]
loc_6dc5f9:
test edi, edi
fstp st(0)
je short loc_6dc606
or byte ptr [edi + 05ACh], 2
loc_6dc606:
fld dword ptr [esi + 049Ch]
xor bl, bl
fabs
fcom dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne near ptr loc_6dc940
cmp word ptr [esi + 022h], 01CCh
je near ptr loc_6dc940
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_6dc63c
mov bl, 1
loc_6dc63c:
fld dword ptr [esi + 0494h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 0494h]
fnstsw ax
test ah, 5
jp short loc_6dc657
fchs
loc_6dc657:
fld dword ptr [esp + 058h]
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esi + 08Ch]
fchs
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 024h]
push ecx
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esi + 0384h]
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [edx + 07Ch]
mov edx, dword ptr [esi + 049Ch]
push ecx
push 042200000h
push edx
lea ecx, [esp + 034h]
push ecx
push eax
lea edx, [esp + 0124h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
push eax
mov eax, dword ptr [esp + 054h]
push eax
lea ecx, [esp + 010Ch]
push ecx
call near ptr CVector__Scale
add esp, 018h
push eax
lea edx, [esp + 0ACh]
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea eax, [esp + 09Ch]
push eax
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 08Ch]
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea edx, [esp + 074h]
push edx
call near ptr CVector__Scale_0
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 050h], eax
fld dword ptr [esp + 050h]
fcomp dword ptr ds:[unk_858cc4]
add esp, 0Ch
mov dword ptr [esp + 03Ch], ecx
mov dword ptr [esp + 040h], edx
fnstsw ax
test ah, 041h
jne short loc_6dc73c
fld dword ptr ds:[unk_858f08]
fsub dword ptr [esp + 044h]
fld st(0)
fmul st(0), st(1)
fadd dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 044h]
fstp st(0)
loc_6dc73c:
mov al, byte ptr [esp + 0134h]
test al, al
jne near ptr loc_6dc86d
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 074h]
push eax
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ebp + 0Ch]
add ecx, 020h
push ecx
push edx
lea eax, [esp + 074h]
push eax
call near ptr CVector__Scale
push eax
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 094h]
push edx
call near ptr CVector__Sub
mov edi, eax
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push eax
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 0ACh]
push edx
call near ptr CVector__Scale_0
mov edx, dword ptr [edi]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
fld dword ptr [esp + 040h]
mov edi, dword ptr [esi + 014h]
fmul dword ptr [edi + 4]
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esp + 044h]
mov edx, dword ptr [esi + 0384h]
fmul dword ptr [edi + 8]
push ecx
push edi
push ecx
faddp st(1), st(0)
lea eax, [esp + 078h]
fld dword ptr [esp + 048h]
fmul dword ptr [edi]
faddp st(1), st(0)
fmul dword ptr [edx + 028h]
fchs
fstp dword ptr [esp]
push eax
call near ptr CVector__Scale
add esp, 0Ch
push eax
lea ecx, [esp + 0A0h]
push ecx
call near ptr CVector__Scale_0
add edi, 020h
mov ecx, dword ptr [edi]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [edi + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
jmp short loc_6dc8e4
loc_6dc86d:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6dc89c
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 040h]
loc_6dc89c:
fld dword ptr [esp + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6dc8b5
mov dword ptr [esp + 044h], 0
loc_6dc8b5:
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 074h]
push eax
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_6dc8e4:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6dc944
test byte ptr [esi + 036h], 0F8h
jne short loc_6dc944
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [eax]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esi + 014h]
lea ecx, [esp + 024h]
push ecx
mov dword ptr [esp + 030h], eax
push edx
lea eax, [esp + 074h]
push eax
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 038h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
add esp, 0Ch
jmp short loc_6dc944
loc_6dc940:
fstp st(0)
mov bl, 1
loc_6dc944:
mov al, byte ptr [esp + 0134h]
test al, al
jne near ptr loc_6dcb9a
test bl, bl
je near ptr loc_6dcb9a
mov edi, dword ptr [esi + 014h]
lea ecx, [edi + 010h]
push ecx
lea edx, [esi + 044h]
push edx
call near ptr dotProduct
mov eax, dword ptr [esi + 0384h]
fmul dword ptr [eax + 0A4h]
add esp, 8
fstp dword ptr [esp + 030h]
fld dword ptr [esi + 090h]
fmul dword ptr ds:[unk_858c58]
fld dword ptr [esp + 030h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6dc99d
fstp dword ptr [esp + 030h]
jmp short loc_6dc99f
loc_6dc99d:
fstp st(0)
loc_6dc99f:
fld dword ptr [esi + 049Ch]
fabs
fcom dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_6dc9d9
fld dword ptr ds:[unk_866cac]
mov al, byte ptr [esi + 036h]
test al, 0F8h
fsub st(0), st(1)
fmul dword ptr [esp + 030h]
jne short loc_6dc9cf
fmul dword ptr ds:[unk_863a4c]
jmp short loc_6dc9d5
loc_6dc9cf:
fmul dword ptr ds:[unk_858c80]
loc_6dc9d5:
fstp dword ptr [esp + 030h]
loc_6dc9d9:
fstp st(0)
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6dc9ff
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6dca23
loc_6dc9ff:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6dca31
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6dca31
loc_6dca23:
fld dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 030h]
loc_6dca31:
mov ecx, dword ptr [esp + 030h]
fld dword ptr [esp + 058h]
push ecx
fchs
lea edx, [esp + 028h]
fstp dword ptr [esp + 028h]
push edx
lea eax, [esp + 074h]
push eax
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
call near ptr CVector__Scale_0
push eax
lea ecx, [esp + 090h]
push edi
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [esp + 04Ch]
push eax
push edx
lea eax, [esp + 0ACh]
push eax
call near ptr CVector__Scale
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 060h], ecx
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 064h], edx
push ecx
lea edx, [esp + 064h]
mov dword ptr [esp + 06Ch], eax
push edx
lea eax, [esp + 098h]
push eax
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
add esp, 024h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 074h]
push eax
call near ptr CVector__Scale_0
mov edx, dword ptr [esp + 020h]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
fld dword ptr ds:[unk_858c58]
fcomp dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_6dcb2d
fld dword ptr ds:[unk_858c58]
jmp short loc_6dcb33
loc_6dcb2d:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
loc_6dcb33:
fdiv dword ptr [esp + 038h]
mov edi, dword ptr [esi + 014h]
push edi
lea edx, [esp + 070h]
fmul dword ptr [esp + 034h]
fmul dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858f30]
fstp dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 038h]
push ecx
push edx
call near ptr CVector__Scale
add edi, 020h
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
jmp short loc_6dcb9a
loc_6dcb8f:
test edi, edi
je short loc_6dcb9a
and byte ptr [edi + 05ACh], 0FDh
loc_6dcb9a:
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [ecx + 0C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6dcc97
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 024h]
push edx
add eax, 010h
push eax
lea ecx, [esp + 01Ch]
push ecx
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 03F800000h
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 024h]
fmul dword ptr [esi + 048h]
mov edx, dword ptr [esi + 0384h]
fld dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
fmul dword ptr [esi + 04Ch]
mov ecx, esp
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fmul dword ptr [edx + 0C0h]
mov dword ptr [esp + 028h], eax
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 068h]
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_858b1c]
fld dword ptr [esp + 024h]
fchs
fld dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858c24]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fchs
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
fld dword ptr [esp + 024h]
mov dword ptr [ecx], edx
fmul st(0), st(1)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 028h]
mov eax, dword ptr [esp + 034h]
fmul st(0), st(1)
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 8], edx
fstp st(0)
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_6dcc97:
test byte ptr [esi + 036h], 0F8h
jne near ptr loc_6dcd38
mov ecx, dword ptr [esp + 020h]
call near ptr _ZN4CPad12GetHandBrakeEv
test ax, ax
je near ptr loc_6dcd38
mov ecx, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6dcd36
mov eax, dword ptr [esi + 0384h]
fmul dword ptr [eax + 0BCh]
sub esp, 0Ch
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 068h]
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_858ef4]
fld st(0)
fmul dword ptr [ecx + 010h]
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
fld st(0)
fmul dword ptr [ecx + 014h]
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
fmul dword ptr [ecx + 018h]
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
jmp short loc_6dcd38
loc_6dcd36:
fstp st(0)
loc_6dcd38:
mov bl, byte ptr [esp + 013h]
test bl, bl
je short loc_6dcd63
mov al, byte ptr [esp + 0134h]
test al, al
jne short loc_6dcd63
mov al, byte ptr [esp + 0130h]
test al, al
jne short loc_6dcd63
mov eax, dword ptr [esp + 05Ch]
push eax
push ebp
mov ecx, esi
call near ptr sub_6d2740
loc_6dcd63:
cmp word ptr [esi + 022h], 01CCh
jne short loc_6dcd82
fld dword ptr [esi + 0498h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6dced0
loc_6dcd82:
mov al, byte ptr [esp + 0130h]
test al, al
jne near ptr loc_6dced0
fld dword ptr [ebp + 030h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fstp dword ptr [esp + 024h]
fld dword ptr [ebp + 034h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fstp dword ptr [esp + 028h]
fld dword ptr [ebp + 038h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
mov eax, dword ptr [esi + 014h]
push eax
lea edi, [esi + 050h]
lea ecx, [esp + 070h]
push edi
fstp dword ptr [esp + 034h]
push ecx
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov ecx, dword ptr [eax]
mov edx, edi
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
fld dword ptr [edi]
fld st(0)
mov eax, dword ptr [esi + 014h]
fmulp st(1), st(0)
push edi
push eax
lea ecx, [esp + 080h]
fmul dword ptr ds:[unk_858c4c]
push ecx
fadd dword ptr ds:[fOne]
fdivr dword ptr [esp + 03Ch]
fmul dword ptr [edi]
fsub dword ptr [edi]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 040h]
fmul dword ptr [esi + 054h]
fstp dword ptr [esi + 054h]
fld dword ptr [esp + 044h]
fmul dword ptr [esi + 058h]
fstp dword ptr [esi + 058h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
fld dword ptr [esp + 038h]
fmul dword ptr [esi + 090h]
mov dword ptr [edi], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ecx
mov edx, dword ptr [eax + 8]
fld st(0)
mov dword ptr [edi + 8], edx
mov edi, dword ptr [esi + 014h]
fmul dword ptr [edi + 020h]
lea eax, [esi + 0A4h]
push eax
push edi
fstp dword ptr [esp + 034h]
lea ecx, [esp + 08Ch]
push ecx
fld st(0)
fmul dword ptr [edi + 024h]
fstp dword ptr [esp + 03Ch]
fmul dword ptr [edi + 028h]
fstp dword ptr [esp + 040h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [edi + 010h]
fadd dword ptr [eax]
add esp, 018h
mov edx, esp
sub esp, 0Ch
fstp dword ptr [esp + 03Ch]
fld dword ptr [edi + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 040h]
fld dword ptr [edi + 018h]
mov ecx, dword ptr [esp + 040h]
fadd dword ptr [eax + 8]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6dced0:
mov eax, dword ptr [esp + 012Ch]
fld dword ptr [esp + 05Ch]
fsub dword ptr [eax]
fmul dword ptr ds:[unk_859aa4]
call near ptr __ftol2
mov edi, eax
mov al, byte ptr [esp + 0134h]
test al, al
jne near ptr loc_6dd071
test bl, bl
je near ptr loc_6dd071
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6dd071
movsx edx, di
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
fst dword ptr [esp + 020h]
fmul dword ptr [ebp + 01Ch]
fst dword ptr [esp + 058h]
fcomp dword ptr ds:[unk_858a48]
fnstsw ax
test ah, 041h
jne short loc_6dcf4d
mov eax, dword ptr [esp + 058h]
push eax
push 063h
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_6dcf4d:
cmp di, 0C8h
jle near ptr loc_6dd071
lea ebp, [esi + 044h]
mov ecx, ebp
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
call near ptr CVector__MagnitudeSqr
fmul dword ptr [esp + 020h]
mov ebx, dword ptr [esi + 0384h]
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esi + 04Ch]
fcomp dword ptr [ebx + 094h]
fnstsw ax
test ah, 041h
jne short loc_6dcfa7
fld dword ptr [ebx + 094h]
fsub dword ptr [esi + 04Ch]
fstp dword ptr [esp + 01Ch]
loc_6dcfa7:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6dcfc0
mov dword ptr [esp + 01Ch], 0
loc_6dcfc0:
mov eax, dword ptr [esi + 014h]
lea edi, [eax + 010h]
push edi
push ebp
call near ptr dotProduct
fstp dword ptr [esp + 4]
fld dword ptr [esp + 028h]
add esp, 4
fmul dword ptr [ebx + 098h]
push edi
push ecx
lea ecx, [esp + 010Ch]
fmul dword ptr ds:[unk_86c310]
fstp dword ptr [esp]
push ecx
call near ptr CVector__Scale
add esp, 0Ch
push eax
lea edx, [esp + 0FCh]
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 018h]
call near ptr _vectorOpPlus
mov eax, dword ptr [esi + 08Ch]
push eax
lea ecx, [esp + 018h]
call near ptr CVector__Scale_1
mov edi, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], ebx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov eax, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 064h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [edx + 4], ecx
sub esp, 0Ch
mov dword ptr [edx + 8], eax
mov ecx, esp
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], ebx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6dd071:
mov eax, dword ptr [esp + 054h]
test eax, eax
je short loc_6dd0a2
mov ecx, dword ptr [esp + 048h]
lea edx, [eax + 0630h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 050h]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 012Ch]
mov dword ptr [ecx], edx
jmp short loc_6dd0ef
loc_6dd0a2:
mov ecx, dword ptr [esi + 0590h]
test ecx, ecx
jne short loc_6dd0d0
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 048h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 04Ch]
faddp st(1), st(0)
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esi + 0950h]
loc_6dd0d0:
mov edx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 012Ch]
mov dword ptr [ecx], edx
jmp short loc_6dd0ef
loc_6dd0df:
and dword ptr [esi + 040h], 0FFFFFEFFh
mov eax, dword ptr [esp + 054h]
mov byte ptr [esp + 013h], 0
loc_6dd0ef:
test eax, eax
je short loc_6dd110
mov dl, byte ptr [eax + 05ACh]
mov bl, byte ptr [esp + 013h]
mov cl, byte ptr [eax + 05ACh]
xor dl, bl
and dl, 1
xor cl, dl
mov byte ptr [eax + 05ACh], cl
loc_6dd110:
mov ecx, dword ptr [esp + 0118h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0114h
ret 010h
db 090h,090h,090h,090h,090h
.text ends
end
