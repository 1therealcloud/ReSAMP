.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_542140
.text segment byte public use32 'CODE'
_sub_542140:
mov edx, dword ptr [esp + 8]
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
