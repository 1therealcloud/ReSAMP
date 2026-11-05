.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_5E4000:near
public _sub_5E7B20
.text segment byte public use32 'CODE'
_sub_5E7B20:
jmp near ptr _sub_5E4000
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
