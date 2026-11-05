.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV43CPedGroupDefaultTaskAllocatorSitInLeaderCar:byte
public _ZN43CPedGroupDefaultTaskAllocatorSitInLeaderCarC2Ev
.text segment byte public use32 'CODE'
_ZN43CPedGroupDefaultTaskAllocatorSitInLeaderCarC2Ev:
mov eax, ecx
mov dword ptr [eax], offset _ZTV43CPedGroupDefaultTaskAllocatorSitInLeaderCar
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
