.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_87100c:byte
extern unk_871010:byte
extern unk_871014:byte
extern unk_8d33a8:byte
extern unk_8d33c0:byte
public CVehicle__GetExtraPartsAngle
public loc_6a218a
public loc_6a21a4
public loc_6a21c8
public loc_6a21ec
public loc_6a2206
.text segment byte public use32 'CODE'
CVehicle__GetExtraPartsAngle:
push ecx
mov dx, word ptr [ecx + 086Ch]
test dx, dx
push esi
jbe near ptr loc_6a2206
mov ax, word ptr [ecx + 022h]
cmp ax, 0196h
jne short loc_6a218a
mov esi, dword ptr [ecx + 06A0h]
test esi, esi
je short loc_6a218a
movzx eax, dx
mov dword ptr [esp + 4], eax
pop esi
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_8d33a8]
pop ecx
ret
loc_6a218a:
cmp ax, 01BBh
jne short loc_6a21a4
movzx ecx, dx
mov dword ptr [esp + 4], ecx
pop esi
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_87100c]
pop ecx
ret
loc_6a21a4:
cmp ax, 01E6h
jne short loc_6a21c8
mov esi, dword ptr [ecx + 0698h]
test esi, esi
je short loc_6a21c8
movzx edx, dx
mov dword ptr [esp + 4], edx
pop esi
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_871010]
pop ecx
ret
loc_6a21c8:
cmp ax, 0250h
jne short loc_6a21ec
mov esi, dword ptr [ecx + 06A8h]
test esi, esi
je short loc_6a21ec
movzx eax, dx
mov dword ptr [esp + 4], eax
pop esi
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_8d33c0]
pop ecx
ret
loc_6a21ec:
cmp ax, 0212h
jne short loc_6a2206
movzx ecx, dx
mov dword ptr [esp + 4], ecx
pop esi
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_871014]
pop ecx
ret
loc_6a2206:
fld dword ptr ds:[fZero]
pop esi
pop ecx
ret
db 090h
.text ends
end
