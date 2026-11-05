.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public sub_5e0460
.text segment byte public use32 'CODE'
sub_5e0460:
mov ecx, dword ptr [ecx + 047Ch]
push 01AAh
add ecx, 4
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
