.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed16SetCurrentWeaponEi:near
public sub_5e6550
public loc_5e657e
.text segment byte public use32 'CODE'
sub_5e6550:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 070Ch]
cmp eax, 037h
je short loc_5e657e
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
mov dword ptr [esi + 070Ch], 037h
loc_5e657e:
pop esi
ret
.text ends
end
