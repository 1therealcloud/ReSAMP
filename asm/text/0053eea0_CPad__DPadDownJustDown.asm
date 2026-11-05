.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__DPadDownJustDown
public loc_53eeb4
.text segment byte public use32 'CODE'
CPad__DPadDownJustDown:
cmp word ptr [ecx + 012h], 0
je short loc_53eeb4
cmp word ptr [ecx + 042h], 0
jne short loc_53eeb4
mov eax, 1
ret
loc_53eeb4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
