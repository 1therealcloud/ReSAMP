.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones19NavigationZoneArrayE:byte
extern _ZN9CTheZones22TotalNumberOfZoneInfosE:byte
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
extern unk_ba379c:byte
extern unk_ba37b4:byte
public _ZN9CTheZones25AssignZoneInfoForThisZoneEt
public loc_5721a0
public loc_5721d5
public loc_5721d6
public loc_5721df
public loc_5721fe
.text segment byte public use32 'CODE'
_ZN9CTheZones25AssignZoneInfoForThisZoneEt:
push ebx
push ebp
push esi
mov si, word ptr [esp + 010h]
push edi
mov di, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
xor edx, edx
xor bl, bl
test di, di
jbe short loc_5721fe
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5721a0:
test bl, bl
jne short loc_5721df
cmp dx, si
je short loc_5721d6
movzx eax, dx
movzx ecx, si
shl eax, 5
mov ebp, dword ptr [eax + _ZN9CTheZones19NavigationZoneArrayE]
shl ecx, 5
cmp ebp, dword ptr [ecx + _ZN9CTheZones19NavigationZoneArrayE]
jne short loc_5721d5
mov eax, dword ptr [eax + unk_ba379c]
cmp eax, dword ptr [ecx + unk_ba379c]
jne short loc_5721d5
mov bl, 1
jmp short loc_5721d6
loc_5721d5:
inc edx
loc_5721d6:
cmp dx, di
jb short loc_5721a0
test bl, bl
je short loc_5721fe
loc_5721df:
movzx ecx, dx
pop edi
movzx edx, si
shl ecx, 5
mov ax, word ptr [ecx + unk_ba37b4]
pop esi
shl edx, 5
pop ebp
mov word ptr [edx + unk_ba37b4], ax
pop ebx
ret
loc_5721fe:
mov ax, word ptr ds:[_ZN9CTheZones22TotalNumberOfZoneInfosE]
movzx ecx, si
pop edi
shl ecx, 5
pop esi
mov word ptr [ecx + unk_ba37b4], ax
inc ax
pop ebp
mov word ptr ds:[_ZN9CTheZones22TotalNumberOfZoneInfosE], ax
pop ebx
ret
db 090h,090h
.text ends
end
