.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__LeftShockJustDown
public loc_509854
.text segment byte public use32 'CODE'
CPad__LeftShockJustDown:
cmp word ptr [ecx + 024h], 0
je short loc_509854
cmp word ptr [ecx + 054h], 0
jne short loc_509854
mov eax, 1
ret
loc_509854:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
