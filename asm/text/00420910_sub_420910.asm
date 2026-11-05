.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_420910
.text segment byte public use32 'CODE'
_sub_420910:
xor eax, eax
db 066h,081h,039h,0FFh,0FFh ; cmp word ptr [ecx], 0xffff
sete al
ret
db 090h,090h,090h,090h,090h
.text ends
end
