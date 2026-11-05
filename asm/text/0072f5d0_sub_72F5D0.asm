.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72F5D0
.text segment byte public use32 'CODE'
_sub_72F5D0:
mov eax, ecx
mov dword ptr [eax + 040h], 0
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
