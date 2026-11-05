.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWeapon19CanBeUsedFor2PlayerE11eWeaponType:near
public _ZN7CWeapon19CanBeUsedFor2PlayerEv
.text segment byte public use32 'CODE'
_ZN7CWeapon19CanBeUsedFor2PlayerEv:
mov eax, dword ptr [ecx]
push eax
call near ptr _ZN7CWeapon19CanBeUsedFor2PlayerE11eWeaponType
add esp, 4
ret
db 090h,090h,090h,090h
.text ends
end
