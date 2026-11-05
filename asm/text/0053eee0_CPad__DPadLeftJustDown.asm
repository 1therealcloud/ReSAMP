.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__DPadLeftJustDown
public loc_53eef4
.text segment byte public use32 'CODE'
CPad__DPadLeftJustDown:
cmp word ptr [ecx + 014h], 0
je short loc_53eef4
cmp word ptr [ecx + 044h], 0
jne short loc_53eef4
mov eax, 1
ret
loc_53eef4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
