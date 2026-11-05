.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV42CPedGroupDefaultTaskAllocatorFollowLimited:byte
public _ZN42CPedGroupDefaultTaskAllocatorFollowLimitedC2Ev
.text segment byte public use32 'CODE'
_ZN42CPedGroupDefaultTaskAllocatorFollowLimitedC2Ev:
mov eax, ecx
mov dword ptr [eax], offset _ZTV42CPedGroupDefaultTaskAllocatorFollowLimited
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
