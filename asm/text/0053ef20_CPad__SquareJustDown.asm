.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__SquareJustDown
public loc_53ef34
.text segment byte public use32 'CODE'
CPad__SquareJustDown:
cmp word ptr [ecx + 01Ch], 0
je short loc_53ef34
cmp word ptr [ecx + 04Ch], 0
jne short loc_53ef34
mov eax, 1
ret
loc_53ef34:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
