.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_57C3A0
public loc_57c3b4
.text segment byte public use32 'CODE'
_sub_57C3A0:
cmp word ptr [ecx + 020h], 0
jne short loc_57c3b4
cmp word ptr [ecx + 050h], 0
je short loc_57c3b4
mov eax, 1
ret
loc_57c3b4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
