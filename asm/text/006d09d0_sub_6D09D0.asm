.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6D09D0
.text segment byte public use32 'CODE'
_sub_6D09D0:
mov eax, dword ptr [ecx + 8]
shr eax, 2
and al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
