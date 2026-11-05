.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators25ms_followLimitedAllocatorE:byte
extern _ZN42CPedGroupDefaultTaskAllocatorFollowLimitedD2Ev:near
public unknown_libname_188
.text segment byte public use32 'CODE'
unknown_libname_188:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators25ms_followLimitedAllocatorE
jmp near ptr _ZN42CPedGroupDefaultTaskAllocatorFollowLimitedD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
