.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones19NavigationZoneArrayE:byte
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
extern unk_ba379c:byte
public CTheZones__FindZoneByLabelAndReturnIndex
public loc_572c60
public loc_572c90
public loc_572caa
public loc_572cb0
public loc_572cb4
.text segment byte public use32 'CODE'
CTheZones__FindZoneByLabelAndReturnIndex:
sub esp, 8
mov eax, dword ptr [esp + 0Ch]
push ebx
xor ebx, ebx
push esi
lea edx, [esp + 8]
push edi
mov dword ptr [esp + 0Ch], ebx
mov dword ptr [esp + 010h], ebx
sub edx, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_572c60:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
db 03Ah,0CBh ; cmp cl, bl
jne short loc_572c60
mov eax, dword ptr [esp + 01Ch]
sub eax, 2
jne short loc_572cb0
mov si, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
xor eax, eax
cmp si, bx
jbe short loc_572cb0
mov edi, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_572c90:
movzx ecx, ax
shl ecx, 5
mov ebx, dword ptr [ecx + _ZN9CTheZones19NavigationZoneArrayE]
cmp ebx, edx
jne short loc_572caa
mov ecx, dword ptr [ecx + unk_ba379c]
cmp ecx, edi
je short loc_572cb4
loc_572caa:
inc eax
cmp ax, si
jb short loc_572c90
loc_572cb0:
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
loc_572cb4:
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end
