.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV39CPedGroupDefaultTaskAllocatorStandStill:byte
public _ZN39CPedGroupDefaultTaskAllocatorStandStillC2Ev
.text segment byte public use32 'CODE'
_ZN39CPedGroupDefaultTaskAllocatorStandStillC2Ev:
mov eax, ecx
mov dword ptr [eax], offset _ZTV39CPedGroupDefaultTaskAllocatorStandStill
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
