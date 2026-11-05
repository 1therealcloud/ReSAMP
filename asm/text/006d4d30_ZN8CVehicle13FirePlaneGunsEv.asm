.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb:near
extern _ZN7CWeaponC2E11eWeaponTypei:near
extern _ZN8CVehicle15GetPlaneNumGunsEv:near
extern _ZN8CVehicle16DoPlaneGunFireFXEP7CWeaponR7CVectorS3_i:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern sub_6d40e0:near
extern sub_6d4290:near
public _ZN8CVehicle13FirePlaneGunsEv
public loc_6d4d82
public loc_6d4d8e
public loc_6d4d9f
public loc_6d4dd8
public loc_6d4de2
public loc_6d4de7
public loc_6d4f9d
public loc_6d4fb8
public loc_6d4fdb
public loc_6d500c
public loc_6d501e
public loc_6d502d
public loc_6d5037
public loc_6d5053
public loc_6d5055
public loc_6d505c
public loc_6d5070
.text segment byte public use32 'CODE'
_ZN8CVehicle13FirePlaneGunsEv:
sub esp, 05Ch
push esi
mov esi, ecx
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
test eax, eax
db 0Fh,084h,012h,03h,00h,00h ; je 0x6d5055
call near ptr sub_6d40e0
mov edx, dword ptr [esi + 04D4h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, edx
cmp ecx, eax
db 0Fh,086h,0F7h,02h,00h,00h ; jbe 0x6d5055
movsx eax, word ptr [esi + 022h]
add eax, 0FFFFFE57h
cmp eax, 097h
db 0Fh,087h,0E3h,02h,00h,00h ; ja 0x6d5055
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d5070]
dd offset loc_6d5070
push ebx
push edi
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d505c]
dd offset loc_6d505c
loc_6d4d82:
xor bl, bl
mov dword ptr [esp + 0Ch], 0A0h
jmp short loc_6d4de2
loc_6d4d8e:
mov edi, 01Fh
xor bl, bl
mov dword ptr [esp + 0Ch], 05Ch
jmp short loc_6d4de7
loc_6d4d9f:
mov cl, byte ptr [esi + 04A9h]
mov al, cl
inc al
xor al, cl
and al, 3
xor al, cl
mov cl, al
and cl, 3
cmp cl, 2
mov edi, 01Fh
mov bl, 1
mov dword ptr [esp + 0Ch], 0E0h
mov byte ptr [esi + 04A9h], al
jbe short loc_6d4de7
and al, 0FCh
mov byte ptr [esi + 04A9h], al
jmp short loc_6d4de7
loc_6d4dd8:
mov bl, 1
mov dword ptr [esp + 0Ch], 080h
loc_6d4de2:
mov edi, 026h
loc_6d4de7:
push ebp
mov ebp, dword ptr [esi + 014h]
push 01388h
push edi
lea ecx, [esp + 058h]
call near ptr _ZN7CWeaponC2E11eWeaponTypei
xor edx, edx
mov dl, byte ptr [esi + 04A9h]
lea eax, [esp + 020h]
mov ecx, esi
and edx, 3
push edx
push eax
call near ptr sub_6d4290
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 03Ch]
fstp dword ptr [esp + 030h]
push ebp
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edx
fmul dword ptr [esi + 048h]
fstp dword ptr [esp + 03Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esp + 040h]
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 040h]
fadd dword ptr [eax + 8]
add esp, 0Ch
fld dword ptr [esp + 030h]
push 0
fadd dword ptr [eax + 4]
push 0
fld dword ptr [esp + 034h]
push 0
fadd dword ptr [eax]
push 0
push 0
lea eax, [esp + 028h]
fstp dword ptr [esp + 028h]
push eax
lea ecx, [esp + 02Ch]
push ecx
fstp dword ptr [esp + 034h]
push esi
lea ecx, [esp + 070h]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb
test bl, bl
je near ptr loc_6d4f9d
xor edx, edx
mov dl, byte ptr [esi + 04A9h]
lea eax, [esp + 014h]
lea ecx, [esp + 020h]
and edx, 3
shl edx, 1
push edx
push eax
push ecx
lea edx, [esp + 05Ch]
push edx
mov ecx, esi
call near ptr _ZN8CVehicle16DoPlaneGunFireFXEP7CWeaponR7CVectorS3_i
xor eax, eax
mov al, byte ptr [esi + 04A9h]
lea ecx, [esp + 038h]
and eax, 3
push eax
push ecx
mov ecx, esi
call near ptr sub_6d4290
mov edx, dword ptr [eax]
mov dword ptr [esp + 020h], edx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax + 4]
fchs
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 8]
fstp dword ptr [esp + 020h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
lea eax, [esp + 020h]
fmul dword ptr [esi + 044h]
push eax
lea ecx, [esp + 048h]
push ebp
fstp dword ptr [esp + 034h]
push ecx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 034h], edx
fmul dword ptr [esi + 048h]
fstp dword ptr [esp + 03Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esp + 040h]
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 038h]
fadd dword ptr [eax]
add esp, 0Ch
push 0
push 0
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
fld dword ptr [esp + 038h]
push 0
fadd dword ptr [eax + 4]
push 0
push 0
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 048h]
fadd dword ptr [eax + 8]
mov eax, dword ptr [esp + 050h]
mov dword ptr [esp + 028h], edx
lea edx, [esp + 028h]
mov dword ptr [esp + 02Ch], eax
push edx
fstp dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 058h]
lea eax, [esp + 02Ch]
push eax
mov dword ptr [esp + 038h], ecx
push esi
lea ecx, [esp + 070h]
call near ptr _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb
xor ecx, ecx
mov cl, byte ptr [esi + 04A9h]
and ecx, 3
lea edx, [ecx + ecx*1 + 1]
push edx
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 05Ch]
push edx
jmp short loc_6d4fb8
loc_6d4f9d:
xor eax, eax
mov al, byte ptr [esi + 04A9h]
lea ecx, [esp + 014h]
lea edx, [esp + 020h]
and eax, 3
push eax
push ecx
push edx
lea eax, [esp + 05Ch]
push eax
loc_6d4fb8:
mov ecx, esi
call near ptr _ZN8CVehicle16DoPlaneGunFireFXEP7CWeaponR7CVectorS3_i
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 040h
pop ebp
jne short loc_6d4fdb
mov edx, dword ptr [esp + 0Ch]
push 0
push edx
push 0F0h
push 0
jmp short loc_6d501e
loc_6d4fdb:
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je short loc_6d502d
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6d502d
mov eax, dword ptr [esi + 0460h]
mov eax, dword ptr [eax + 0598h]
test eax, eax
jne short loc_6d500c
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
push 0F0h
push eax
jmp short loc_6d501e
loc_6d500c:
cmp eax, 1
jne short loc_6d502d
mov edx, dword ptr [esp + 0Ch]
push 0
push edx
push 0F0h
push eax
loc_6d501e:
call near ptr _ZN4CPad6GetPadEi
mov ecx, eax
add esp, 4
call near ptr _ZN4CPad10StartShakeEshj
loc_6d502d:
cmp edi, 026h
jne short loc_6d5037
mov edi, 01Fh
loc_6d5037:
push esi
push edi
push 095h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 04D4h], eax
loc_6d5053:
pop edi
pop ebx
loc_6d5055:
pop esi
add esp, 05Ch
ret
mov edi, edi
loc_6d505c:
dd offset loc_6d4d82
dd offset loc_6d4d8e
dd offset loc_6d4d9f
dd offset loc_6d4dd8
dd offset loc_6d5053
loc_6d5070:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,01h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,01h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,02h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,01h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,01h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,03h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,00h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,03h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
