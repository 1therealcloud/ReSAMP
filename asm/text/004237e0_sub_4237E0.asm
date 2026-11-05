.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_423000:near
public _sub_4237E0
.text segment byte public use32 'CODE'
_sub_4237E0:
jmp near ptr sub_423000
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
