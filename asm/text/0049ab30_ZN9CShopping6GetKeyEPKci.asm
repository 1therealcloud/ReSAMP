.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN11CWeaponInfo14FindWeaponTypeEPKc:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
public _ZN9CShopping6GetKeyEPKci
public loc_49ab56
public loc_49ab75
public loc_49ab7a
.text segment byte public use32 'CODE'
_ZN9CShopping6GetKeyEPKci:
mov eax, dword ptr [esp + 8]
cmp eax, 4
je short loc_49ab7a
cmp eax, 6
je short loc_49ab7a
cmp eax, 5
je short loc_49ab7a
cmp eax, 9
jne short loc_49ab56
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN11CWeaponInfo14FindWeaponTypeEPKc
add esp, 4
ret
loc_49ab56:
cmp eax, 2
je short loc_49ab75
mov edx, dword ptr [esp + 4]
lea ecx, [esp + 8]
push ecx
push edx
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
loc_49ab75:
mov eax, dword ptr [esp + 8]
ret
loc_49ab7a:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
