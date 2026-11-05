.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72E820
.text segment byte public use32 'CODE'
_sub_72E820:
mov eax, dword ptr [ecx + 010h]
mov edx, dword ptr [ecx + 014h]
mov dword ptr [eax + 014h], edx
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
