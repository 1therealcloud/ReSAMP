.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN17CTaskSimpleUseGun7FireGunEP4CPedb:near
extern _ZN4CPed14GetWeaponSkillEv:near
public _ZN17CTaskSimpleUseGun14SetPedPositionEP4CPed
public loc_624f12
public loc_624f22
public loc_624f26
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGun14SetPedPositionEP4CPed:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ebx, dword ptr [eax + edi*1 + 05A0h]
mov esi, ecx
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [esi + 030h]
add esp, 8
cmp ecx, eax
jne short loc_624f26
test byte ptr [esi + 0Dh], 1
je short loc_624f12
push 0
push edi
mov ecx, esi
call near ptr _ZN17CTaskSimpleUseGun7FireGunEP4CPedb
loc_624f12:
test byte ptr [esi + 0Dh], 2
je short loc_624f22
push 1
push edi
mov ecx, esi
call near ptr _ZN17CTaskSimpleUseGun7FireGunEP4CPedb
loc_624f22:
mov byte ptr [esi + 0Dh], 0
loc_624f26:
pop edi
pop esi
xor al, al
pop ebx
ret 4
db 090h,090h
.text ends
end
