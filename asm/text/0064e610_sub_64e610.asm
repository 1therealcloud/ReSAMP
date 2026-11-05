.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_64e610
public loc_64e63b
public loc_64e655
public loc_64e65b
public loc_64e661
public loc_64e67b
public loc_64e681
public loc_64e687
public loc_64e68d
public loc_64e692
public loc_64e694
public loc_64e6a0
public loc_64e6ac
public loc_64e6c0
.text segment byte public use32 'CODE'
sub_64e610:
mov cl, byte ptr [esp + 0Ch]
xor eax, eax
test cl, cl
db 074h,047h ; je 0x64e661
mov ecx, dword ptr [esp + 4]
cmp dword ptr [ecx + 0590h], 9
je short loc_64e63b
mov ecx, dword ptr [ecx + 0384h]
mov edx, dword ptr [ecx + 0CCh]
shr edx, 9
test dl, 1
db 074h,026h ; je 0x64e661
loc_64e63b:
mov ecx, dword ptr [esp + 8]
add ecx, -8
cmp ecx, 0Ah
db 077h,04Bh ; ja 0x64e692
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x64e6a0]
dd offset loc_64e6a0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x64e694]
dd offset loc_64e694
loc_64e655:
mov eax, 5
ret
loc_64e65b:
mov eax, 0Ah
ret
loc_64e661:
mov ecx, dword ptr [esp + 8]
add ecx, -8
cmp ecx, 0Ah
db 077h,025h ; ja 0x64e692
db 0Fh,0B6h,091h ; movzx edx, byte ptr [ecx + 0x64e6c0]
dd offset loc_64e6c0
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x64e6ac]
dd offset loc_64e6ac
loc_64e67b:
mov eax, 4
ret
loc_64e681:
mov eax, 8
ret
loc_64e687:
mov eax, 1
ret
loc_64e68d:
mov eax, 2
loc_64e692:
ret
nop
loc_64e694:
dd offset loc_64e655
dd offset loc_64e65b
dd offset loc_64e692
loc_64e6a0:
db 00h,01h,00h,01h,02h,02h,02h,02h,02h,02h,00h,090h
loc_64e6ac:
dd offset loc_64e687
dd offset loc_64e68d
dd offset loc_64e67b
dd offset loc_64e681
dd offset loc_64e692
loc_64e6c0:
db 00h,01h,02h,03h,04h,04h,04h,04h,04h,04h,02h,090h,090h,090h,090h,090h
.text ends
end
