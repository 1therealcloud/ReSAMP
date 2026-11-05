.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_669F30
public loc_669f55
public loc_669f5b
.text segment byte public use32 'CODE'
dummy_669F30:
mov eax, 0FFFFh
cmp word ptr [ecx + 01Ch], ax
je short loc_669f5b
cmp word ptr [ecx + 018h], ax
je short loc_669f5b
mov ax, word ptr [ecx + 01Ch]
cmp ax, word ptr [ecx + 018h]
jne short loc_669f55
mov dx, word ptr [ecx + 01Eh]
cmp dx, word ptr [ecx + 01Ah]
je short loc_669f5b
loc_669f55:
mov eax, 1
ret
loc_669f5b:
xor eax, eax
ret
db 090h,090h
.text ends
end
