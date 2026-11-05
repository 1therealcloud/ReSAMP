.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej:near
extern unk_96917d:byte
extern unk_96917e:byte
public _ZN4CPed25GiveWeaponWhenJoiningGangEv
public loc_5e8c35
public loc_5e8c5e
public loc_5e8c7c
.text segment byte public use32 'CODE'
_ZN4CPed25GiveWeaponWhenJoiningGangEv:
push esi
mov esi, ecx
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + esi*1 + 05A0h]
test ecx, ecx
jne near ptr loc_5e8c7c
cmp dword ptr [esi + 0710h], 037h
jne short loc_5e8c7c
mov al, byte ptr ds:[unk_96917d]
test al, al
mov ecx, esi
push 0C8h
je short loc_5e8c35
push 01Eh
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push 1
push 01Eh
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 014h]
add esp, 8
push ecx
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
pop esi
ret
loc_5e8c35:
mov al, byte ptr ds:[unk_96917e]
test al, al
je short loc_5e8c5e
push 023h
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push 1
push 023h
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [eax + 014h]
add esp, 8
push edx
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
pop esi
ret
loc_5e8c5e:
push 016h
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push 1
push 016h
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
loc_5e8c7c:
pop esi
ret
db 090h,090h
.text ends
end
