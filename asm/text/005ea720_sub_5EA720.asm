.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EA720
.text segment byte public use32 'CODE'
_sub_5EA720:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
ret 4
db 090h,090h,090h
.text ends
end
