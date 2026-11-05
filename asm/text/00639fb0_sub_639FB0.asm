.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_639FB0
.text segment byte public use32 'CODE'
_sub_639FB0:
mov eax, dword ptr [ecx + 8]
shr eax, 3
and al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
