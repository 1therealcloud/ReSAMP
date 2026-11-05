.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6C8E00
public loc_6c8e14
.text segment byte public use32 'CODE'
_sub_6C8E00:
cmp word ptr [ecx + 026h], 0
je short loc_6c8e14
cmp word ptr [ecx + 056h], 0
jne short loc_6c8e14
mov eax, 1
ret
loc_6c8e14:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
