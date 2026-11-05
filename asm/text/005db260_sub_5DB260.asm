.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DB260
.text segment byte public use32 'CODE'
_sub_5DB260:
xor eax, eax
mov ax, word ptr [ecx + 012h]
and eax, 0200h
ret
db 090h,090h,090h,090h
.text ends
end
