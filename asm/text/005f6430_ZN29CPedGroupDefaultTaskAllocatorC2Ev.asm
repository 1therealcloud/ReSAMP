.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV29CPedGroupDefaultTaskAllocator:byte
public _ZN29CPedGroupDefaultTaskAllocatorC2Ev
.text segment byte public use32 'CODE'
_ZN29CPedGroupDefaultTaskAllocatorC2Ev:
mov eax, ecx
mov dword ptr [eax], offset _ZTV29CPedGroupDefaultTaskAllocator
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
