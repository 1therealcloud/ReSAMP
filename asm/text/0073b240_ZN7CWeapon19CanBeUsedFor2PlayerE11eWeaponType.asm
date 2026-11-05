.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWeapon19CanBeUsedFor2PlayerE11eWeaponType
public loc_73b25a
public loc_73b25d
public loc_73b260
public loc_73b268
.text segment byte public use32 'CODE'
_ZN7CWeapon19CanBeUsedFor2PlayerE11eWeaponType:
mov eax, dword ptr [esp + 4]
add eax, -9
cmp eax, 025h
db 077h,011h ; ja 0x73b25d
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x73b268]
dd offset loc_73b268
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x73b260]
dd offset loc_73b260
loc_73b25a:
xor al, al
ret
loc_73b25d:
mov al, 1
ret
loc_73b260:
dd offset loc_73b25a
dd offset loc_73b25d
loc_73b268:
db 00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,00h,090h,090h
.text ends
end
