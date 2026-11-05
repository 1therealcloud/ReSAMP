.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CWeaponInfo17GetSkillStatIndexE11eWeaponType
public loc_743cf4
public loc_743cfd
public loc_743d04
public loc_743d0c
.text segment byte public use32 'CODE'
_ZN11CWeaponInfo17GetSkillStatIndexE11eWeaponType:
mov eax, dword ptr [esp + 4]
cmp eax, 016h
jl short loc_743d0c
cmp eax, 020h
jg short loc_743d0c
cmp eax, 01Fh
jle short loc_743cfd
sub eax, 020h
je short loc_743cf4
dec eax
jne short loc_743d04
mov eax, 0Ch
add eax, 045h
ret
loc_743cf4:
mov eax, 6
add eax, 045h
ret
loc_743cfd:
add eax, -016h
add eax, 045h
ret
loc_743d04:
mov eax, dword ptr [esp + 4]
add eax, 045h
ret
loc_743d0c:
or eax, 0FFFFFFFFh
ret
.text ends
end
