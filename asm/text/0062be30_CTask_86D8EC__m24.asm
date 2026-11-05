.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern g_InterestingEvents:byte
extern sub_621100:near
extern sub_626ac0:near
public CTask_86D8EC__m24
public loc_62be73
public loc_62be87
public loc_62be8a
public loc_62bee1
public loc_62bef0
.text segment byte public use32 'CODE'
CTask_86D8EC__m24:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
push 013h
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
mov byte ptr [esi + 031h], 0
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + edi*1 + 05A0h]
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [esi + 0Ch]
add esp, 8
test eax, eax
jne short loc_62be73
pop edi
xor eax, eax
pop esi
ret 4
loc_62be73:
push edi
mov ecx, esi
call near ptr sub_621100
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_62be87
add eax, 030h
jmp short loc_62be8a
loc_62be87:
lea eax, [edi + 4]
loc_62be8a:
fld dword ptr [esi + 010h]
push edi
fsub dword ptr [eax]
mov ecx, esi
fld dword ptr [esi + 014h]
fsub dword ptr [eax + 4]
fld dword ptr [esi + 018h]
fsub dword ptr [eax + 8]
fld dword ptr [esi + 01Ch]
fld st(1)
fmul st(0), st(2)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_62bef0
test dword ptr [edi + 046Ch], 0200000h
jne short loc_62bee1
push 038Bh
call near ptr sub_626ac0
pop edi
pop esi
ret 4
loc_62bee1:
push 0CAh
call near ptr sub_626ac0
pop edi
pop esi
ret 4
loc_62bef0:
push 03FBh
call near ptr sub_626ac0
pop edi
pop esi
ret 4
db 090h
.text ends
end
