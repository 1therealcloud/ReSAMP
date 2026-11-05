.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad16GetPedWalkUpDownEv
public loc_53fd4d
public loc_53fd52
public loc_53fd58
.text segment byte public use32 'CODE'
_ZN4CPad16GetPedWalkUpDownEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,018h ; jne 0x53fd52
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,0Ch ; ja 0x53fd52
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x53fd58]
dd offset loc_53fd58
loc_53fd4d:
mov ax, word ptr [ecx + 2]
ret
loc_53fd52:
xor ax, ax
ret
mov edi, edi
loc_53fd58:
dd offset loc_53fd4d
dd offset loc_53fd4d
dd offset loc_53fd4d
dd offset loc_53fd4d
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
