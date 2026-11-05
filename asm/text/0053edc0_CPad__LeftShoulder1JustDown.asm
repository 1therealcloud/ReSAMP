.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__LeftShoulder1JustDown
public loc_53edd4
.text segment byte public use32 'CODE'
CPad__LeftShoulder1JustDown:
cmp word ptr [ecx + 8], 0
je short loc_53edd4
cmp word ptr [ecx + 038h], 0
jne short loc_53edd4
mov eax, 1
ret
loc_53edd4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
