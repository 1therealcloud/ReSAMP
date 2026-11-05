.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4209D0
.text segment byte public use32 'CODE'
_sub_4209D0:
mov ax, word ptr [ecx]
mov ecx, dword ptr [esp + 4]
sub ax, word ptr [ecx]
neg ax
sbb eax, eax
inc eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
