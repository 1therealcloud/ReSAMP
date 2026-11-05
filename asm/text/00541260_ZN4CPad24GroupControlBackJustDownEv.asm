.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad24GroupControlBackJustDownEv
public loc_54126d
public loc_541281
.text segment byte public use32 'CODE'
_ZN4CPad24GroupControlBackJustDownEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_54126d
xor al, al
ret
loc_54126d:
cmp word ptr [ecx + 012h], 0
je short loc_541281
cmp word ptr [ecx + 042h], 0
jne short loc_541281
mov eax, 1
ret
loc_541281:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
