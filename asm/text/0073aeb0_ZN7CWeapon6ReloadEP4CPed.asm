.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
public _ZN7CWeapon6ReloadEP4CPed
public loc_73aed0
public loc_73aed5
public loc_73aeef
public loc_73aef2
.text segment byte public use32 'CODE'
_ZN7CWeapon6ReloadEP4CPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_73aef2
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je short loc_73aed0
mov eax, dword ptr [esi]
push eax
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
mov ecx, dword ptr [esi]
push eax
push ecx
jmp short loc_73aed5
loc_73aed0:
mov edx, dword ptr [esi]
push 1
push edx
loc_73aed5:
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
movsx eax, word ptr [eax + 020h]
mov ecx, dword ptr [esi + 0Ch]
add esp, 8
cmp ecx, eax
jae short loc_73aeef
mov dword ptr [esi + 8], ecx
pop esi
ret 4
loc_73aeef:
mov dword ptr [esi + 8], eax
loc_73aef2:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
