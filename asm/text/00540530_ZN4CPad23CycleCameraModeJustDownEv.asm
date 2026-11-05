.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad23CycleCameraModeJustDownEv
public loc_540543
public loc_540551
public loc_54055d
public loc_54055f
public loc_54056b
public loc_540579
public loc_54057c
public loc_540584
public loc_540594
.text segment byte public use32 'CODE'
_ZN4CPad23CycleCameraModeJustDownEv:
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,03Dh ; ja 0x540579
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x540584]
dd offset loc_540584
loc_540543:
cmp word ptr [ecx + 01Ah], 0
je short loc_54055f
cmp word ptr [ecx + 04Ah], 0
jmp short loc_54055d
loc_540551:
cmp word ptr [ecx + 010h], 0
je short loc_54055f
cmp word ptr [ecx + 040h], 0
loc_54055d:
db 074h,01Dh ; je 0x54057c
loc_54055f:
cmp eax, 3
db 077h,015h ; ja 0x540579
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x540594]
dd offset loc_540594
loc_54056b:
cmp word ptr [ecx + 012h], 0
je short loc_540579
cmp word ptr [ecx + 042h], 0
je short loc_54057c
loc_540579:
xor eax, eax
ret
loc_54057c:
mov eax, 1
ret
mov edi, edi
loc_540584:
dd offset loc_540543
dd offset loc_540551
dd offset loc_540543
dd offset loc_540543
loc_540594:
dd offset loc_540579
dd offset loc_54056b
dd offset loc_540579
dd offset loc_540579
nop
nop
nop
nop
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
