.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6F4910
.text segment byte public use32 'CODE'
_sub_6F4910:
mov word ptr [ecx], 0FFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
