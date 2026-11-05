.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _memmove:near
public _sub_4F2F40
.text segment byte public use32 'CODE'
_sub_4F2F40:
jmp near ptr _memmove
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
