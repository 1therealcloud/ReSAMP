.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern unk_96f854:byte
extern unk_96f974:byte
public sub_49d420
public loc_49d4c6
.text segment byte public use32 'CODE'
sub_49d420:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, esi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 3
je near ptr loc_49d4c6
mov ecx, esi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 5
je near ptr loc_49d4c6
mov ax, word ptr [esi + 03A6h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_49d4c6
movzx ecx, ax
shr ecx, 0Ah
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
je short loc_49d4c6
mov cx, word ptr [esi + 03A4h]
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je short loc_49d4c6
movzx edx, cx
shr edx, 0Ah
mov esi, dword ptr [edx*4 + unk_96f854]
test esi, esi
je short loc_49d4c6
movzx eax, ax
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov esi, dword ptr [edx*4 + unk_96f974]
mov bl, byte ptr [esi + eax*1 + 0Ch]
mov dl, 4
db 084h,0DAh ; test dl, bl
je short loc_49d4c6
movzx eax, cx
mov ecx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ecx, 0Ah
mov ecx, dword ptr [ecx*4 + unk_96f974]
test byte ptr [ecx + eax*1 + 0Ch], dl
jne short loc_49d4c6
pop esi
mov al, 1
pop ebx
ret
loc_49d4c6:
pop esi
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
