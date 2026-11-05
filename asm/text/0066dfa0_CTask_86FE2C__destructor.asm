.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGoToPointAiming__dtor:near
public _CTask_86FE2C__destructor
.text segment byte public use32 'CODE'
_CTask_86FE2C__destructor:
jmp near ptr CTaskComplexGoToPointAiming__dtor
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
