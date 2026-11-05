.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad23ForceCameraBehindPlayerEv
public loc_540afd
public loc_540b06
public loc_540b0f
public loc_540b18
public loc_540b1c
.text segment byte public use32 'CODE'
_ZN4CPad23ForceCameraBehindPlayerEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,02Eh ; jne 0x540b18
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,022h ; ja 0x540b18
db 0FFh,024h,085h,01Ch,0Bh,054h,00h ; jmp dword ptr [eax*4 + 0x540b1c]
loc_540afd:
cmp word ptr [ecx + 8], 0
setne al
ret
loc_540b06:
cmp word ptr [ecx + 01Eh], 0
setne al
ret
loc_540b0f:
cmp word ptr [ecx + 022h], 0
setne al
ret
loc_540b18:
xor al, al
ret
db 090h
loc_540b1c:
dd offset loc_540afd
db 0FDh,0Ah,054h,00h,06h,0Bh,054h,00h,0Fh,0Bh,054h,00h,090h,090h,090h,090h
.text ends
end
