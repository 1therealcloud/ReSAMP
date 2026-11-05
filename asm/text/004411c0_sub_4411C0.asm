.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4411C0
.text segment byte public use32 'CODE'
_sub_4411C0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [ecx + eax*4]
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
