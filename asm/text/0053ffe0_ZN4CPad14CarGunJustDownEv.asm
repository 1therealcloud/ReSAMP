.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPad__LeftShoulder1JustDown:near
public _ZN4CPad14CarGunJustDownEv
public loc_54000d
public loc_540012
public loc_540020
public loc_540038
.text segment byte public use32 'CODE'
_ZN4CPad14CarGunJustDownEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_540038
movzx eax, word ptr [ecx + 010Ah]
test eax, eax
jl short loc_540038
cmp eax, 2
jle short loc_540012
cmp eax, 3
jne short loc_540038
cmp word ptr [ecx + 0Ch], 0
je short loc_540038
cmp word ptr [ecx + 03Ch], 0
jne short loc_540038
loc_54000d:
mov ax, 1
ret
loc_540012:
cmp word ptr [ecx + 022h], 0
je short loc_540020
cmp word ptr [ecx + 052h], 0
je short loc_54000d
loc_540020:
mov al, byte ptr [ecx + 011Ch]
test al, al
jne short loc_540038
call near ptr CPad__LeftShoulder1JustDown
test al, al
je short loc_540038
mov ax, 2
ret
loc_540038:
xor ax, ax
ret
db 090h,090h,090h,090h
.text ends
end
