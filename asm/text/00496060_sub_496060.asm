.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_496060
.text segment byte public use32 'CODE'
_sub_496060:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 044h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 048h], eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
