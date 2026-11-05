.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle24GetPlaneOrdnancePositionE13eOrdnanceType:near
extern _ZN8CVehicle26GetPlaneOrdnanceRateOfFireE13eOrdnanceType:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
public _ZN8CVehicle22FireHeatSeakingMissileEP7CEntity13eOrdnanceTypeb
public loc_6e05d9
public loc_6e05df
public loc_6e05ff
public loc_6e060c
public loc_6e0642
public loc_6e0682
public loc_6e0698
public loc_6e0782
public loc_6e0794
public loc_6e07a3
public loc_6e07bd
public loc_6e07c8
.text segment byte public use32 'CODE'
_ZN8CVehicle22FireHeatSeakingMissileEP7CEntity13eOrdnanceTypeb:
sub esp, 024h
push ebx
mov ebx, dword ptr [esp + 030h]
cmp ebx, 1
push esi
push edi
mov esi, ecx
jne short loc_6e05d9
mov edi, dword ptr [esi + 04FCh]
jmp short loc_6e05df
loc_6e05d9:
mov edi, dword ptr [esi + 0500h]
loc_6e05df:
mov al, byte ptr [esp + 03Ch]
test al, al
je short loc_6e05ff
push ebx
mov ecx, esi
call near ptr _ZN8CVehicle26GetPlaneOrdnanceRateOfFireE13eOrdnanceType
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, edi
cmp ecx, eax
jbe near ptr loc_6e07c8
loc_6e05ff:
mov edi, dword ptr [esi + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_6e060c
lea eax, [esi + 4]
loc_6e060c:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], ecx
push ebx
lea ecx, [esp + 01Ch]
push ecx
mov ecx, esi
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN8CVehicle24GetPlaneOrdnancePositionE13eOrdnanceType
fld dword ptr [esp + 018h]
mov cl, byte ptr [esi + 04A9h]
mov al, cl
shr al, 2
and al, 3
je short loc_6e0642
fchs
loc_6e0642:
test al, al
sete dl
shl dl, 2
xor dl, cl
and dl, 0Ch
xor dl, cl
mov byte ptr [esi + 04A9h], dl
fld dword ptr [esi + 04Ch]
fmul dword ptr [edi + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [edi + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6e0682
fld dword ptr ds:[fZero]
jmp short loc_6e0698
loc_6e0682:
fld dword ptr [esi + 04Ch]
fmul dword ptr [edi + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [edi + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
loc_6e0698:
fld st(0)
add edi, 010h
fmul dword ptr [edi]
fld st(1)
fmul dword ptr [edi + 4]
fstp dword ptr [esp + 028h]
fxch st(1)
fmul dword ptr [edi + 8]
fstp dword ptr [esp + 02Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [edi]
fxch st(1)
fadd st(0), st(2)
mov dword ptr [esp + 024h], eax
mov ecx, dword ptr [edi + 4]
mov eax, dword ptr [esp + 034h]
fstp dword ptr [esp + 018h]
push eax
fld dword ptr [esp + 020h]
mov dword ptr [esp + 02Ch], ecx
fadd st(0), st(1)
mov edx, dword ptr [edi + 8]
lea ecx, [esp + 028h]
push ecx
fstp st(2)
push 0
fstp st(0)
sub esp, 0Ch
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 044h]
mov dword ptr [esp + 044h], edx
fld dword ptr [esp + 024h]
mov edx, esp
fadd dword ptr [esp + 030h]
push 014h
push esi
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
mov dword ptr [edx], eax
fadd st(0), st(2)
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
fld dword ptr [esp + 034h]
mov dword ptr [edx + 4], ecx
fadd st(0), st(1)
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx + 8], eax
fstp st(0)
fstp st(0)
call near ptr _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_
mov ecx, dword ptr [esi + 0460h]
add esp, 020h
test ecx, ecx
je short loc_6e07a3
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6e07a3
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 0598h]
test eax, eax
jne short loc_6e0782
push eax
push 0A0h
push 0F0h
push eax
jmp short loc_6e0794
loc_6e0782:
cmp eax, 1
jne short loc_6e07a3
push 0
push 0A0h
push 0F0h
push eax
loc_6e0794:
call near ptr _ZN4CPad6GetPadEi
mov ecx, eax
add esp, 4
call near ptr _ZN4CPad10StartShakeEshj
loc_6e07a3:
cmp ebx, 1
jne short loc_6e07bd
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 04FCh], edx
pop edi
pop esi
pop ebx
add esp, 024h
ret 0Ch
loc_6e07bd:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0500h], eax
loc_6e07c8:
pop edi
pop esi
pop ebx
add esp, 024h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
