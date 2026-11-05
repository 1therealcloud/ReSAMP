.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_492C80
.text segment byte public use32 'CODE'
_sub_492C80:
mov eax, dword ptr [ecx + 018h]
shr eax, 8
and al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
