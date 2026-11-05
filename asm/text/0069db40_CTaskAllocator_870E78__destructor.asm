.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870E60__destructor:near
extern _vmt_CTaskAllocator_870E78:byte
public _CTaskAllocator_870E78__destructor
.text segment byte public use32 'CODE'
_CTaskAllocator_870E78__destructor:
mov dword ptr [ecx], offset _vmt_CTaskAllocator_870E78
jmp near ptr _CTaskAllocator_870E60__destructor
db 090h,090h,090h,090h,090h
.text ends
end
