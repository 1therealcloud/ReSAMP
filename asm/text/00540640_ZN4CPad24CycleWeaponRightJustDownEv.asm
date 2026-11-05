.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad24CycleWeaponRightJustDownEv
public loc_540654
public loc_540657
public loc_54066b
.text segment byte public use32 'CODE'
_ZN4CPad24CycleWeaponRightJustDownEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_540654
mov al, byte ptr [ecx + 011Dh]
test al, al
je short loc_540657
loc_540654:
xor al, al
ret
loc_540657:
cmp word ptr [ecx + 0Eh], 0
je short loc_54066b
cmp word ptr [ecx + 03Eh], 0
jne short loc_54066b
mov eax, 1
ret
loc_54066b:
xor eax, eax
ret
db 090h,090h
.text ends
end
