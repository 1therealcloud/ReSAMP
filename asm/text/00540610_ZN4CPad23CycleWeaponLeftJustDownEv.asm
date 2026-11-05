.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad23CycleWeaponLeftJustDownEv
public loc_540624
public loc_540627
public loc_54063b
.text segment byte public use32 'CODE'
_ZN4CPad23CycleWeaponLeftJustDownEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_540624
mov al, byte ptr [ecx + 011Dh]
test al, al
je short loc_540627
loc_540624:
xor al, al
ret
loc_540627:
cmp word ptr [ecx + 0Ah], 0
je short loc_54063b
cmp word ptr [ecx + 03Ah], 0
jne short loc_54063b
mov eax, 1
ret
loc_54063b:
xor eax, eax
ret
db 090h,090h
.text ends
end
