.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__CrossJustDown
public loc_4d59f4
.text segment byte public use32 'CODE'
CPad__CrossJustDown:
cmp word ptr [ecx + 020h], 0
je short loc_4d59f4
cmp word ptr [ecx + 050h], 0
jne short loc_4d59f4
mov eax, 1
ret
loc_4d59f4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
