.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4081F0
.text segment byte public use32 'CODE'
_sub_4081F0:
mov edx, dword ptr [ecx + 8]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [eax + 4], ecx
mov dword ptr [ecx + 8], eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
