.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f7350:near
public _sub_5F8500
.text segment byte public use32 'CODE'
_sub_5F8500:
jmp near ptr sub_5f7350
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
