.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN11CWeaponInfo17GetSkillStatIndexE11eWeaponType:near
extern _ZN6CStats12GetStatValueEt:near
public _ZN4CPed14GetWeaponSkillE11eWeaponType
public loc_5e3b87
public loc_5e3bbb
public loc_5e3be7
public loc_5e3bf8
public loc_5e3c03
.text segment byte public use32 'CODE'
_ZN4CPed14GetWeaponSkillE11eWeaponType:
push esi
mov esi, dword ptr [esp + 8]
cmp esi, 016h
push edi
jl near ptr loc_5e3c03
cmp esi, 020h
jg near ptr loc_5e3c03
mov eax, dword ptr [ecx + 0598h]
test eax, eax
je short loc_5e3b87
cmp eax, 1
jne short loc_5e3be7
loc_5e3b87:
push esi
call near ptr _ZN11CWeaponInfo17GetSkillStatIndexE11eWeaponType
push 2
push esi
mov edi, eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 034h]
push edi
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN6CStats12GetStatValueEt
fild dword ptr [esp + 01Ch]
add esp, 010h
fcompp
fnstsw ax
test ah, 041h
jp short loc_5e3bbb
pop edi
mov al, 2
pop esi
ret 4
loc_5e3bbb:
push 1
push esi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 034h]
push edi
mov dword ptr [esp + 018h], ecx
call near ptr _ZN6CStats12GetStatValueEt
fild dword ptr [esp + 018h]
add esp, 0Ch
fcompp
fnstsw ax
test ah, 041h
jnp short loc_5e3c03
pop edi
xor al, al
pop esi
ret 4
loc_5e3be7:
cmp esi, 016h
jne short loc_5e3bf8
cmp eax, 6
jne short loc_5e3bf8
pop edi
mov al, 3
pop esi
ret 4
loc_5e3bf8:
mov al, byte ptr [ecx + 072Ch]
pop edi
pop esi
ret 4
loc_5e3c03:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
