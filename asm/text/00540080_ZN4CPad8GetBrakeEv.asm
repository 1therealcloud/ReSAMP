.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad8GetBrakeEv
public loc_54009d
public loc_5400a2
public loc_5400b3
public loc_5400b8
.text segment byte public use32 'CODE'
_ZN4CPad8GetBrakeEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,029h ; jne 0x5400b3
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,01Dh ; ja 0x5400b3
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5400b8]
dd offset loc_5400b8
loc_54009d:
mov ax, word ptr [ecx + 01Ch]
ret
loc_5400a2:
movsx eax, word ptr [ecx + 6]
shl eax, 1
xor ecx, ecx
test eax, eax
setl cl
dec ecx
and eax, ecx
ret
loc_5400b3:
xor ax, ax
ret
nop
loc_5400b8:
dd offset loc_54009d
dd offset loc_54009d
dd offset loc_54009d
dd offset loc_5400a2
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
