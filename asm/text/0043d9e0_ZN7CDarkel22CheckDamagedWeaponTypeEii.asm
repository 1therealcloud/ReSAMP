.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CDarkel22CheckDamagedWeaponTypeEii
public loc_43da05
public loc_43da08
public loc_43da20
public loc_43da24
public loc_43da30
public loc_43da6c
public loc_43da78
.text segment byte public use32 'CODE'
_ZN7CDarkel22CheckDamagedWeaponTypeEii:
mov eax, dword ptr [esp + 4]
cmp eax, -1
db 074h,037h ; je 0x43da20
mov ecx, dword ptr [esp + 8]
cmp ecx, 038h
db 075h,016h ; jne 0x43da08
cmp eax, 03Ah
db 077h,029h ; ja 0x43da20
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x43da30]
dd offset loc_43da30
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x43da24]
dd offset loc_43da24
loc_43da05:
mov al, 1
ret
loc_43da08:
cmp ecx, 039h
db 075h,013h ; jne 0x43da20
cmp eax, 03Ah
db 077h,0Eh ; ja 0x43da20
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x43da78]
dd offset loc_43da78
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x43da6c]
dd offset loc_43da6c
loc_43da20:
xor al, al
ret
nop
loc_43da24:
dd offset loc_43da05
dd offset loc_43da20
dd offset loc_43da20
loc_43da30:
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,02h,02h,01h,090h
loc_43da6c:
dd offset loc_43da05
dd offset loc_43da20
dd offset loc_43da20
loc_43da78:
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,01h,01h
db 01h,01h,01h,00h,00h,01h,01h,01h,02h,02h,01h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
