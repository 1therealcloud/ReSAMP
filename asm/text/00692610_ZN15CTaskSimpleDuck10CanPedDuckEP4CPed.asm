.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZN15CTaskSimpleDuck10CanPedDuckEP4CPed
public loc_692629
public loc_692677
public loc_69267b
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuck10CanPedDuckEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_692629
cmp dword ptr [esi + 0534h], 6
jge short loc_692677
loc_692629:
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
push edi
mov edi, dword ptr [eax + esi*1 + 05A0h]
mov ecx, esi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax]
add esp, 8
test ecx, ecx
pop edi
je short loc_69267b
cmp ecx, 5
je short loc_69267b
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
cmp dword ptr [ecx + esi*1 + 05A0h], 029h
je short loc_69267b
mov edx, dword ptr [eax + 018h]
shr edx, 0Dh
test dl, 1
jne short loc_69267b
loc_692677:
xor al, al
pop esi
ret
loc_69267b:
mov al, 1
pop esi
ret
db 090h
.text ends
end
