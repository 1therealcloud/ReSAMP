.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_553190
.text segment byte public use32 'CODE'
_sub_553190:
xor eax, eax
mov ax, word ptr [ecx + 012h]
and eax, 0100h
ret
db 090h,090h,090h,090h
.text ends
end
