.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_7457A0
.text segment byte public use32 'CODE'
_sub_7457A0:
push ecx
push ebx
mov eax, 1
cpuid
mov dword ptr [esp + 4], edx
mov eax, dword ptr [esp + 4]
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
