.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
extern unk_c9214c:byte
extern unk_c92150:byte
public _ZN24CControllerConfigManager31UpdateJoyInConfigMenus_ButtonUpEii
public loc_52dc55
public loc_52dc5e
public loc_52dc67
public loc_52dc70
public loc_52dc79
public loc_52dc87
public loc_52dc90
public loc_52dc99
public loc_52dca2
public loc_52dcab
public loc_52dcb4
public loc_52dcbd
public loc_52dcc4
public loc_52dceb
public loc_52dcf8
public loc_52dd07
public loc_52dd14
public loc_52dd21
public loc_52dd28
public loc_52dd29
public loc_52dd30
public loc_52dd60
public loc_52dd70
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager31UpdateJoyInConfigMenus_ButtonUpEii:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
xor esi, esi
cmp ebx, esi
db 0Fh,084h,0F9h,00h,00h,00h ; je 0x52dd29
push edi
mov edi, dword ptr [esp + 014h]
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp eax, esi
db 0Fh,084h,0E2h,00h,00h,00h ; je 0x52dd28
lea ecx, [ebx - 5]
cmp ecx, 0Bh
db 077h,076h ; ja 0x52dcc4
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x52dd30]
dd offset loc_52dd30
loc_52dc55:
mov word ptr [eax + 0BCh], si
jmp short loc_52dcc4
loc_52dc5e:
mov word ptr [eax + 0BAh], si
jmp short loc_52dcc4
loc_52dc67:
mov word ptr [eax + 0BEh], si
jmp short loc_52dcc4
loc_52dc70:
mov word ptr [eax + 0B8h], si
jmp short loc_52dcc4
loc_52dc79:
cmp edi, 1
jne short loc_52dcc4
mov word ptr [eax + 0C0h], si
jmp short loc_52dcc4
loc_52dc87:
mov word ptr [eax + 0CEh], si
jmp short loc_52dcc4
loc_52dc90:
mov word ptr [eax + 0CCh], si
jmp short loc_52dcc4
loc_52dc99:
mov word ptr [eax + 0C2h], si
jmp short loc_52dcc4
loc_52dca2:
mov word ptr [eax + 0B4h], si
jmp short loc_52dcc4
loc_52dcab:
mov word ptr [eax + 0B0h], si
jmp short loc_52dcc4
loc_52dcb4:
mov word ptr [eax + 0B6h], si
jmp short loc_52dcc4
loc_52dcbd:
mov word ptr [eax + 0B2h], si
loc_52dcc4:
cmp dword ptr ds:[unk_c9214c], 03427h
db 075h,028h ; jne 0x52dcf8
cmp dword ptr ds:[unk_c92150], 01190h
db 075h,01Ch ; jne 0x52dcf8
lea ecx, [ebx - 1]
cmp ecx, 3
db 077h,044h ; ja 0x52dd28
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x52dd60]
dd offset loc_52dd60
loc_52dceb:
pop edi
mov word ptr [eax + 0C6h], si
pop esi
pop ebx
ret 8
loc_52dcf8:
lea ecx, [ebx - 1]
cmp ecx, 3
db 077h,028h ; ja 0x52dd28
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x52dd70]
dd offset loc_52dd70
loc_52dd07:
pop edi
mov word ptr [eax + 0C4h], si
pop esi
pop ebx
ret 8
loc_52dd14:
pop edi
mov word ptr [eax + 0C8h], si
pop esi
pop ebx
ret 8
loc_52dd21:
mov word ptr [eax + 0CAh], si
loc_52dd28:
pop edi
loc_52dd29:
pop esi
pop ebx
ret 8
mov edi, edi
loc_52dd30:
dd offset loc_52dcbd
dd offset loc_52dcb4
dd offset loc_52dcab
dd offset loc_52dca2
dd offset loc_52dc99
dd offset loc_52dc90
dd offset loc_52dc87
dd offset loc_52dc79
dd offset loc_52dc70
dd offset loc_52dc67
dd offset loc_52dc5e
dd offset loc_52dc55
loc_52dd60:
dd offset loc_52dceb
dd offset loc_52dd21
dd offset loc_52dd14
dd offset loc_52dd07
loc_52dd70:
dd offset loc_52dd21
dd offset loc_52dd14
dd offset loc_52dd07
dd offset loc_52dceb
.text ends
end
