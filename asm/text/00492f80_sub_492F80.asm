.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_492F80
.text segment byte public use32 'CODE'
_sub_492F80:
xor eax, eax
mov ax, word ptr [ecx + 012h]
shr eax, 0Ah
and eax, 01Fh
ret
db 090h,090h,090h
.text ends
end
