.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dec70:near
public sub_7d2e00
.text segment byte public use32 'CODE'
sub_7d2e00:
jmp near ptr sub_7dec70
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
