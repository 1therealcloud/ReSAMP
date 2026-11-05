.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV35CPedGroupDefaultTaskAllocatorRandom:byte
public _ZN35CPedGroupDefaultTaskAllocatorRandomC2Ev
.text segment byte public use32 'CODE'
_ZN35CPedGroupDefaultTaskAllocatorRandomC2Ev:
mov eax, ecx
mov dword ptr [eax], offset _ZTV35CPedGroupDefaultTaskAllocatorRandom
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
