.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6672F0
.text segment byte public use32 'CODE'
_sub_6672F0:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov ecx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
