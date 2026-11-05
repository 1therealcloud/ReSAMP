.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ab2d0
.text segment byte public use32 'CODE'
sub_4ab2d0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 010h], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 014h], edx
mov dword ptr [ecx + 018h], eax
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
