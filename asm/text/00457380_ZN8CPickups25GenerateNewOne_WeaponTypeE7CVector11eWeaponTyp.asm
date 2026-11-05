.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc:near
public _ZN8CPickups25GenerateNewOne_WeaponTypeE7CVector11eWeaponTypehjbPc
.text segment byte public use32 'CODE'
_ZN8CPickups25GenerateNewOne_WeaponTypeE7CVector11eWeaponTypehjbPc:
mov eax, dword ptr [esp + 010h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [eax + 0Ch]
add esp, 8
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 01Ch]
push 0
push ecx
mov ecx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 01Ch]
push eax
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc
add esp, 024h
ret
db 090h,090h,090h,090h,090h
.text ends
end
