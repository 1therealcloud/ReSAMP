.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad14GetCarGunFiredEv
public loc_53ffb6
public loc_53ffbb
public loc_53ffd8
.text segment byte public use32 'CODE'
_ZN4CPad14GetCarGunFiredEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_53ffd8
movzx eax, word ptr [ecx + 010Ah]
test eax, eax
jl short loc_53ffd8
cmp eax, 2
jle short loc_53ffbb
cmp eax, 3
jne short loc_53ffd8
cmp word ptr [ecx + 0Ch], 0
je short loc_53ffd8
loc_53ffb6:
mov ax, 1
ret
loc_53ffbb:
cmp word ptr [ecx + 022h], 0
jne short loc_53ffb6
mov al, byte ptr [ecx + 011Ch]
test al, al
jne short loc_53ffd8
cmp word ptr [ecx + 8], 0
je short loc_53ffd8
mov ax, 2
ret
loc_53ffd8:
xor ax, ax
ret
db 090h,090h,090h,090h
.text ends
end
