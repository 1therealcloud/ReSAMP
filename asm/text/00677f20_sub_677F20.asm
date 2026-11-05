.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_677F20
.text segment byte public use32 'CODE'
_sub_677F20:
xor eax, eax
mov word ptr [ecx + 0270h], ax
mov word ptr [ecx + 0272h], ax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
