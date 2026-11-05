.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWeapon14FireProjectileEP7CEntityP7CVectorS1_S3_f:near
extern _ZN7CWeaponC2E11eWeaponTypei:near
extern _ZN8CVehicle24GetPlaneOrdnancePositionE13eOrdnanceType:near
extern _ZN8CVehicle26GetPlaneOrdnanceRateOfFireE13eOrdnanceType:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern fZero:byte
public _ZN8CVehicle19FireUnguidedMissileE13eOrdnanceTypeb
public loc_6d5129
public loc_6d512f
public loc_6d514f
public loc_6d5168
public loc_6d51b3
public loc_6d51c9
public loc_6d52bf
public loc_6d52d5
public loc_6d53a3
public loc_6d53b5
public loc_6d53c4
public loc_6d53dd
public loc_6d53e9
.text segment byte public use32 'CODE'
_ZN8CVehicle19FireUnguidedMissileE13eOrdnanceTypeb:
sub esp, 04Ch
push ebx
mov ebx, dword ptr [esp + 054h]
cmp ebx, 1
push esi
push edi
mov esi, ecx
jne short loc_6d5129
mov edi, dword ptr [esi + 04FCh]
jmp short loc_6d512f
loc_6d5129:
mov edi, dword ptr [esi + 0500h]
loc_6d512f:
mov al, byte ptr [esp + 060h]
test al, al
je short loc_6d514f
push ebx
mov ecx, esi
call near ptr _ZN8CVehicle26GetPlaneOrdnanceRateOfFireE13eOrdnanceType
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, edi
cmp ecx, eax
jbe near ptr loc_6d53e9
loc_6d514f:
movsx eax, word ptr [esi + 022h]
sub eax, 01A9h
je short loc_6d5168
sub eax, 05Fh
je short loc_6d5168
sub eax, 038h
jne near ptr loc_6d53e9
loc_6d5168:
push 01388h
push 023h
lea ecx, [esp + 044h]
call near ptr _ZN7CWeaponC2E11eWeaponTypei
push ebx
lea eax, [esp + 010h]
push eax
mov ecx, esi
call near ptr _ZN8CVehicle24GetPlaneOrdnancePositionE13eOrdnanceType
fld dword ptr [esi + 04Ch]
mov ecx, dword ptr [esi + 014h]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6d51b3
fld dword ptr ds:[fZero]
jmp short loc_6d51c9
loc_6d51b3:
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
loc_6d51c9:
fld st(0)
lea edx, [esp + 0Ch]
fmul dword ptr [ecx + 010h]
push edx
fld st(1)
push ecx
fmul dword ptr [ecx + 014h]
lea eax, [esp + 038h]
push eax
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr [ecx + 018h]
fstp dword ptr [esp + 038h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 02Ch]
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 024h]
fadd dword ptr [eax]
add esp, 0Ch
push 0
push 0
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 024h]
push 0
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 034h]
fadd dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
lea ecx, [esp + 018h]
push ecx
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 03Ch]
push esi
lea ecx, [esp + 050h]
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], eax
call near ptr _ZN7CWeapon14FireProjectileEP7CEntityP7CVectorS1_S3_f
push ebx
lea edx, [esp + 034h]
push edx
mov ecx, esi
call near ptr _ZN8CVehicle24GetPlaneOrdnancePositionE13eOrdnanceType
mov ecx, dword ptr [eax]
mov dword ptr [esp + 0Ch], ecx
fld dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 4]
fchs
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [eax + 8]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 04Ch]
mov dword ptr [esp + 014h], eax
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6d52bf
fld dword ptr ds:[fZero]
jmp short loc_6d52d5
loc_6d52bf:
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
loc_6d52d5:
fld st(0)
lea edx, [esp + 0Ch]
fmul dword ptr [ecx + 010h]
push edx
fld st(1)
push ecx
fmul dword ptr [ecx + 014h]
lea eax, [esp + 038h]
push eax
fstp dword ptr [esp + 028h]
fxch st(1)
fmul dword ptr [ecx + 018h]
fstp dword ptr [esp + 02Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 038h]
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 030h]
fadd dword ptr [eax]
add esp, 0Ch
push 0
push 0
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
push 0
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 038h]
mov edx, dword ptr [esp + 028h]
fadd dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
lea ecx, [esp + 018h]
push ecx
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
push esi
lea ecx, [esp + 050h]
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], eax
call near ptr _ZN7CWeapon14FireProjectileEP7CEntityP7CVectorS1_S3_f
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je short loc_6d53c4
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6d53c4
mov edx, dword ptr [esi + 0460h]
mov eax, dword ptr [edx + 0598h]
test eax, eax
jne short loc_6d53a3
push eax
push 0A0h
push 0F0h
push eax
jmp short loc_6d53b5
loc_6d53a3:
cmp eax, 1
jne short loc_6d53c4
push 0
push 0A0h
push 0F0h
push eax
loc_6d53b5:
call near ptr _ZN4CPad6GetPadEi
mov ecx, eax
add esp, 4
call near ptr _ZN4CPad10StartShakeEshj
loc_6d53c4:
cmp ebx, 1
jne short loc_6d53dd
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
pop edi
mov dword ptr [esi + 04FCh], eax
pop esi
pop ebx
add esp, 04Ch
ret 8
loc_6d53dd:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0500h], ecx
loc_6d53e9:
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
