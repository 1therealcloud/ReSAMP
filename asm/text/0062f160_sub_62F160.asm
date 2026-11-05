.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public _sub_62F160
.text segment byte public use32 'CODE'
_sub_62F160:
add ecx, 4
jmp near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
