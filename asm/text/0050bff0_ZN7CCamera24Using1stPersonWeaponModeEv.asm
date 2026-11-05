.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera24Using1stPersonWeaponModeEv
public loc_50c024
.text segment byte public use32 'CODE'
_ZN7CCamera24Using1stPersonWeaponModeEv:
mov ax, word ptr [ecx + 0830h]
db 066h,03Dh,07h,00h ; cmp ax, 7
je short loc_50c024
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_50c024
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_50c024
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je short loc_50c024
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
je short loc_50c024
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je short loc_50c024
db 066h,03Dh,041h,00h ; cmp ax, 0x41
je short loc_50c024
xor al, al
ret
loc_50c024:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
