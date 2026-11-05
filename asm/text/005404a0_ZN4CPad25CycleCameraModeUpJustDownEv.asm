.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad25CycleCameraModeUpJustDownEv
public loc_5404b3
public loc_5404c1
public loc_5404cd
public loc_5404d5
public loc_5404d8
public loc_5404dc
.text segment byte public use32 'CODE'
_ZN4CPad25CycleCameraModeUpJustDownEv:
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,02Ch ; ja 0x5404d8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5404dc]
dd offset loc_5404dc
loc_5404b3:
cmp word ptr [ecx + 01Ah], 0
je short loc_5404d5
cmp word ptr [ecx + 04Ah], 0
jmp short loc_5404cd
loc_5404c1:
cmp word ptr [ecx + 010h], 0
je short loc_5404d5
cmp word ptr [ecx + 040h], 0
loc_5404cd:
jne short loc_5404d5
mov eax, 1
ret
loc_5404d5:
xor eax, eax
ret
loc_5404d8:
xor al, al
ret
nop
loc_5404dc:
dd offset loc_5404b3
dd offset loc_5404c1
dd offset loc_5404b3
dd offset loc_5404b3
nop
nop
nop
nop
.text ends
end
