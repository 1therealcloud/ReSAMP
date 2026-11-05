.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_532A20
.text segment byte public use32 'CODE'
_sub_532A20:
xor eax, eax
mov ax, word ptr [ecx + 012h]
and eax, 07800h
sub eax, 04800h
neg eax
sbb eax, eax
inc eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
