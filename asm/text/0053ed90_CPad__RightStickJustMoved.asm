.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__RightStickJustMoved
public loc_53eda4
.text segment byte public use32 'CODE'
CPad__RightStickJustMoved:
cmp word ptr [ecx + 6], 0
je short loc_53eda4
cmp word ptr [ecx + 036h], 0
jne short loc_53eda4
mov eax, 1
ret
loc_53eda4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
