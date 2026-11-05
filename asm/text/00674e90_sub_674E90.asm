.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_674E90
.text segment byte public use32 'CODE'
_sub_674E90:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
mov dword ptr [ecx + 028h], edx
ret 4
db 090h,090h,090h,090h
.text ends
end
