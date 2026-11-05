.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_474850
.text segment byte public use32 'CODE'
_sub_474850:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
fld dword ptr [eax]
mov dword ptr [eax], edx
fstp dword ptr [ecx]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
