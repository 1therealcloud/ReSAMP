.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E9F50
.text segment byte public use32 'CODE'
_sub_5E9F50:
mov eax, ecx
add dword ptr [eax], -014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
