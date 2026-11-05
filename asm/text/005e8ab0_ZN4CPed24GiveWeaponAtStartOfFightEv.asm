.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej:near
public _ZN4CPed24GiveWeaponAtStartOfFightEv
public loc_5e8af9
public loc_5e8b38
public loc_5e8b79
public loc_5e8bb6
public loc_5e8bb8
public loc_5e8bc4
.text segment byte public use32 'CODE'
_ZN4CPed24GiveWeaponAtStartOfFightEv:
push esi
mov esi, ecx
cmp byte ptr [esi + 0484h], 2
db 0Fh,084h,0F6h,00h,00h,00h ; je 0x5e8bb6
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + esi*1 + 05A0h]
test ecx, ecx
db 0Fh,085h,0DDh,00h,00h,00h ; jne 0x5e8bb6
mov eax, dword ptr [esi + 0598h]
add eax, -7
cmp eax, 0Fh
db 0Fh,087h,0CBh,00h,00h,00h ; ja 0x5e8bb6
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x5e8bc4]
dd offset loc_5e8bc4
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5e8bb8]
dd offset loc_5e8bb8
loc_5e8af9:
xor edx, edx
mov dx, word ptr [esi + 020h]
and edx, 03FFh
cmp edx, 0C8h
jae short loc_5e8b38
cmp dword ptr [esi + 0710h], 037h
jne short loc_5e8b38
push 032h
push 4
mov ecx, esi
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push 1
push 4
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
loc_5e8b38:
xor ecx, ecx
mov cx, word ptr [esi + 020h]
and ecx, 03FFh
cmp ecx, 0190h
jae short loc_5e8bb6
cmp dword ptr [esi + 0710h], 037h
jne short loc_5e8bb6
push 032h
push 016h
mov ecx, esi
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push 1
push 016h
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [eax + 014h]
add esp, 8
push edx
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
pop esi
ret
loc_5e8b79:
xor eax, eax
mov ax, word ptr [esi + 020h]
and eax, 03FFh
cmp eax, 0190h
jae short loc_5e8bb6
cmp dword ptr [esi + 0710h], 037h
jne short loc_5e8bb6
push 032h
push 016h
mov ecx, esi
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push 1
push 016h
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 014h]
add esp, 8
push ecx
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
loc_5e8bb6:
pop esi
ret
loc_5e8bb8:
dd offset loc_5e8b79
dd offset loc_5e8af9
dd offset loc_5e8bb6
loc_5e8bc4:
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,01h,02h,02h,01h,02h,01h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
