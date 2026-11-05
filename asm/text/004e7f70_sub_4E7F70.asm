.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4E7F70
.text segment byte public use32 'CODE'
_sub_4E7F70:
xor ax, ax
cmp ax, word ptr [ecx + 6]
sbb eax, eax
neg eax
ret
db 090h,090h,090h,090h
.text ends
end
