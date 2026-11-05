.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411B80
.text segment byte public use32 'CODE'
_sub_411B80:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
add ecx, 010h
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
