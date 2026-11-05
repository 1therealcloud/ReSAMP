.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_747130
.text segment byte public use32 'CODE'
_sub_747130:
mov eax, dword ptr [esp + 4]
shr eax, 018h
and al, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
