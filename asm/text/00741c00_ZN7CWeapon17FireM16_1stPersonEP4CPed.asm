.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CBirds13HandleGunShotEPK7CVectorS2_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld14bIncludeBikersE:byte
extern _ZN6CWorld16bIncludeCarTyresE:byte
extern _ZN6CWorld16bIncludeDeadPedsE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN7CWeapon14DoBulletImpactEP7CEntityS1_P7CVectorS3_P9CColPointi:near
extern _ZN7CWeapon27TargetWeaponRangeMultiplierEP7CEntityS1_:near
extern _ZN7CWeapon31CheckForShootingVehicleOccupantEPP7CEntityP9CColPoint11eWeaponTypeRK7CVectorS8_:near
extern _ZN8CShadows20GunShotSetsOilOnFireEPK7CVectorS2_:near
extern __ftol2:near
extern _rand:near
extern unk_858978:byte
extern unk_858b3c:byte
extern unk_858c24:byte
extern unk_858f00:byte
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_871260:byte
extern unk_872c78:byte
extern unk_872c80:byte
extern unk_872c88:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6f248:byte
extern unk_b6f258:byte
extern unk_b6f32c:byte
extern unk_b6f330:byte
extern unk_b6f334:byte
extern unk_b6f338:byte
public _ZN7CWeapon17FireM16_1stPersonEP4CPed
public loc_741c5f
public loc_741da6
public loc_741e18
public loc_741e1c
public loc_741e48
public loc_741e5d
public loc_741e67
public loc_741e6f
public loc_741e9b
public loc_741ea9
public loc_741f56
public loc_741f6d
public loc_741fbb
.text segment byte public use32 'CODE'
_ZN7CWeapon17FireM16_1stPersonEP4CPed:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov ax, word ptr [eax + unk_b6f1a8]
sub esp, 064h
db 066h,03Dh,022h,00h ; cmp ax, 0x22
push ebp
mov ebp, ecx
je short loc_741c5f
db 066h,03Dh,07h,00h ; cmp ax, 7
je short loc_741c5f
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je short loc_741c5f
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_741c5f
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je short loc_741c5f
db 066h,03Dh,02Ah,00h ; cmp ax, 0x2a
je short loc_741c5f
db 066h,03Dh,027h,00h ; cmp ax, 0x27
je short loc_741c5f
db 066h,03Dh,028h,00h ; cmp ax, 0x28
je short loc_741c5f
db 066h,03Dh,034h,00h ; cmp ax, 0x34
je short loc_741c5f
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
je short loc_741c5f
xor al, al
pop ebp
add esp, 064h
ret 4
loc_741c5f:
mov ecx, dword ptr [ebp]
push ebx
push esi
push edi
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov esi, eax
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
lea edx, [eax + unk_b6f338]
mov ecx, dword ptr [edx]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
mov edi, dword ptr [esp + 080h]
fld dword ptr [esi + 8]
mov byte ptr ds:[_ZN6CWorld16bIncludeDeadPedsE], 1
fld dword ptr [eax + unk_b6f32c]
mov byte ptr ds:[_ZN6CWorld16bIncludeCarTyresE], 1
fmul dword ptr ds:[unk_858b3c]
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], 1
fld dword ptr [eax + unk_b6f330]
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edi
fmul dword ptr ds:[unk_858b3c]
fld dword ptr [eax + unk_b6f334]
fmul dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 040h]
fxch st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 044h]
fmul st(0), st(1)
fld dword ptr [esp + 040h]
fmul st(0), st(2)
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
fld dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], eax
fadd st(0), st(1)
lea eax, [esp + 02Ch]
push eax
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
fstp st(0)
mov dword ptr [esp + 034h], ecx
fstp st(0)
lea ecx, [esp + 024h]
fld dword ptr [esp + 02Ch]
push ecx
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 048h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [esp + 03Ch], edx
call near ptr _ZN6CBirds13HandleGunShotEPK7CVectorS2_
lea edx, [esp + 034h]
push edx
lea eax, [esp + 02Ch]
push eax
call near ptr _ZN8CShadows20GunShotSetsOilOnFireEPK7CVectorS2_
push 1
xor ebx, ebx
push ebx
push ebx
push 1
push 1
push 1
push 1
push 1
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 084h]
push edx
lea eax, [esp + 064h]
push eax
lea ecx, [esp + 05Ch]
push ecx
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 048h
test al, al
je short loc_741da6
mov ecx, dword ptr [ebp]
lea edx, [esp + 024h]
push edx
lea eax, [esp + 01Ch]
push eax
push ecx
lea edx, [esp + 054h]
push edx
lea eax, [esp + 020h]
push eax
call near ptr _ZN7CWeapon31CheckForShootingVehicleOccupantEPP7CEntityP9CColPoint11eWeaponTypeRK7CVectorS8_
add esp, 014h
loc_741da6:
mov eax, dword ptr [esp + 010h]
cmp eax, ebx
mov byte ptr ds:[_ZN6CWorld16bIncludeDeadPedsE], bl
mov byte ptr ds:[_ZN6CWorld16bIncludeCarTyresE], bl
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], bl
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebx
je short loc_741e1c
fld dword ptr [esp + 048h]
mov ecx, dword ptr [esi + 8]
fsub dword ptr [esp + 018h]
push edi
fld dword ptr [esp + 050h]
push eax
fsub dword ptr [esp + 024h]
mov dword ptr [esp + 080h], ecx
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 01Ch]
call near ptr _ZN7CWeapon27TargetWeaponRangeMultiplierEP7CEntityS1_
fmul dword ptr [esp + 080h]
add esp, 8
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_741e18
xor eax, eax
mov dword ptr [esp + 010h], eax
jmp short loc_741e1c
loc_741e18:
mov eax, dword ptr [esp + 010h]
loc_741e1c:
push ebx
lea edx, [esp + 04Ch]
push edx
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 024h]
push edx
push eax
push edi
mov ecx, ebp
call near ptr _ZN7CWeapon14DoBulletImpactEP7CEntityS1_P7CVectorS3_P9CColPointi
mov eax, dword ptr [edi + 0598h]
cmp eax, ebx
je short loc_741e48
cmp eax, 1
jne near ptr loc_741fbb
loc_741e48:
mov ebp, dword ptr [ebp]
sub ebp, 01Eh
je short loc_741e67
dec ebp
je short loc_741e5d
mov dword ptr [esp + 078h], 03951B717h
jmp short loc_741e6f
loc_741e5d:
mov dword ptr [esp + 078h], 0399D4952h
jmp short loc_741e6f
loc_741e67:
mov dword ptr [esp + 078h], 0391D4952h
loc_741e6f:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 046Ch]
add esp, 4
test ecx, 04000000h
jne short loc_741e9b
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0FCh]
add esp, 4
cmp ecx, ebx
je short loc_741ea9
loc_741e9b:
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 078h]
loc_741ea9:
call near ptr _rand
movzx ecx, byte ptr ds:[unk_b6f081]
and eax, 07Fh
imul ecx, ecx, 0238h
sub eax, 040h
mov dword ptr [esp + 014h], eax
lea ecx, [ecx + unk_b6f258]
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 078h]
fadd dword ptr [ecx]
fstp dword ptr [ecx]
call near ptr _rand
movzx ecx, byte ptr ds:[unk_b6f081]
and eax, 07Fh
imul ecx, ecx, 0238h
sub eax, 040h
mov dword ptr [esp + 014h], eax
lea ecx, [ecx + unk_b6f248]
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 078h]
fadd dword ptr [ecx]
fstp dword ptr [ecx]
fld dword ptr [esi + 044h]
fsub dword ptr [esi + 040h]
fmul dword ptr ds:[unk_858978]
call near ptr __ftol2
mov dword ptr [esp + 078h], eax
fild dword ptr [esp + 078h]
fsubr qword ptr ds:[unk_858f00]
fmul qword ptr ds:[unk_872c88]
fld qword ptr ds:[unk_859ef8]
fcomp st(1)
fnstsw ax
test ah, 041h
je short loc_741f56
fld st(0)
fld qword ptr ds:[unk_85a310]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_741f56
fstp st(0)
fld qword ptr ds:[unk_85a310]
jmp short loc_741f6d
loc_741f56:
fld qword ptr ds:[unk_859ef8]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_741f6d
fstp st(0)
fld qword ptr ds:[unk_859ef8]
loc_741f6d:
fmul qword ptr ds:[unk_872c80]
fadd qword ptr ds:[unk_872c78]
call near ptr __ftol2
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871260]
mov byte ptr [esp + 014h], al
movzx eax, al
mov dword ptr [esp + 078h], eax
fidiv dword ptr [esp + 078h]
call near ptr __ftol2
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [edi + 0598h]
push ebx
push ecx
push eax
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
loc_741fbb:
pop edi
pop esi
pop ebx
mov al, 1
pop ebp
add esp, 064h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
