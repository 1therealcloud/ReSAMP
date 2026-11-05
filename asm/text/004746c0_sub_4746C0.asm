.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public _sub_4746C0
.text segment byte public use32 'CODE'
_sub_4746C0:
push 0
add ecx, 4
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
ret
db 090h,090h,090h,090h,090h
.text ends
end
