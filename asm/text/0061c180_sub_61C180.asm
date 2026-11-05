.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_61C180
.text segment byte public use32 'CODE'
_sub_61C180:
mov eax, dword ptr [ecx + 018h]
shr eax, 0Ch
and al, 1
neg al
sbb eax, eax
and eax, 0E2h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
