.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ccc50
.text segment byte public use32 'CODE'
sub_7ccc50:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 014h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [ecx + 030h]
mov dword ptr [eax + 010h], edx
mov ecx, dword ptr [ecx + 034h]
mov dword ptr [eax + 014h], ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
