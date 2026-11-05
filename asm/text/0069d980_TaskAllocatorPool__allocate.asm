.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CTaskAllocator__allocate:near
extern _TaskAllocatorPool:byte
public _TaskAllocatorPool__allocate
.text segment byte public use32 'CODE'
_TaskAllocatorPool__allocate:
mov ecx, dword ptr ds:[_TaskAllocatorPool]
jmp near ptr _CPool_CTaskAllocator__allocate
db 090h,090h,090h,090h,090h
.text ends
end
