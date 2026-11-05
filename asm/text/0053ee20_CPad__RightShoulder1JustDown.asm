.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__RightShoulder1JustDown
public loc_53ee34
.text segment byte public use32 'CODE'
CPad__RightShoulder1JustDown:
cmp word ptr [ecx + 0Ch], 0
je short loc_53ee34
cmp word ptr [ecx + 03Ch], 0
jne short loc_53ee34
mov eax, 1
ret
loc_53ee34:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
