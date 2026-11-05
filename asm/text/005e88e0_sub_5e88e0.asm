.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
public sub_5e88e0
.text segment byte public use32 'CODE'
sub_5e88e0:
movsx eax, byte ptr [ecx + 0718h]
imul eax, eax, 01Ch
push esi
mov esi, dword ptr [eax + ecx*1 + 05A0h]
push esi
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
push eax
push esi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 018h]
add esp, 8
shr eax, 1
and al, 1
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
