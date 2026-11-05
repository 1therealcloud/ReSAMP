.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_57C380
.text segment byte public use32 'CODE'
_sub_57C380:
cmp word ptr [ecx + 014h], 0
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
