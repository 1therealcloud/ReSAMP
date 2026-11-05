.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__SelectJustDown
public loc_53ef14
.text segment byte public use32 'CODE'
CPad__SelectJustDown:
cmp word ptr [ecx + 01Ah], 0
je short loc_53ef14
cmp word ptr [ecx + 04Ah], 0
jne short loc_53ef14
mov eax, 1
ret
loc_53ef14:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
