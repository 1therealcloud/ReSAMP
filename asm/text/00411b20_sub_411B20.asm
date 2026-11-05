.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411B20
.text segment byte public use32 'CODE'
_sub_411B20:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 018h]
imul edx, edx, 01Ch
sub eax, edx
sub eax, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
