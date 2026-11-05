.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern sub_628c80:near
extern sub_628da0:near
public CTaskComplexDestroyCarArmed__m20
public loc_62df36
public loc_62df60
public loc_62df7b
public loc_62df8c
public loc_62dfaa
public loc_62dfdc
public loc_62dfeb
public loc_62dfee
public loc_62e036
public loc_62e04a
public loc_62e06b
public loc_62e08e
.text segment byte public use32 'CODE'
CTaskComplexDestroyCarArmed__m20:
sub esp, 0Ch
push edi
mov edi, ecx
mov eax, dword ptr [edi + 010h]
test eax, eax
jne short loc_62df36
xor eax, eax
pop edi
add esp, 0Ch
ret 4
loc_62df36:
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
push esi
xor esi, esi
call dword ptr [eax + 010h]
cmp eax, 038Bh
jg near ptr loc_62e04a
je short loc_62df60
cmp eax, 0CAh
je short loc_62df7b
cmp eax, 0387h
jne near ptr loc_62e08e
loc_62df60:
mov ecx, dword ptr [esp + 018h]
push ecx
push 03FCh
mov ecx, edi
call near ptr sub_628da0
mov esi, eax
pop esi
pop edi
add esp, 0Ch
ret 4
loc_62df7b:
mov esi, dword ptr [esp + 018h]
test dword ptr [esi + 046Ch], 0200000h
jne short loc_62dfaa
push esi
loc_62df8c:
mov ecx, edi
call near ptr sub_628c80
push esi
push 038Bh
mov ecx, edi
call near ptr sub_628da0
mov esi, eax
pop esi
pop edi
add esp, 0Ch
ret 4
loc_62dfaa:
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
push ebx
mov ebx, dword ptr [edx + esi*1 + 05A0h]
mov ecx, esi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebx, eax
mov eax, dword ptr [esi + 014h]
add esp, 8
test eax, eax
lea edx, [eax + 030h]
jne short loc_62dfdc
lea edx, [esi + 4]
loc_62dfdc:
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_62dfeb
lea eax, [ecx + 030h]
jmp short loc_62dfee
loc_62dfeb:
add eax, 4
loc_62dfee:
push edx
push eax
lea eax, [esp + 014h]
push eax
call near ptr CVector__Sub
fld dword ptr [ebx + 4]
fstp dword ptr [esp + 028h]
add esp, 0Ch
lea ecx, [esp + 0Ch]
call near ptr CVector__MagnitudeSqr
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
pop ebx
mov ecx, edi
push esi
fcompp
fnstsw ax
test ah, 041h
jne short loc_62e036
push 03FCh
call near ptr sub_628da0
mov esi, eax
pop esi
pop edi
add esp, 0Ch
ret 4
loc_62e036:
push 0CAh
call near ptr sub_628da0
mov esi, eax
pop esi
pop edi
add esp, 0Ch
ret 4
loc_62e04a:
cmp eax, 03FCh
jl short loc_62e08e
cmp eax, 03FDh
jle short loc_62e06b
cmp eax, 0516h
jne short loc_62e08e
xor esi, esi
mov eax, esi
pop esi
pop edi
add esp, 0Ch
ret 4
loc_62e06b:
mov esi, dword ptr [esp + 018h]
test dword ptr [esi + 046Ch], 0200000h
push esi
je near ptr loc_62df8c
push 0CAh
mov ecx, edi
call near ptr sub_628da0
mov esi, eax
loc_62e08e:
mov eax, esi
pop esi
pop edi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
