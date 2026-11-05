.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad14TargetJustDownEv
public loc_5406dd
public loc_5406e0
public loc_5406ee
public loc_5406f4
.text segment byte public use32 'CODE'
_ZN4CPad14TargetJustDownEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_5406f4
movzx eax, word ptr [ecx + 010Ah]
test eax, eax
jl short loc_5406f4
cmp eax, 2
jle short loc_5406e0
cmp eax, 3
jne short loc_5406f4
cmp word ptr [ecx + 8], 0
je short loc_5406dd
cmp word ptr [ecx + 038h], 0
je short loc_5406ee
loc_5406dd:
xor eax, eax
ret
loc_5406e0:
cmp word ptr [ecx + 0Ch], 0
je short loc_5406dd
cmp word ptr [ecx + 03Ch], 0
jne short loc_5406dd
loc_5406ee:
mov eax, 1
ret
loc_5406f4:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
