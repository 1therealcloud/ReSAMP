.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
extern unk_c9214c:byte
extern unk_c92150:byte
public _ZN24CControllerConfigManager33UpdateJoyInConfigMenus_ButtonDownEii
public loc_52dae7
public loc_52daf0
public loc_52daf9
public loc_52db02
public loc_52db0b
public loc_52db19
public loc_52db22
public loc_52db2b
public loc_52db34
public loc_52db3d
public loc_52db46
public loc_52db4f
public loc_52db56
public loc_52db7d
public loc_52db89
public loc_52db98
public loc_52dba4
public loc_52dbb0
public loc_52dbb7
public loc_52dbb8
public loc_52dbbc
public loc_52dbec
public loc_52dbfc
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager33UpdateJoyInConfigMenus_ButtonDownEii:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
db 0Fh,084h,0FBh,00h,00h,00h ; je 0x52dbb8
push esi
mov esi, dword ptr [esp + 010h]
push esi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test eax, eax
db 0Fh,084h,0E4h,00h,00h,00h ; je 0x52dbb7
lea edx, [edi - 5]
cmp edx, 0Bh
mov ecx, 0FFh
db 077h,076h ; ja 0x52db56
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x52dbbc]
dd offset loc_52dbbc
loc_52dae7:
mov word ptr [eax + 0BCh], cx
jmp short loc_52db56
loc_52daf0:
mov word ptr [eax + 0BAh], cx
jmp short loc_52db56
loc_52daf9:
mov word ptr [eax + 0BEh], cx
jmp short loc_52db56
loc_52db02:
mov word ptr [eax + 0B8h], cx
jmp short loc_52db56
loc_52db0b:
cmp esi, 1
jne short loc_52db56
mov word ptr [eax + 0C0h], cx
jmp short loc_52db56
loc_52db19:
mov word ptr [eax + 0CEh], cx
jmp short loc_52db56
loc_52db22:
mov word ptr [eax + 0CCh], cx
jmp short loc_52db56
loc_52db2b:
mov word ptr [eax + 0C2h], cx
jmp short loc_52db56
loc_52db34:
mov word ptr [eax + 0B4h], cx
jmp short loc_52db56
loc_52db3d:
mov word ptr [eax + 0B0h], cx
jmp short loc_52db56
loc_52db46:
mov word ptr [eax + 0B6h], cx
jmp short loc_52db56
loc_52db4f:
mov word ptr [eax + 0B2h], cx
loc_52db56:
cmp dword ptr ds:[unk_c9214c], 03427h
db 075h,027h ; jne 0x52db89
cmp dword ptr ds:[unk_c92150], 01190h
db 075h,01Bh ; jne 0x52db89
lea edx, [edi - 1]
cmp edx, 3
db 077h,041h ; ja 0x52dbb7
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x52dbec]
dd offset loc_52dbec
loc_52db7d:
pop esi
mov word ptr [eax + 0C6h], cx
pop edi
ret 8
loc_52db89:
lea edx, [edi - 1]
cmp edx, 3
db 077h,026h ; ja 0x52dbb7
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x52dbfc]
dd offset loc_52dbfc
loc_52db98:
pop esi
mov word ptr [eax + 0C4h], cx
pop edi
ret 8
loc_52dba4:
pop esi
mov word ptr [eax + 0C8h], cx
pop edi
ret 8
loc_52dbb0:
mov word ptr [eax + 0CAh], cx
loc_52dbb7:
pop esi
loc_52dbb8:
pop edi
ret 8
loc_52dbbc:
dd offset loc_52db4f
dd offset loc_52db46
dd offset loc_52db3d
dd offset loc_52db34
dd offset loc_52db2b
dd offset loc_52db22
dd offset loc_52db19
dd offset loc_52db0b
dd offset loc_52db02
dd offset loc_52daf9
dd offset loc_52daf0
dd offset loc_52dae7
loc_52dbec:
dd offset loc_52db7d
dd offset loc_52dbb0
dd offset loc_52dba4
dd offset loc_52db98
loc_52dbfc:
dd offset loc_52dbb0
dd offset loc_52dba4
dd offset loc_52db98
dd offset loc_52db7d
nop
nop
nop
nop
.text ends
end
