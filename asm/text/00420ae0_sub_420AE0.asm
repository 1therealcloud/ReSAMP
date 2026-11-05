.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _srand:near
public _sub_420AE0
.text segment byte public use32 'CODE'
_sub_420AE0:
jmp near ptr _srand
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
