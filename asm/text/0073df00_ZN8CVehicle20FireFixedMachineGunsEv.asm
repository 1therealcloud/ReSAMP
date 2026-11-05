.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z22FireOneInstantHitRoundP7CVectorS0_i:near
extern _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWeapon16DoTankDoomAimingEP7CEntityS1_P7CVectorS3_:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _rand:near
extern fOne:byte
extern unk_858b1c:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_859f00:byte
public _ZN8CVehicle20FireFixedMachineGunsEv
public loc_73df4b
public loc_73e231
.text segment byte public use32 'CODE'
_ZN8CVehicle20FireFixedMachineGunsEv:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esp, 03Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 04D4h]
add eax, 096h
cmp edx, eax
jbe near ptr loc_73e231
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fld dword ptr ds:[unk_858b1c]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_73df4b
fstp st(0)
fld dword ptr ds:[unk_858b1c]
loc_73df4b:
fdivr dword ptr ds:[fOne]
mov dword ptr [esp + 020h], 040200000h
mov eax, dword ptr [esp + 020h]
push edi
mov dword ptr [esp + 030h], eax
lea eax, [esp + 02Ch]
mov dword ptr [esi + 04D4h], edx
push eax
mov dword ptr [esp + 024h], 040000000h
mov edx, dword ptr [esp + 024h]
push ecx
mov dword ptr [esp + 030h], 03F800000h
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [esp + 030h]
lea ecx, [esp + 040h]
push ecx
mov dword ptr [esp + 040h], edx
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 014h]
mov edx, dword ptr [eax]
fmul dword ptr ds:[unk_858b34]
mov dword ptr [esp + 02Ch], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 030h], ecx
mov edx, dword ptr [eax + 8]
fst dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
mov dword ptr [esp + 034h], edx
fmul dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fxch st(1)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
fld dword ptr [esp + 030h]
mov dword ptr [esp + 020h], eax
fadd st(0), st(1)
fstp dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 048h]
fstp st(0)
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 034h]
fstp dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 028h], edx
call near ptr _rand
mov edi, eax
call near ptr _rand
and eax, 0FFh
sub eax, 080h
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
and edi, 0FFh
sub edi, 080h
mov dword ptr [esp + 018h], edi
fmul dword ptr ds:[unk_859f00]
fstp dword ptr [esp + 044h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859f00]
fstp dword ptr [esp + 048h]
call near ptr _rand
and eax, 0FFh
sub eax, 080h
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b38]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 048h]
mov edx, dword ptr [esi + 0460h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
lea eax, [esp + 020h]
push eax
fadd st(0), st(1)
lea ecx, [esp + 030h]
push ecx
fstp dword ptr [esp + 030h]
push edx
push esi
fstp st(0)
call near ptr _ZN7CWeapon16DoTankDoomAimingEP7CEntityS1_P7CVectorS3_
push 0Fh
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 044h]
push ecx
call near ptr _Z22FireOneInstantHitRoundP7CVectorS0_i
mov dword ptr [esp + 060h], 0C0000000h
mov edx, dword ptr [esp + 060h]
mov dword ptr [esp + 064h], 040200000h
mov eax, dword ptr [esp + 064h]
mov dword ptr [esp + 054h], edx
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 054h]
push edx
push eax
mov dword ptr [esp + 070h], 03F800000h
mov ecx, dword ptr [esp + 070h]
lea eax, [esp + 068h]
push eax
mov dword ptr [esp + 068h], ecx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 044h]
mov ecx, dword ptr [eax]
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 054h], ecx
fadd dword ptr [esp + 054h]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 058h], edx
mov eax, dword ptr [eax + 8]
fstp dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 06Ch]
fadd dword ptr [esp + 058h]
mov dword ptr [esp + 05Ch], eax
mov dword ptr [esp + 048h], ecx
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 070h]
fstp dword ptr [esp + 074h]
mov eax, dword ptr [esp + 074h]
mov dword ptr [esp + 04Ch], edx
mov dword ptr [esp + 050h], eax
call near ptr _rand
mov edi, eax
call near ptr _rand
and eax, 0FFh
sub eax, 080h
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
and edi, 0FFh
sub edi, 080h
mov dword ptr [esp + 044h], edi
fmul dword ptr ds:[unk_859f00]
fstp dword ptr [esp + 06Ch]
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_859f00]
fstp dword ptr [esp + 070h]
call near ptr _rand
and eax, 0FFh
sub eax, 080h
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b38]
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 048h]
mov eax, dword ptr [esi + 0460h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 070h]
lea ecx, [esp + 048h]
fadd dword ptr [esp + 04Ch]
push ecx
lea edx, [esp + 058h]
push edx
fstp dword ptr [esp + 054h]
push eax
push esi
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 060h]
call near ptr _ZN7CWeapon16DoTankDoomAimingEP7CEntityS1_P7CVectorS3_
add esp, 044h
push 0Fh
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 028h]
push edx
call near ptr _Z22FireOneInstantHitRoundP7CVectorS0_i
add esp, 0Ch
push esi
push 01Fh
push 095h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical
dec byte ptr [esi + 04ABh]
pop edi
jne short loc_73e231
mov byte ptr [esi + 04ABh], 014h
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0578h
mov dword ptr [esi + 04D4h], eax
loc_73e231:
pop esi
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
