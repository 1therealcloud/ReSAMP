.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72E7A0
.text segment byte public use32 'CODE'
_sub_72E7A0:
mov edx, dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [edx + 014h], eax
mov dword ptr [eax + 014h], ecx
mov dword ptr [ecx + 010h], eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
