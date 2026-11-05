.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4706F0:near
public _sub_470740
.text segment byte public use32 'CODE'
_sub_470740:
jmp near ptr _sub_4706F0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
