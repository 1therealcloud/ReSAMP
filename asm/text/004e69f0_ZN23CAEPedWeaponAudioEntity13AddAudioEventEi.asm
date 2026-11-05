.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEWeaponAudioEntity10WeaponFireE11eWeaponTypeP9CPhysicali:near
extern _ZN20CAEWeaponAudioEntity12WeaponReloadE11eWeaponTypeP9CPhysicali:near
extern sub_503910:near
extern sub_503b20:near
public _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
public loc_4e6a38
public loc_4e6a47
public loc_4e6a56
public loc_4e6a65
public loc_4e6a6c
public loc_4e6a6d
public loc_4e6a74
public loc_4e6a88
.text segment byte public use32 'CODE'
_ZN23CAEPedWeaponAudioEntity13AddAudioEventEi:
mov al, byte ptr [ecx + 0A0h]
test al, al
push edi
db 074h,072h ; je 0x4e6a6d
mov eax, dword ptr [ecx + 0A4h]
test eax, eax
db 074h,068h ; je 0x4e6a6d
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
push esi
lea esi, [edx + eax*1 + 05A0h]
test esi, esi
db 074h,051h ; je 0x4e6a6c
mov edx, dword ptr [esp + 0Ch]
lea edi, [edx - 091h]
cmp edi, 0Bh
db 077h,042h ; ja 0x4e6a6c
db 0Fh,0B6h,0BFh ; movzx edi, byte ptr [edi + 0x4e6a88]
dd offset loc_4e6a88
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x4e6a74]
dd offset loc_4e6a74
loc_4e6a38:
push edx
push eax
mov eax, dword ptr [esi]
push eax
call near ptr _ZN20CAEWeaponAudioEntity10WeaponFireE11eWeaponTypeP9CPhysicali
pop esi
pop edi
ret 4
loc_4e6a47:
push edx
mov edx, dword ptr [esi]
push eax
push edx
call near ptr sub_503b20
pop esi
pop edi
ret 4
loc_4e6a56:
push edx
push eax
mov eax, dword ptr [esi]
push eax
call near ptr _ZN20CAEWeaponAudioEntity12WeaponReloadE11eWeaponTypeP9CPhysicali
pop esi
pop edi
ret 4
loc_4e6a65:
push edx
push eax
call near ptr sub_503910
loc_4e6a6c:
pop esi
loc_4e6a6d:
pop edi
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e6a74:
dd offset loc_4e6a38
dd offset loc_4e6a56
dd offset loc_4e6a65
dd offset loc_4e6a47
dd offset loc_4e6a6c
loc_4e6a88:
db 00h,01h,01h,04h,04h,00h,00h,04h,02h,02h,02h,03h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
