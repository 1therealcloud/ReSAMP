.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_536F00
.text segment byte public use32 'CODE'
_sub_536F00:
xor eax, eax
cmp word ptr [ecx + 010h], -1
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
