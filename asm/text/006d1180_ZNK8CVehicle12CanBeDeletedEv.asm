.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK8CVehicle12CanBeDeletedEv
public loc_6d11b7
public loc_6d11ba
public loc_6d11c0
public loc_6d11e7
public loc_6d11fb
public loc_6d1216
public loc_6d121a
public loc_6d1220
.text segment byte public use32 'CODE'
_ZNK8CVehicle12CanBeDeletedEv:
mov al, byte ptr [ecx + 0485h]
test al, al
jne short loc_6d11b7
mov al, byte ptr [ecx + 0487h]
test al, al
jne short loc_6d11b7
mov eax, dword ptr [ecx + 0460h]
test eax, eax
je short loc_6d11ba
cmp byte ptr [eax + 0484h], 2
je short loc_6d11b7
mov eax, dword ptr [eax + 0530h]
cmp eax, 032h
je short loc_6d11ba
cmp eax, 037h
je short loc_6d11ba
loc_6d11b7:
xor al, al
ret
loc_6d11ba:
push esi
xor esi, esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6d11c0:
movzx eax, si
mov eax, dword ptr [ecx + eax*4 + 0464h]
test eax, eax
je short loc_6d11fb
cmp byte ptr [eax + 0484h], 2
db 074h,03Fh ; je 0x6d1216
mov edx, dword ptr [eax + 0530h]
cmp edx, 032h
je short loc_6d11e7
cmp edx, 037h
db 075h,02Fh ; jne 0x6d1216
loc_6d11e7:
test eax, eax
je short loc_6d11fb
mov eax, dword ptr [eax + 0530h]
cmp eax, 032h
je short loc_6d11fb
cmp eax, 037h
db 075h,01Bh ; jne 0x6d1216
loc_6d11fb:
inc esi
cmp si, 8
jb short loc_6d11c0
movzx eax, byte ptr [ecx + 04A4h]
dec eax
cmp eax, 3
db 077h,0Bh ; ja 0x6d121a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d1220]
dd offset loc_6d1220
loc_6d1216:
xor al, al
pop esi
ret
loc_6d121a:
mov al, 1
pop esi
ret
mov edi, edi
loc_6d1220:
dd offset loc_6d121a
dd offset loc_6d1216
dd offset loc_6d121a
dd offset loc_6d1216
.text ends
end
