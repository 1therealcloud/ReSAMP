.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad19GetLookBehindForCarEv
public loc_53fe7d
public loc_53fe8f
public loc_53fe91
public loc_53fea3
public loc_53fea5
public loc_53feb3
.text segment byte public use32 'CODE'
_ZN4CPad19GetLookBehindForCarEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_53fe7d
xor al, al
ret
loc_53fe7d:
cmp word ptr [ecx + 0Ah], 0
jne short loc_53fe8f
cmp word ptr [ecx + 03Ah], 0
jne short loc_53fe8f
xor dl, dl
jmp short loc_53fe91
loc_53fe8f:
mov dl, 1
loc_53fe91:
cmp word ptr [ecx + 0Eh], 0
jne short loc_53fea3
cmp word ptr [ecx + 03Eh], 0
jne short loc_53fea3
xor al, al
jmp short loc_53fea5
loc_53fea3:
mov al, 1
loc_53fea5:
test dl, dl
je short loc_53feb3
test al, al
je short loc_53feb3
mov eax, 1
ret
loc_53feb3:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
