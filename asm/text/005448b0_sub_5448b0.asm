.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5448b0
public loc_5448bb
public loc_5448d2
public loc_5448e0
public loc_5448e9
public loc_5448f5
public loc_5448fe
public loc_544903
public loc_54490e
public loc_544913
public loc_54492a
public loc_544933
public loc_544938
public loc_544954
.text segment byte public use32 'CODE'
sub_5448b0:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_5448bb
mov byte ptr [eax], 0
loc_5448bb:
mov edx, dword ptr [esp + 4]
cmp edx, 036h
db 077h,06Fh ; ja 0x544933
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x544954]
dd offset loc_544954
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x544938]
dd offset loc_544938
loc_5448d2:
test dword ptr [ecx + 040h], 0200000h
je short loc_544933
xor al, al
ret 8
loc_5448e0:
test dword ptr [ecx + 040h], 040000h
jne short loc_5448fe
loc_5448e9:
test eax, eax
je short loc_544933
mov byte ptr [eax], 1
mov al, 1
ret 8
loc_5448f5:
test dword ptr [ecx + 040h], 080000h
je short loc_544933
loc_5448fe:
xor al, al
ret 8
loc_544903:
mov ecx, dword ptr [ecx + 040h]
shr ecx, 017h
test cl, 1
je short loc_5448e9
loc_54490e:
xor al, al
ret 8
loc_544913:
mov ecx, dword ptr [ecx + 040h]
mov edx, ecx
shr edx, 017h
test dl, 1
jne short loc_54490e
test ecx, 080000h
jne short loc_54490e
jmp short loc_5448e9
loc_54492a:
test dword ptr [ecx + 040h], 0100000h
jne short loc_54490e
loc_544933:
mov al, 1
ret 8
loc_544938:
dd offset loc_5448d2
dd offset loc_544903
dd offset loc_544913
dd offset loc_5448e0
dd offset loc_5448f5
dd offset loc_54492a
dd offset loc_544933
loc_544954:
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 01h,06h,02h,01h,01h,01h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,01h,01h,04h,03h,01h,01h,06h,06h,06h,06h,06h,06h,06h
db 06h,05h,05h,01h,03h,06h,05h,090h,090h,090h,090h,090h
.text ends
end
