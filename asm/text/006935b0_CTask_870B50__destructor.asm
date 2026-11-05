.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870B2C__destructor:near
public _CTask_870B50__destructor
.text segment byte public use32 'CODE'
_CTask_870B50__destructor:
jmp near ptr CTask_870B2C__destructor
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
