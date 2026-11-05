.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed17RemoveWeaponModelEi:near
extern _ZN4CPed18RemoveGogglesModelEv:near
extern _ZN7CWeapon8ShutdownEv:near
public _ZN4CPed12ClearWeaponsEv
public loc_5e6340
.text segment byte public use32 'CODE'
_ZN4CPed12ClearWeaponsEv:
push ebx
push esi
push edi
push -1
mov edi, ecx
call near ptr _ZN4CPed17RemoveWeaponModelEi
mov ecx, edi
call near ptr _ZN4CPed18RemoveGogglesModelEv
lea esi, [edi + 05A0h]
mov ebx, 0Dh
mov edi, edi
loc_5e6340:
mov ecx, esi
call near ptr _ZN7CWeapon8ShutdownEv
add esi, 01Ch
dec ebx
jne short loc_5e6340
push 1
push 0
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
push eax
mov ecx, edi
call near ptr _ZN4CPed16SetCurrentWeaponEi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
