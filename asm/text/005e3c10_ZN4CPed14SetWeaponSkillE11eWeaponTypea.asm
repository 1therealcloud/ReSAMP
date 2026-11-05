.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPed14SetWeaponSkillE11eWeaponTypea
public loc_5e3c29
.text segment byte public use32 'CODE'
_ZN4CPed14SetWeaponSkillE11eWeaponTypea:
mov eax, dword ptr [ecx + 0598h]
test eax, eax
je short loc_5e3c29
cmp eax, 1
je short loc_5e3c29
mov al, byte ptr [esp + 8]
mov byte ptr [ecx + 072Ch], al
loc_5e3c29:
ret 8
db 090h,090h,090h,090h
.text ends
end
