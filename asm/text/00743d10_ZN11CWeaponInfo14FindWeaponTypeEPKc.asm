.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo15ms_aWeaponNamesE:byte
extern strcasecmp:near
public _ZN11CWeaponInfo14FindWeaponTypeEPKc
public loc_743d20
public loc_743d40
.text segment byte public use32 'CODE'
_ZN11CWeaponInfo14FindWeaponTypeEPKc:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
xor esi, esi
jmp short loc_743d20
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_743d20:
mov eax, dword ptr [esi*4 + _ZN11CWeaponInfo15ms_aWeaponNamesE]
push eax
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_743d40
inc esi
cmp esi, 030h
jle short loc_743d20
pop edi
xor eax, eax
pop esi
ret
loc_743d40:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
