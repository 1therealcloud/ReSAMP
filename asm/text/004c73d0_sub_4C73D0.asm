.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C73D0
.text segment byte public use32 'CODE'
_sub_4C73D0:
mov eax, dword ptr [ecx + 05Ch]
add eax, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
