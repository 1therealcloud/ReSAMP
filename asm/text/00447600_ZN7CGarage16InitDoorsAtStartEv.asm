.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CGarage16InitDoorsAtStartEv
public loc_44762a
public loc_447631
public loc_44763c
public loc_447640
public loc_44764c
.text segment byte public use32 'CODE'
_ZN7CGarage16InitDoorsAtStartEv:
mov al, byte ptr [ecx + 04Eh]
and al, 039h
or al, 040h
mov byte ptr [ecx + 04Eh], al
movzx eax, byte ptr [ecx + 04Ch]
xor edx, edx
dec eax
cmp eax, 02Ch
mov byte ptr [ecx + 04Dh], dl
mov dword ptr [ecx + 03Ch], edx
db 077h,020h ; ja 0x44763c
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x44764c]
dd offset loc_44764c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x447640]
dd offset loc_447640
loc_44762a:
mov byte ptr [ecx + 04Dh], dl
mov dword ptr [ecx + 038h], edx
ret
loc_447631:
mov byte ptr [ecx + 04Dh], 1
mov dword ptr [ecx + 038h], 03F800000h
loc_44763c:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_447640:
dd offset loc_44762a
dd offset loc_447631
dd offset loc_44763c
loc_44764c:
db 00h,01h,01h,01h,01h,00h,00h,00h,00h,00h,00h,00h,02h,00h,00h,00h
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
