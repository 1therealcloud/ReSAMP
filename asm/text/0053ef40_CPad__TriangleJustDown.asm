.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__TriangleJustDown
public loc_53ef54
.text segment byte public use32 'CODE'
CPad__TriangleJustDown:
cmp word ptr [ecx + 01Eh], 0
je short loc_53ef54
cmp word ptr [ecx + 04Eh], 0
jne short loc_53ef54
mov eax, 1
ret
loc_53ef54:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
