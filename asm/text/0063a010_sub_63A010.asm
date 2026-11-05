.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_63A010
.text segment byte public use32 'CODE'
_sub_63A010:
mov eax, dword ptr [ecx + 0384h]
mov eax, dword ptr [eax + 0CCh]
shr eax, 9
and al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
