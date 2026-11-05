.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_43F130
.text segment byte public use32 'CODE'
_sub_43F130:
mov eax, ecx
mov ecx, 049742400h
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 014h], ecx
mov ecx, 0C9742400h
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 0Ch], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
