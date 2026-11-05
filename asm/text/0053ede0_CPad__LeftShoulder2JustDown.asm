.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__LeftShoulder2JustDown
public loc_53edf4
.text segment byte public use32 'CODE'
CPad__LeftShoulder2JustDown:
cmp word ptr [ecx + 0Ah], 0
je short loc_53edf4
cmp word ptr [ecx + 03Ah], 0
jne short loc_53edf4
mov eax, 1
ret
loc_53edf4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
