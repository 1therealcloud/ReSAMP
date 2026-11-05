.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_64e6d0
public loc_64e6fb
public loc_64e709
public loc_64e70b
public loc_64e70c
public loc_64e725
public loc_64e728
public loc_64e734
.text segment byte public use32 'CODE'
sub_64e6d0:
mov cl, byte ptr [esp + 0Ch]
xor al, al
test cl, cl
je short loc_64e70c
mov ecx, dword ptr [esp + 4]
cmp dword ptr [ecx + 0590h], 9
je short loc_64e6fb
mov ecx, dword ptr [ecx + 0384h]
mov edx, dword ptr [ecx + 0CCh]
shr edx, 9
test dl, 1
je short loc_64e70c
loc_64e6fb:
mov cl, byte ptr [esp + 8]
cmp cl, 5
db 074h,021h ; je 0x64e725
cmp cl, 0Ah
jne short loc_64e70b
loc_64e709:
xor al, al
loc_64e70b:
ret
loc_64e70c:
movzx ecx, byte ptr [esp + 8]
dec ecx
cmp ecx, 7
ja short loc_64e70b
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x64e734]
dd offset loc_64e734
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x64e728]
dd offset loc_64e728
loc_64e725:
mov al, 1
ret
loc_64e728:
dd offset loc_64e725
dd offset loc_64e709
dd offset loc_64e70b
loc_64e734:
db 00h,01h,02h,01h,02h,02h,02h,01h,090h,090h,090h,090h
.text ends
end
