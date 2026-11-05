.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CVehicle17SelectPlaneWeaponEb13eOrdnanceType
public loc_6d4922
public loc_6d4936
public loc_6d4955
public loc_6d4969
public loc_6d4984
public loc_6d4998
public loc_6d49b2
public loc_6d49bc
public loc_6d49d0
public loc_6d49eb
public loc_6d49f7
public loc_6d4a0b
public loc_6d4a11
public loc_6d4a14
public loc_6d4a2c
.text segment byte public use32 'CODE'
_ZN8CVehicle17SelectPlaneWeaponEb13eOrdnanceType:
movsx eax, word ptr [ecx + 022h]
add eax, 0FFFFFE57h
cmp eax, 097h
db 0Fh,087h,0FDh,00h,00h,00h ; ja 0x6d4a11
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d4a2c]
dd offset loc_6d4a2c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d4a14]
dd offset loc_6d4a14
loc_6d4922:
mov al, byte ptr [esp + 4]
test al, al
mov eax, 1
jne short loc_6d4936
movzx eax, byte ptr [ecx + 0513h]
loc_6d4936:
cmp dword ptr [esp + 8], 1
mov byte ptr [ecx + 0513h], al
jne near ptr loc_6d49eb
mov eax, 4
mov byte ptr [ecx + 0513h], al
ret 8
loc_6d4955:
mov al, byte ptr [esp + 4]
test al, al
mov eax, 1
jne short loc_6d4969
movzx eax, byte ptr [ecx + 0513h]
loc_6d4969:
cmp dword ptr [esp + 8], 1
mov byte ptr [ecx + 0513h], al
jne short loc_6d49eb
mov eax, 2
mov byte ptr [ecx + 0513h], al
ret 8
loc_6d4984:
mov al, byte ptr [esp + 4]
test al, al
mov eax, 1
jne short loc_6d4998
movzx eax, byte ptr [ecx + 0513h]
loc_6d4998:
mov byte ptr [ecx + 0513h], al
mov eax, dword ptr [esp + 8]
dec eax
je short loc_6d49b2
dec eax
jne short loc_6d4a11
mov byte ptr [ecx + 0513h], 3
ret 8
loc_6d49b2:
mov byte ptr [ecx + 0513h], 4
ret 8
loc_6d49bc:
mov al, byte ptr [esp + 4]
test al, al
mov eax, 1
jne short loc_6d49d0
movzx eax, byte ptr [ecx + 0513h]
loc_6d49d0:
cmp dword ptr [esp + 8], 1
mov byte ptr [ecx + 0513h], al
jne short loc_6d49eb
mov eax, 4
mov byte ptr [ecx + 0513h], al
ret 8
loc_6d49eb:
movzx eax, al
mov byte ptr [ecx + 0513h], al
ret 8
loc_6d49f7:
mov al, byte ptr [esp + 4]
test al, al
mov eax, 1
jne short loc_6d4a0b
movzx eax, byte ptr [ecx + 0513h]
loc_6d4a0b:
mov byte ptr [ecx + 0513h], al
loc_6d4a11:
ret 8
loc_6d4a14:
dd offset loc_6d4922
dd offset loc_6d49f7
dd offset loc_6d4955
dd offset loc_6d4984
dd offset loc_6d49bc
dd offset loc_6d4a11
loc_6d4a2c:
db 00h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,01h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,01h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,02h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,03h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
