.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f1fa0:near
public dummy_5F3650
.text segment byte public use32 'CODE'
dummy_5F3650:
jmp near ptr sub_5f1fa0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
