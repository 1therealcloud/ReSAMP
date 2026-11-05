.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern nvc:near
public _sub_5327C0
.text segment byte public use32 'CODE'
_sub_5327C0:
jmp near ptr nvc
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
