.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public _sub_43E1B0
.text segment byte public use32 'CODE'
_sub_43E1B0:
push 3
add ecx, 4
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
ret
db 090h,090h,090h,090h,090h
.text ends
end
