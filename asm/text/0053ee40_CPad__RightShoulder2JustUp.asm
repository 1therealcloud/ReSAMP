.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__RightShoulder2JustUp
public loc_53ee54
.text segment byte public use32 'CODE'
CPad__RightShoulder2JustUp:
cmp word ptr [ecx + 0Eh], 0
jne short loc_53ee54
cmp word ptr [ecx + 03Eh], 0
je short loc_53ee54
mov eax, 1
ret
loc_53ee54:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
