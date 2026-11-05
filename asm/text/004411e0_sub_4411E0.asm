.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
public _sub_4411E0
.text segment byte public use32 'CODE'
_sub_4411E0:
add ecx, 4
jmp near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
