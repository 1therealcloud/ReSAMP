.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
public _ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType
public loc_5df32e
.text segment byte public use32 'CODE'
_ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push 1
push edi
mov esi, ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
cmp eax, -1
je short loc_5df32e
imul eax, eax, 01Ch
cmp dword ptr [eax + esi*1 + 05A0h], edi
jne short loc_5df32e
pop edi
mov al, 1
pop esi
ret 4
loc_5df32e:
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
