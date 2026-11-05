.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager14FindTaskByTypeEii:near
public _sub_463500
.text segment byte public use32 'CODE'
_sub_463500:
mov eax, dword ptr [esp + 4]
push eax
push 3
add ecx, 4
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
