.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad7GetHornEv
public loc_53fefd
public loc_53ff06
public loc_53ff0f
public loc_53ff18
public loc_53ff1c
.text segment byte public use32 'CODE'
_ZN4CPad7GetHornEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,02Eh ; jne 0x53ff18
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,022h ; ja 0x53ff18
db 0FFh,024h,085h,01Ch,0FFh,053h,00h ; jmp dword ptr [eax*4 + 0x53ff1c]
loc_53fefd:
cmp word ptr [ecx + 024h], 0
setne al
ret
loc_53ff06:
cmp word ptr [ecx + 8], 0
setne al
ret
loc_53ff0f:
cmp word ptr [ecx + 0Ch], 0
setne al
ret
loc_53ff18:
xor al, al
ret
db 090h
loc_53ff1c:
dd offset loc_53fefd
db 06h,0FFh,053h,00h,0Fh,0FFh,053h,00h,0FDh,0FEh,053h,00h,090h,090h,090h,090h
.text ends
end
