.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_532930
.text segment byte public use32 'CODE'
_sub_532930:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
