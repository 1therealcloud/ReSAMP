.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96f854:byte
public _ZN8CCarCtrl24StopCarIfNodesAreInvalidEP8CVehicle
public loc_42260e
.text segment byte public use32 'CODE'
_ZN8CCarCtrl24StopCarIfNodesAreInvalidEP8CVehicle:
mov eax, dword ptr [esp + 4]
mov cx, word ptr [eax + 03A4h]
mov edx, 0FFFFh
cmp cx, dx
push esi
je short loc_42260e
movzx ecx, cx
shr ecx, 0Ah
mov esi, dword ptr [ecx*4 + unk_96f854]
test esi, esi
je short loc_42260e
mov cx, word ptr [eax + 03A6h]
cmp cx, dx
je short loc_42260e
movzx ecx, cx
shr ecx, 0Ah
mov esi, dword ptr [ecx*4 + unk_96f854]
test esi, esi
je short loc_42260e
cmp word ptr [eax + 0390h], dx
je short loc_42260e
movzx ecx, word ptr [eax + 0390h]
mov esi, dword ptr [ecx*4 + unk_96f854]
test esi, esi
je short loc_42260e
cmp word ptr [eax + 0394h], dx
je short loc_42260e
movzx edx, word ptr [eax + 0394h]
mov ecx, dword ptr [edx*4 + unk_96f854]
test ecx, ecx
je short loc_42260e
xor al, al
pop esi
ret
loc_42260e:
or byte ptr [eax + 03DCh], 1
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
