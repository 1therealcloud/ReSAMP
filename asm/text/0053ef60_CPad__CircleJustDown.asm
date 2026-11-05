.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__CircleJustDown
public loc_53ef74
.text segment byte public use32 'CODE'
CPad__CircleJustDown:
cmp word ptr [ecx + 022h], 0
je short loc_53ef74
cmp word ptr [ecx + 052h], 0
jne short loc_53ef74
mov eax, 1
ret
loc_53ef74:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
