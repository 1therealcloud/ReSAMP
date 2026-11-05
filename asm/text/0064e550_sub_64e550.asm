.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_64e550
public loc_64e57b
public loc_64e595
public loc_64e59b
public loc_64e5a1
public loc_64e5bb
public loc_64e5c1
public loc_64e5c7
public loc_64e5cd
public loc_64e5d2
public loc_64e5d4
public loc_64e5e0
public loc_64e5ec
public loc_64e600
.text segment byte public use32 'CODE'
sub_64e550:
mov cl, byte ptr [esp + 0Ch]
xor eax, eax
test cl, cl
db 074h,047h ; je 0x64e5a1
mov ecx, dword ptr [esp + 4]
cmp dword ptr [ecx + 0590h], 9
je short loc_64e57b
mov ecx, dword ptr [ecx + 0384h]
mov edx, dword ptr [ecx + 0CCh]
shr edx, 9
test dl, 1
db 074h,026h ; je 0x64e5a1
loc_64e57b:
mov ecx, dword ptr [esp + 8]
add ecx, -8
cmp ecx, 0Ah
db 077h,04Bh ; ja 0x64e5d2
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x64e5e0]
dd offset loc_64e5e0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x64e5d4]
dd offset loc_64e5d4
loc_64e595:
mov eax, 5
ret
loc_64e59b:
mov eax, 0Ah
ret
loc_64e5a1:
mov ecx, dword ptr [esp + 8]
add ecx, -8
cmp ecx, 0Ah
db 077h,025h ; ja 0x64e5d2
db 0Fh,0B6h,091h ; movzx edx, byte ptr [ecx + 0x64e600]
dd offset loc_64e600
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x64e5ec]
dd offset loc_64e5ec
loc_64e5bb:
mov eax, 1
ret
loc_64e5c1:
mov eax, 2
ret
loc_64e5c7:
mov eax, 4
ret
loc_64e5cd:
mov eax, 8
loc_64e5d2:
ret
nop
loc_64e5d4:
dd offset loc_64e595
dd offset loc_64e59b
dd offset loc_64e5d2
loc_64e5e0:
db 00h,01h,00h,01h,02h,02h,02h,02h,02h,02h,00h,090h
loc_64e5ec:
dd offset loc_64e5c7
dd offset loc_64e5cd
dd offset loc_64e5bb
dd offset loc_64e5c1
dd offset loc_64e5d2
loc_64e600:
db 00h,01h,02h,03h,04h,04h,04h,04h,04h,04h,02h,090h,090h,090h,090h,090h
.text ends
end
