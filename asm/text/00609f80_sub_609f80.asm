.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
public sub_609f80
public loc_609fe0
.text segment byte public use32 'CODE'
sub_609f80:
mov eax, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [eax]
push edi
push esi
mov edi, ecx
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
push eax
push esi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 018h]
shr ecx, 1
add esp, 8
test cl, 1
jne short loc_609fe0
mov edi, dword ptr [edi + 014h]
fld dword ptr [esp + 010h]
fsub dword ptr [edi + 034h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [edi + 030h]
fld dword ptr [edi + 038h]
fsub dword ptr [esp + 014h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fxch st(1)
fxch st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_609fe0
pop edi
xor al, al
pop esi
ret 014h
loc_609fe0:
pop edi
mov al, 1
pop esi
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
