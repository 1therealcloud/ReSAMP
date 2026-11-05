.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14AddWeaponModelEi:near
extern _ZN4CPed16SetCurrentWeaponEi:near
public _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv
public loc_5e64a4
public loc_5e64b3
public loc_5e64e0
public loc_5e6507
.text segment byte public use32 'CODE'
_ZN4CPed31ReplaceWeaponWhenExitingVehicleEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0480h]
test eax, eax
je short loc_5e64a4
and dword ptr [eax + 034h], 0FFFFF7FFh
loc_5e64a4:
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5e64b3
cmp eax, 1
jne short loc_5e6507
loc_5e64b3:
mov eax, dword ptr [esi + 070Ch]
cmp eax, 037h
push 1
je short loc_5e64e0
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
mov dword ptr [esi + 070Ch], 037h
pop esi
ret
loc_5e64e0:
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + esi*1 + 05A0h]
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 0Ch]
add esp, 8
push ecx
mov ecx, esi
call near ptr _ZN4CPed14AddWeaponModelEi
pop esi
ret
loc_5e6507:
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed14AddWeaponModelEi
pop esi
ret
.text ends
end
