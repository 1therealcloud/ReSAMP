.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_541FC0
.text segment byte public use32 'CODE'
_sub_541FC0:
mov eax, dword ptr [ecx + 01Ch]
shr eax, 3
and eax, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
