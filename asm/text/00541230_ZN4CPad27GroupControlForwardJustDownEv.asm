.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad27GroupControlForwardJustDownEv
public loc_54123d
public loc_541251
.text segment byte public use32 'CODE'
_ZN4CPad27GroupControlForwardJustDownEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_54123d
xor al, al
ret
loc_54123d:
cmp word ptr [ecx + 010h], 0
je short loc_541251
cmp word ptr [ecx + 040h], 0
jne short loc_541251
mov eax, 1
ret
loc_541251:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
