.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEWeaponAudioEntity10WeaponFireE11eWeaponTypeP9CPhysicali:near
extern _ZN20CAEWeaponAudioEntity12WeaponReloadE11eWeaponTypeP9CPhysicali:near
extern _ZN26CAEGlobalWeaponAudioEntity14ProjectileFireE11eWeaponTypeP9CPhysicali:near
public _ZN26CAEGlobalWeaponAudioEntity13AddAudioEventEi11eWeaponTypeP9CPhysical
public loc_4dfabf
public loc_4dfacf
public loc_4dfadf
public loc_4dfaeb
public loc_4dfaf0
.text segment byte public use32 'CODE'
_ZN26CAEGlobalWeaponAudioEntity13AddAudioEventEi11eWeaponTypeP9CPhysical:
mov edx, dword ptr [esp + 0Ch]
test edx, edx
push esi
db 074h,042h ; je 0x4dfaeb
mov eax, dword ptr [esp + 8]
lea esi, [eax - 091h]
cmp esi, 4
db 077h,033h ; ja 0x4dfaeb
db 0FFh,024h,0B5h,0F0h,0FAh,04Dh,00h ; jmp dword ptr [esi*4 + 0x4dfaf0]
loc_4dfabf:
push eax
mov eax, dword ptr [esp + 010h]
push edx
push eax
call near ptr _ZN20CAEWeaponAudioEntity10WeaponFireE11eWeaponTypeP9CPhysicali
pop esi
ret 0Ch
loc_4dfacf:
push eax
push edx
mov edx, dword ptr [esp + 014h]
push edx
call near ptr _ZN20CAEWeaponAudioEntity12WeaponReloadE11eWeaponTypeP9CPhysicali
pop esi
ret 0Ch
loc_4dfadf:
push eax
mov eax, dword ptr [esp + 010h]
push edx
push eax
call near ptr _ZN26CAEGlobalWeaponAudioEntity14ProjectileFireE11eWeaponTypeP9CPhysicali
loc_4dfaeb:
pop esi
ret 0Ch
db 090h
loc_4dfaf0:
dd offset loc_4dfabf
db 0CFh,0FAh,04Dh,00h,0CFh,0FAh,04Dh,00h,0DFh,0FAh,04Dh,00h,0BFh,0FAh,04Dh,00h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
