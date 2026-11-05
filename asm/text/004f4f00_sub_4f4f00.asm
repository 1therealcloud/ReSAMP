.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4f4f00
public loc_4f4f2b
public loc_4f4f2f
public loc_4f4f34
public loc_4f4f3c
public loc_4f4f48
.text segment byte public use32 'CODE'
sub_4f4f00:
mov al, byte ptr [ecx + 0A4h]
test al, al
db 074h,02Ah ; je 0x4f4f34
mov eax, dword ptr [ecx + 4]
test eax, eax
db 074h,023h ; je 0x4f4f34
movsx eax, byte ptr [ecx + 09Ch]
cmp eax, 026h
db 077h,017h ; ja 0x4f4f34
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4f4f48]
dd offset loc_4f4f48
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4f4f3c]
dd offset loc_4f4f3c
loc_4f4f2b:
xor ax, ax
ret
loc_4f4f2f:
mov ax, 1
ret
loc_4f4f34:
mov ax, 2
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f4f3c:
dd offset loc_4f4f2b
dd offset loc_4f4f2f
dd offset loc_4f4f34
loc_4f4f48:
db 00h,00h,00h,02h,00h,00h,02h,02h,02h,00h,00h,02h,02h,02h,00h,02h
db 02h,02h,02h,02h,02h,02h,00h,00h,02h,01h,02h,02h,02h,01h,01h,00h
db 02h,02h,02h,02h,02h,02h,00h,090h
.text ends
end
