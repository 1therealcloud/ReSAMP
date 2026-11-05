.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E9B50
.text segment byte public use32 'CODE'
_sub_5E9B50:
mov eax, dword ptr [ecx]
mov ecx, dword ptr [esp + 4]
sub eax, dword ptr [ecx]
sar eax, 2
ret 4
db 090h,090h
.text ends
end
