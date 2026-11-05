.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad12GetHandBrakeEv
public loc_54005d
public loc_540062
public loc_540067
public loc_54006c
public loc_540070
.text segment byte public use32 'CODE'
_ZN4CPad12GetHandBrakeEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,022h ; jne 0x54006c
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,016h ; ja 0x54006c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x540070]
dd offset loc_540070
loc_54005d:
mov ax, word ptr [ecx + 0Ch]
ret
loc_540062:
mov ax, word ptr [ecx + 01Eh]
ret
loc_540067:
mov ax, word ptr [ecx + 8]
ret
loc_54006c:
xor ax, ax
ret
loc_540070:
dd offset loc_54005d
dd offset loc_54005d
dd offset loc_540062
dd offset loc_540067
.text ends
end
