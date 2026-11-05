.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleDie__m1C:near
public CTask_86DDE0__m1C
.text segment byte public use32 'CODE'
CTask_86DDE0__m1C:
jmp near ptr CTaskSimpleDie__m1C
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
