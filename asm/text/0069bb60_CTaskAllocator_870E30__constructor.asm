.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _vmt_CTaskAllocator_870E30:byte
public _CTaskAllocator_870E30__constructor
.text segment byte public use32 'CODE'
_CTaskAllocator_870E30__constructor:
mov eax, ecx
mov dword ptr [eax], offset _vmt_CTaskAllocator_870E30
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
