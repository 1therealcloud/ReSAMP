.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C4DF0
.text segment byte public use32 'CODE'
_sub_4C4DF0:
xor eax, eax
mov ax, word ptr [ecx + 012h]
and eax, 0100h
ret
db 090h,090h,090h,090h
.text ends
end
