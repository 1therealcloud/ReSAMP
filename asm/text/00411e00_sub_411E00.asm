.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public _sub_411E00
.text segment byte public use32 'CODE'
_sub_411E00:
add ecx, 4
jmp near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
