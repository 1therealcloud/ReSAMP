.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_617e20
.text segment byte public use32 'CODE'
sub_617e20:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 034h], eax
mov eax, dword ptr [esp + 0Ch]
add ecx, 038h
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
