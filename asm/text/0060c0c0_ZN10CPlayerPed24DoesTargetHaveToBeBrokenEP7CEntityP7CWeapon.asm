.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager5IsTagEPK7CEntity:near
extern _ZN11CTagManager8GetAlphaEP7CEntity:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
extern _ZN7CWeapon27TargetWeaponRangeMultiplierEP7CEntityS1_:near
extern sub_609f80:near
public _ZN10CPlayerPed24DoesTargetHaveToBeBrokenEP7CEntityP7CWeapon
public loc_60c0d4
public loc_60c0e0
public loc_60c0fb
public loc_60c107
public loc_60c10a
public loc_60c19e
public loc_60c1aa
public loc_60c1ad
.text segment byte public use32 'CODE'
_ZN10CPlayerPed24DoesTargetHaveToBeBrokenEP7CEntityP7CWeapon:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 020h]
mov al, byte ptr [edi + 01Ch]
test al, al
mov ebx, ecx
js short loc_60c0e0
loc_60c0d4:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 8
loc_60c0e0:
push ebx
push edi
call near ptr _ZN7CWeapon27TargetWeaponRangeMultiplierEP7CEntityS1_
fstp dword ptr [esp + 028h]
mov eax, dword ptr [ebx + 014h]
add esp, 8
test eax, eax
lea ecx, [eax + 030h]
jne short loc_60c0fb
lea ecx, [ebx + 4]
loc_60c0fb:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_60c107
add eax, 030h
jmp short loc_60c10a
loc_60c107:
lea eax, [edi + 4]
loc_60c10a:
fld dword ptr [eax]
mov ebp, dword ptr [esp + 024h]
fsub dword ptr [ecx]
mov esi, dword ptr [ebp]
push esi
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
mov ecx, ebx
fstp dword ptr [esp + 01Ch]
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
push eax
push esi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
add esp, 8
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fld dword ptr [eax + 4]
fmul dword ptr [esp + 020h]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_60c0d4
cmp dword ptr [ebp], 029h
jne short loc_60c19e
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
jne short loc_60c19e
push edi
call near ptr _ZN11CTagManager5IsTagEPK7CEntity
add esp, 4
test al, al
je short loc_60c19e
push edi
call near ptr _ZN11CTagManager8GetAlphaEP7CEntity
add esp, 4
cmp al, 0FFh
je near ptr loc_60c0d4
loc_60c19e:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_60c1aa
add eax, 030h
jmp short loc_60c1ad
loc_60c1aa:
lea eax, [edi + 4]
loc_60c1ad:
mov edx, dword ptr [eax]
push 0
push ebp
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, ebx
call near ptr sub_609f80
pop edi
neg al
pop esi
sbb al, al
pop ebp
inc al
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h
.text ends
end
