.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_532960
.text segment byte public use32 'CODE'
_sub_532960:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
mov dword ptr [ecx + 4], edx
mov dword ptr [eax], ecx
ret 4
db 090h,090h
.text ends
end
