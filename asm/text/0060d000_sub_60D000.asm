.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType:near
public _sub_60D000
public loc_60d01c
.text segment byte public use32 'CODE'
_sub_60D000:
mov eax, dword ptr [esp + 4]
cmp eax, -1
je short loc_60d01c
imul eax, eax, 01Ch
mov eax, dword ptr [eax + ecx*1 + 05A0h]
mov dword ptr [esp + 4], eax
jmp near ptr _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType
loc_60d01c:
ret 4
db 090h
.text ends
end
