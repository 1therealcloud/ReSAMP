.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_64ef70
public loc_64efbe
public loc_64efc6
public loc_64efce
public loc_64efe4
public loc_64efe7
public loc_64f001
public loc_64f009
public loc_64f00f
public loc_64f015
public loc_64f018
public loc_64f028
public loc_64f034
.text segment byte public use32 'CODE'
sub_64ef70:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 0590h]
xor al, al
cmp edx, 9
db 074h,066h ; je 0x64efe7
mov edx, dword ptr [ecx + 0384h]
push ebx
mov ebx, dword ptr [edx + 0CCh]
shr ebx, 9
test bl, 1
pop ebx
db 075h,050h ; jne 0x64efe7
movzx edx, byte ptr [edx + 0DEh]
add edx, 058h
cmp edx, 067h
db 074h,028h ; je 0x64efce
cmp edx, 068h
db 074h,023h ; je 0x64efce
mov edx, dword ptr [esp + 8]
add edx, -8
cmp edx, 3
db 077h,05Eh ; ja 0x64f015
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x64f018]
dd offset loc_64f018
loc_64efbe:
mov edx, dword ptr [ecx + 0468h]
db 0EBh,049h ; jmp 0x64f00f
loc_64efc6:
mov edx, dword ptr [ecx + 046Ch]
db 0EBh,041h ; jmp 0x64f00f
loc_64efce:
mov edx, dword ptr [esp + 8]
sub edx, 8
je short loc_64efe4
sub edx, 2
db 075h,039h ; jne 0x64f015
mov edx, dword ptr [ecx + 0460h]
db 0EBh,02Bh ; jmp 0x64f00f
loc_64efe4:
xor al, al
ret
loc_64efe7:
mov edx, dword ptr [esp + 8]
add edx, -8
cmp edx, 0Ah
db 077h,022h ; ja 0x64f015
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x64f034]
dd offset loc_64f034
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x64f028]
dd offset loc_64f028
loc_64f001:
mov edx, dword ptr [ecx + 0460h]
jmp short loc_64f00f
loc_64f009:
mov edx, dword ptr [ecx + 0464h]
loc_64f00f:
test edx, edx
je short loc_64f015
mov al, 1
loc_64f015:
ret
mov edi, edi
loc_64f018:
dd offset loc_64f009
dd offset loc_64efc6
dd offset loc_64f001
dd offset loc_64efbe
loc_64f028:
dd offset loc_64f001
dd offset loc_64f009
dd offset loc_64f015
loc_64f034:
db 00h,01h,00h,01h,02h,02h,02h,02h,02h,02h,00h,090h
.text ends
end
