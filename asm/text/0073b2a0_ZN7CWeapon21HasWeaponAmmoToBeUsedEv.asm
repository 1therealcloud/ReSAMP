.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWeapon21HasWeaponAmmoToBeUsedEv
public loc_73b2b5
public loc_73b2b8
public loc_73b2c4
public loc_73b2cc
.text segment byte public use32 'CODE'
_ZN7CWeapon21HasWeaponAmmoToBeUsedEv:
mov eax, dword ptr [ecx]
cmp eax, 02Eh
db 077h,011h ; ja 0x73b2b8
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x73b2cc]
dd offset loc_73b2cc
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x73b2c4]
dd offset loc_73b2c4
loc_73b2b5:
mov al, 1
ret
loc_73b2b8:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
setne al
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_73b2c4:
dd offset loc_73b2b5
dd offset loc_73b2b8
loc_73b2cc:
db 00h,00h,00h,00h,00h,00h,01h,01h,00h,00h,00h,00h,00h,00h,00h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,090h
db 090h,090h,090h,090h
.text ends
end
