.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__DPadUpJustDown
public loc_53ee74
.text segment byte public use32 'CODE'
CPad__DPadUpJustDown:
cmp word ptr [ecx + 010h], 0
je short loc_53ee74
cmp word ptr [ecx + 040h], 0
jne short loc_53ee74
mov eax, 1
ret
loc_53ee74:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
