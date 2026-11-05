.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__m20:near
public CTaskComplexFleeShooting__m20
.text segment byte public use32 'CODE'
CTaskComplexFleeShooting__m20:
jmp near ptr CTaskComplexSmartFleeEntity__m20
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
