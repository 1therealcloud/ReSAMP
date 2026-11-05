.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_6e3c80
public loc_6e3c9c
public loc_6e3ca2
public loc_6e3ca8
public loc_6e3cae
public loc_6e3cb4
public loc_6e3cba
public loc_6e3cc4
public loc_6e3ce0
.text segment byte public use32 'CODE'
sub_6e3c80:
mov eax, dword ptr [esp + 4]
add eax, 0FFFFFEA1h
cmp eax, 027h
db 077h,02Ch ; ja 0x6e3cba
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6e3ce0]
dd offset loc_6e3ce0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6e3cc4]
dd offset loc_6e3cc4
loc_6e3c9c:
fld dword ptr [ecx + 0Ch]
ret 4
loc_6e3ca2:
fld dword ptr [ecx + 010h]
ret 4
loc_6e3ca8:
fld dword ptr [ecx + 014h]
ret 4
loc_6e3cae:
fld dword ptr [ecx + 018h]
ret 4
loc_6e3cb4:
fld dword ptr [ecx + 01Ch]
ret 4
loc_6e3cba:
fld dword ptr ds:[fZero]
ret 4
nop
loc_6e3cc4:
dd offset loc_6e3c9c
dd offset loc_6e3cba
dd offset loc_6e3ca8
dd offset loc_6e3cae
dd offset loc_6e3ca2
dd offset loc_6e3cb4
dd offset loc_6e3cba
loc_6e3ce0:
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,02h,02h,02h,02h,06h,03h,03h,01h,01h,01h
db 01h,04h,04h,01h,05h,05h,01h,01h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
