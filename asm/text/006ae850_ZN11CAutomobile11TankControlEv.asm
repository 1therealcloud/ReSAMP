.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CVector__Scale:near
extern CVector__Scale_0:near
extern CVector__Sub:near
extern CWeapon__AddGunshell:near
extern _Pi:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _Z13FindPlayerPedi:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical:near
extern _ZN4CPad14CarGunJustDownEv:near
extern _ZN4CPad15GetCarGunUpDownEv:near
extern _ZN4CPad18GetCarGunLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4Fx_c15TriggerTankFireER7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb:near
extern _ZN7CWeapon16DoTankDoomAimingEP7CEntityS1_P7CVectorS3_:near
extern _ZN7CWeaponC2E11eWeaponTypei:near
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _max_0:near
extern _minusPi:byte
extern _twoPi:byte
extern _vectorOpPlus:near
extern fOne:byte
extern g_fx:byte
extern unk_858b34:byte
extern unk_858b88:byte
extern unk_858cec:byte
extern unk_858fe4:byte
extern unk_859918:byte
extern unk_859998:byte
extern unk_871068:byte
extern unk_87106c:byte
extern unk_871070:byte
extern unk_871074:byte
extern unk_871078:byte
extern unk_87107c:byte
extern unk_871080:byte
extern unk_8d316c:byte
extern unk_8d318c:byte
extern unk_8d3190:byte
extern unk_8d3194:byte
extern unk_8d31a4:byte
extern unk_8d31a8:byte
extern unk_8d31ac:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6f32c:byte
extern unk_b7ce84:byte
extern unk_c1c208:byte
extern unk_c1c20c:byte
extern unk_c1c210:byte
public _ZN11CAutomobile11TankControlEv
public loc_6ae9bf
public loc_6aeac2
public loc_6aeadf
public loc_6aeb12
public loc_6aeb2f
public loc_6aeb62
public loc_6aeb7f
public loc_6aeb8b
public loc_6aebdf
public loc_6aebe5
public loc_6aebeb
public loc_6aec0c
public loc_6aec25
public loc_6aec2b
public loc_6aec4e
public loc_6aec95
public loc_6aecdd
public loc_6aecdf
public loc_6aeda9
public loc_6aedac
public loc_6aee2b
public loc_6aeead
public loc_6aeeb9
public loc_6aeebc
public loc_6af087
public loc_6af0ab
public loc_6af0fa
.text segment byte public use32 'CODE'
_ZN11CAutomobile11TankControlEv:
sub esp, 08Ch
push esi
mov esi, ecx
mov ax, word ptr [esi + 022h]
cmp ax, 0234h
push edi
jne near ptr loc_6ae9bf
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 040h
jne near ptr loc_6ae9bf
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad14CarGunJustDownEv
test ax, ax
je near ptr loc_6af0fa
mov edx, dword ptr [esi + 04D4h]
mov ecx, dword ptr ds:[unk_8d316c]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, ecx
cmp eax, edx
jbe near ptr loc_6af0fa
push 01388h
push 026h
lea ecx, [esp + 070h]
call near ptr _ZN7CWeaponC2E11eWeaponTypei
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
mov ecx, dword ptr ds:[unk_8d31a8]
mov eax, dword ptr ds:[unk_8d31a4]
mov edx, dword ptr ds:[unk_8d31ac]
fstp dword ptr [esp + 8]
mov dword ptr [esp + 034h], ecx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
lea ecx, [esp + 030h]
fmul dword ptr [esi + 048h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 014h]
push ecx
fstp dword ptr [esp + 010h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 03Ch], edx
fmul dword ptr [esi + 04Ch]
push eax
lea edx, [esp + 04Ch]
push edx
fstp dword ptr [esp + 01Ch]
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 014h]
fadd dword ptr [eax]
add esp, 0Ch
push 1
push 0
fstp dword ptr [esp + 020h]
push 0
fld dword ptr [esp + 018h]
push 0
fadd dword ptr [eax + 4]
push 0
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 030h]
fadd dword ptr [eax + 8]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 048h], ecx
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 048h]
push ecx
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 03Ch]
push esi
lea ecx, [esp + 088h]
mov dword ptr [esp + 058h], edx
call near ptr _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb
push 03CCCCCCDh
lea edx, [esp + 040h]
push edx
lea eax, [esp + 038h]
push eax
push esi
lea ecx, [esp + 078h]
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 050h], 03DCCCCCDh
call near ptr CWeapon__AddGunshell
push esi
push 026h
push 091h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 04D4h], ecx
pop edi
pop esi
add esp, 08Ch
ret
loc_6ae9bf:
test byte ptr [esi + 036h], 0F8h
jne near ptr loc_6af0fa
cmp ax, 01B0h
jne near ptr loc_6af0fa
mov al, byte ptr ds:[_ZN10CGameLogic9GameStateE]
test al, al
jne near ptr loc_6af0fa
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je near ptr loc_6af0fa
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6af0fa
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edi, eax
test edi, edi
je near ptr loc_6af0fa
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 012h
jne near ptr loc_6aeb8b
lea edx, [eax + unk_b6f32c]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esi + 014h]
push eax
lea eax, [esp + 0Ch]
mov dword ptr [esp + 010h], ecx
push eax
lea ecx, [esp + 04Ch]
push ecx
mov dword ptr [esp + 01Ch], edx
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov edx, dword ptr [eax]
mov dword ptr [esp + 014h], edx
fld dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 4]
fchs
mov dword ptr [esp + 018h], ecx
fld dword ptr [esp + 018h]
fpatan
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], edx
add esp, 0Ch
fld dword ptr [esp + 010h]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fsqrt
fxch st(1)
fxch st(1)
fpatan
fadd dword ptr ds:[unk_871068]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi + 094Ch]
fadd dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_6aeac2
fsub dword ptr ds:[_twoPi]
jmp short loc_6aeadf
loc_6aeac2:
fld dword ptr [esi + 094Ch]
fsub dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6aeadf
fadd dword ptr ds:[_twoPi]
loc_6aeadf:
fld st(0)
fsub dword ptr [esi + 094Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_87106c]
fstp dword ptr [esp + 014h]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_6aeb12
fstp st(0)
fstp st(0)
fld dword ptr [esp + 014h]
fadd dword ptr [esi + 094Ch]
jmp short loc_6aeb2f
loc_6aeb12:
fld dword ptr [esp + 014h]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6aeb2f
fstp st(0)
fld dword ptr [esi + 094Ch]
fsub dword ptr [esp + 014h]
loc_6aeb2f:
fstp dword ptr [esi + 094Ch]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esi + 0950h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871070]
fstp dword ptr [esp + 014h]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_6aeb62
fstp st(0)
fld dword ptr [esp + 014h]
jmp short loc_6aebdf
loc_6aeb62:
fld dword ptr [esp + 014h]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6aeb7f
fld dword ptr [esi + 0950h]
fsub dword ptr [esp + 014h]
jmp short loc_6aebe5
loc_6aeb7f:
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esi + 0950h], eax
jmp short loc_6aebeb
loc_6aeb8b:
mov ecx, edi
call near ptr _ZN4CPad18GetCarGunLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 03Ch], ecx
mov ecx, edi
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_87106c]
fmul dword ptr ds:[unk_858b88]
fsubr dword ptr [esi + 094Ch]
fstp dword ptr [esi + 094Ch]
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx edx, ax
mov dword ptr [esp + 03Ch], edx
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871070]
fmul dword ptr ds:[unk_858b88]
loc_6aebdf:
fadd dword ptr [esi + 0950h]
loc_6aebe5:
fstp dword ptr [esi + 0950h]
loc_6aebeb:
fld dword ptr [esi + 094Ch]
fcomp dword ptr ds:[_minusPi]
fld dword ptr [esi + 094Ch]
fnstsw ax
test ah, 5
jp short loc_6aec0c
fadd dword ptr ds:[_twoPi]
jmp short loc_6aec25
loc_6aec0c:
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_6aec2b
fld dword ptr [esi + 094Ch]
fsub dword ptr ds:[_twoPi]
loc_6aec25:
fstp dword ptr [esi + 094Ch]
loc_6aec2b:
fld dword ptr [esi + 0950h]
fcomp dword ptr ds:[unk_871074]
fnstsw ax
test ah, 041h
jne short loc_6aec4e
mov eax, dword ptr ds:[unk_871074]
mov dword ptr [esi + 0950h], eax
jmp near ptr loc_6aecdf
loc_6aec4e:
fld dword ptr [esi + 094Ch]
fcomp dword ptr ds:[unk_858fe4]
fnstsw ax
test ah, 041h
je short loc_6aec95
fld dword ptr [esi + 094Ch]
fcomp dword ptr ds:[unk_859998]
fnstsw ax
test ah, 5
jnp short loc_6aec95
fld dword ptr [esi + 0950h]
fcomp dword ptr ds:[unk_871078]
fnstsw ax
test ah, 5
jp short loc_6aecdf
mov ecx, dword ptr ds:[unk_871078]
mov dword ptr [esi + 0950h], ecx
jmp short loc_6aecdf
loc_6aec95:
fld dword ptr [esi + 094Ch]
push ecx
fcos
fmul dword ptr ds:[unk_859918]
fstp dword ptr [esp]
push 0BF800000h
call near ptr _max_0
fld dword ptr ds:[unk_87107c]
fsub dword ptr ds:[unk_871078]
add esp, 8
fmulp st(1), st(0)
fsubr dword ptr ds:[unk_871078]
fcom dword ptr [esi + 0950h]
fnstsw ax
test ah, 041h
jne short loc_6aecdd
fstp dword ptr [esi + 0950h]
jmp short loc_6aecdf
loc_6aecdd:
fstp st(0)
loc_6aecdf:
mov ecx, edi
call near ptr _ZN4CPad14CarGunJustDownEv
test ax, ax
je near ptr loc_6af0fa
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul eax, eax, 0190h
mov edx, dword ptr [eax + unk_b7ce84]
lea eax, [eax + unk_b7ce84]
add edx, 0320h
cmp ecx, edx
jbe near ptr loc_6af0fa
mov dword ptr [eax], ecx
fld dword ptr [esi + 094Ch]
fchs
mov eax, dword ptr [esi + 014h]
fsin
lea ecx, [esp + 030h]
push ecx
push eax
lea edx, [esp + 04Ch]
push edx
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi + 094Ch]
fcos
fstp dword ptr [esp + 040h]
fld dword ptr [esi + 0950h]
fsin
fstp dword ptr [esp + 044h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 03Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 040h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 044h], eax
mov eax, dword ptr [esi + 06A0h]
add esp, 0Ch
test eax, eax
je near ptr loc_6aee2b
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [eax + 030h]
add eax, 030h
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 014h]
add esp, 4
test eax, eax
je short loc_6aeda9
add eax, 030h
jmp short loc_6aedac
loc_6aeda9:
lea eax, [esi + 4]
loc_6aedac:
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 04Ch]
push edx
call near ptr CVector__Sub
mov ecx, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 018h], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [eax]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 050h]
push ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 8], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push eax
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 014h], edx
push ecx
lea edx, [esp + 04Ch]
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 01Ch]
call near ptr _vectorOpPlus
jmp near ptr loc_6aeead
loc_6aee2b:
fld dword ptr [esi + 094Ch]
mov ecx, dword ptr [esi + 014h]
fsin
lea eax, [esp + 8]
push eax
push ecx
lea edx, [esp + 04Ch]
push edx
fld dword ptr [esi + 094Ch]
fcos
fld dword ptr ds:[unk_c1c208]
fmul st(0), st(1)
fld st(2)
fmul dword ptr ds:[unk_c1c20c]
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fmul dword ptr ds:[unk_c1c20c]
fxch st(1)
fmul dword ptr ds:[unk_c1c208]
faddp st(1), st(0)
fld dword ptr ds:[unk_c1c210]
fsub dword ptr ds:[fOne]
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_8d318c]
fstp dword ptr [esp + 014h]
fld dword ptr ds:[unk_8d3190]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_8d3194]
fadd st(0), st(1)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fstp st(0)
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
loc_6aeead:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6aeeb9
add eax, 030h
jmp short loc_6aeebc
loc_6aeeb9:
lea eax, [esi + 4]
loc_6aeebc:
push eax
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 04Ch]
push ecx
call near ptr CVector__Sub
fld dword ptr ds:[unk_871080]
fmul dword ptr [esi + 08Ch]
mov edi, eax
mov edx, eax
mov eax, dword ptr [edx]
mov dword ptr [esp + 014h], eax
mov ecx, dword ptr [edx + 4]
add esp, 0Ch
lea eax, [esp + 030h]
push eax
push ecx
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp]
mov edx, dword ptr [edx + 8]
lea ecx, [esp + 058h]
push ecx
mov dword ptr [esp + 01Ch], edx
call near ptr CVector__Scale
mov ecx, dword ptr [edi]
add esp, 0Ch
push 1
sub esp, 0Ch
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
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b34]
mov eax, dword ptr [esi + 0460h]
fld dword ptr [esp + 034h]
lea ecx, [esp + 024h]
fmul dword ptr ds:[unk_858b34]
push ecx
fld dword ptr [esp + 03Ch]
lea edx, [esp + 01Ch]
fmul dword ptr ds:[unk_858b34]
push edx
push eax
push esi
fstp dword ptr [esp + 068h]
fxch st(1)
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 038h]
fstp st(0)
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 068h]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN7CWeapon16DoTankDoomAimingEP7CEntityS1_P7CVectorS3_
push 0
push 0
push 1
push 1
push 1
mov dword ptr [esp + 060h], 0
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], esi
push 1
push 1
push 1
lea ecx, [esp + 06Ch]
push ecx
lea edx, [esp + 09Ch]
push edx
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 054h]
push ecx
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
mov eax, dword ptr [esp + 07Ch]
add esp, 040h
test eax, eax
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], 0
je near ptr loc_6af087
fld dword ptr [esp + 068h]
mov edx, dword ptr [esp + 068h]
fsub dword ptr [esp + 018h]
mov eax, dword ptr [esp + 06Ch]
fld dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 070h]
fsub dword ptr [esp + 01Ch]
mov dword ptr [esp + 024h], edx
fld dword ptr [esp + 070h]
mov dword ptr [esp + 028h], eax
fsub dword ptr [esp + 020h]
push 0
push 0BF800000h
mov dword ptr [esp + 034h], ecx
fstp dword ptr [esp + 060h]
fxch st(1)
push 1
fmul dword ptr ds:[unk_858cec]
push 0
sub esp, 0Ch
mov edx, esp
fstp dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858cec]
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858cec]
fld dword ptr [esp + 084h]
fsub dword ptr [esp + 060h]
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
fld dword ptr [esp + 044h]
mov dword ptr [edx], eax
fsub st(0), st(2)
fstp dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 044h]
fld dword ptr [esp + 048h]
mov dword ptr [edx + 4], ecx
fsub st(0), st(1)
fstp dword ptr [esp + 048h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [edx + 8], eax
fstp st(0)
fstp st(0)
jmp short loc_6af0ab
loc_6af087:
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 028h]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
loc_6af0ab:
push 0Ah
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
push 0
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 040h]
add esp, 028h
lea eax, [esp + 05Ch]
push eax
fstp dword ptr [esp + 060h]
lea ecx, [esp + 01Ch]
fld dword ptr [esp + 02Ch]
push ecx
fsub dword ptr [esp + 024h]
mov ecx, offset g_fx
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 06Ch]
call near ptr _ZN4Fx_c15TriggerTankFireER7CVectorS1_
loc_6af0fa:
pop edi
pop esi
add esp, 08Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
