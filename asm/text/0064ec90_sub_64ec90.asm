.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_64ec90
public loc_64ecb7
public loc_64ecbe
public loc_64ecc5
public loc_64eccc
public loc_64ecd1
public loc_64ece5
public loc_64ece7
public loc_64ed09
public loc_64ed10
public loc_64ed17
public loc_64ed1e
public loc_64ed23
public loc_64ed37
public loc_64ed39
public loc_64ed45
public loc_64ed4c
public loc_64ed60
public loc_64ed6c
public loc_64ed80
.text segment byte public use32 'CODE'
sub_64ec90:
mov ecx, dword ptr [esp + 8]
xor dl, dl
test ecx, ecx
push esi
mov esi, dword ptr [esp + 8]
db 074h,048h ; je 0x64ece7
add ecx, -8
xor eax, eax
cmp ecx, 0Ah
db 077h,028h ; ja 0x64ecd1
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x64ed60]
dd offset loc_64ed60
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x64ed4c]
dd offset loc_64ed4c
loc_64ecb7:
mov eax, 1
jmp short loc_64ecd1
loc_64ecbe:
mov eax, 2
jmp short loc_64ecd1
loc_64ecc5:
mov eax, 4
jmp short loc_64ecd1
loc_64eccc:
mov eax, 8
loc_64ecd1:
test byte ptr [esi + 0486h], al
jne short loc_64ece5
test byte ptr [esi + 0487h], al
jne short loc_64ece5
xor dl, dl
jmp short loc_64ece7
loc_64ece5:
mov dl, 1
loc_64ece7:
mov ecx, dword ptr [esp + 010h]
xor al, al
test ecx, ecx
db 074h,048h ; je 0x64ed39
add ecx, -8
xor eax, eax
cmp ecx, 0Ah
db 077h,028h ; ja 0x64ed23
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x64ed80]
dd offset loc_64ed80
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x64ed6c]
dd offset loc_64ed6c
loc_64ed09:
mov eax, 1
jmp short loc_64ed23
loc_64ed10:
mov eax, 2
jmp short loc_64ed23
loc_64ed17:
mov eax, 4
jmp short loc_64ed23
loc_64ed1e:
mov eax, 8
loc_64ed23:
test byte ptr [esi + 0486h], al
jne short loc_64ed37
test byte ptr [esi + 0487h], al
jne short loc_64ed37
xor al, al
jmp short loc_64ed39
loc_64ed37:
mov al, 1
loc_64ed39:
test dl, dl
pop esi
jne short loc_64ed45
test al, al
jne short loc_64ed45
xor eax, eax
ret
loc_64ed45:
mov eax, 1
ret
nop
loc_64ed4c:
dd offset loc_64ecc5
dd offset loc_64eccc
dd offset loc_64ecb7
dd offset loc_64ecbe
dd offset loc_64ecd1
loc_64ed60:
db 00h,01h,02h,03h,04h,04h,04h,04h,04h,04h,02h,090h
loc_64ed6c:
dd offset loc_64ed17
dd offset loc_64ed1e
dd offset loc_64ed09
dd offset loc_64ed10
dd offset loc_64ed23
loc_64ed80:
db 00h,01h,02h,03h,04h,04h,04h,04h,04h,04h,02h,090h,090h,090h,090h,090h
.text ends
end
