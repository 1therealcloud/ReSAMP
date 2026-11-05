.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5328F0
.text segment byte public use32 'CODE'
_sub_5328F0:
xor eax, eax
mov al, byte ptr [ecx + 012h]
and eax, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
