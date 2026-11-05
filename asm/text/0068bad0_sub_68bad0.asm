.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z16FindPlayerWantedi:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType:near
public sub_68bad0
public loc_68bb03
public loc_68bb9c
public loc_68bbb6
public loc_68bbbd
.text segment byte public use32 'CODE'
sub_68bad0:
push esi
push -1
call near ptr _Z16FindPlayerWantedi
mov eax, dword ptr [eax + 02Ch]
mov esi, dword ptr [esp + 0Ch]
add esp, 4
cmp eax, 1
jle short loc_68bb03
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
mov edx, dword ptr [ecx + esi*1 + 05A0h]
test edx, edx
je near ptr loc_68bb9c
cmp eax, 1
loc_68bb03:
jne near ptr loc_68bbbd
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0568h]
add esp, 4
test ecx, ecx
jne near ptr loc_68bbbd
cmp dword ptr [esi + 0530h], 031h
je near ptr loc_68bbbd
push 3
mov ecx, esi
call near ptr _ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType
test al, al
je short loc_68bb9c
push -1
call near ptr _Z13FindPlayerPedi
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + eax*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax]
add esp, 0Ch
cmp ecx, 1
je short loc_68bb9c
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + eax*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax]
add esp, 0Ch
cmp ecx, 2
je short loc_68bb9c
push 3
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
pop esi
ret 4
loc_68bb9c:
push 019h
mov ecx, esi
call near ptr _ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType
test al, al
mov ecx, esi
je short loc_68bbb6
push 019h
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
pop esi
ret 4
loc_68bbb6:
push 016h
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
loc_68bbbd:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
