.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41B8C0
.text segment byte public use32 'CODE'
_sub_41B8C0:
xor eax, eax
mov ax, word ptr [ecx]
and eax, 03FFh
ret
db 090h,090h,090h,090h,090h
.text ends
end
