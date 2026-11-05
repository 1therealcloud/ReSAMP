.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
public _ZNK7CWeapon11IsTypeMeleeEv
.text segment byte public use32 'CODE'
_ZNK7CWeapon11IsTypeMeleeEv:
mov eax, dword ptr [ecx]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [eax]
xor ecx, ecx
add esp, 8
test edx, edx
sete cl
mov al, cl
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
