.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager13SetDoorStatusEij
public loc_6c21f3
public loc_6c21fd
public loc_6c2207
public loc_6c2211
public loc_6c2218
public loc_6c221c
.text segment byte public use32 'CODE'
_ZN14CDamageManager13SetDoorStatusEij:
mov eax, dword ptr [esp + 4]
add eax, -8
cmp eax, 3
db 077h,02Ch ; ja 0x6c2218
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6c221c]
dd offset loc_6c221c
loc_6c21f3:
mov al, byte ptr [esp + 8]
mov byte ptr [ecx + 0Bh], al
ret 8
loc_6c21fd:
mov dl, byte ptr [esp + 8]
mov byte ptr [ecx + 0Ch], dl
ret 8
loc_6c2207:
mov al, byte ptr [esp + 8]
mov byte ptr [ecx + 0Dh], al
ret 8
loc_6c2211:
mov dl, byte ptr [esp + 8]
mov byte ptr [ecx + 0Eh], dl
loc_6c2218:
ret 8
nop
loc_6c221c:
dd offset loc_6c21fd
dd offset loc_6c2211
dd offset loc_6c21f3
dd offset loc_6c2207
nop
nop
nop
nop
.text ends
end
