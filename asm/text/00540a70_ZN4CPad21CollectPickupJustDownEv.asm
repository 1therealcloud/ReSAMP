.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad21CollectPickupJustDownEv
public loc_540a8d
public loc_540a9b
public loc_540aa9
public loc_540ab5
public loc_540abd
public loc_540ac0
public loc_540ac4
.text segment byte public use32 'CODE'
_ZN4CPad21CollectPickupJustDownEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,046h ; jne 0x540ac0
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,03Ah ; ja 0x540ac0
db 0FFh,024h,085h,0C4h,0Ah,054h,00h ; jmp dword ptr [eax*4 + 0x540ac4]
loc_540a8d:
cmp word ptr [ecx + 8], 0
je short loc_540abd
cmp word ptr [ecx + 038h], 0
jmp short loc_540ab5
loc_540a9b:
cmp word ptr [ecx + 01Eh], 0
je short loc_540abd
cmp word ptr [ecx + 04Eh], 0
jmp short loc_540ab5
loc_540aa9:
cmp word ptr [ecx + 022h], 0
je short loc_540abd
cmp word ptr [ecx + 052h], 0
loc_540ab5:
jne short loc_540abd
mov eax, 1
ret
loc_540abd:
xor eax, eax
ret
loc_540ac0:
xor al, al
ret
db 090h
loc_540ac4:
dd offset loc_540a8d
db 08Dh,0Ah,054h,00h,09Bh,0Ah,054h,00h,0A9h,0Ah,054h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
