.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_453E30
.text segment byte public use32 'CODE'
_sub_453E30:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 01Ch], eax
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
