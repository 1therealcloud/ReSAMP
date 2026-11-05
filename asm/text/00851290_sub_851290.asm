.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators25ms_followLimitedAllocatorE:byte
extern _ZN42CPedGroupDefaultTaskAllocatorFollowLimitedC2Ev:near
extern _atexit:near
extern unknown_libname_188:near
public sub_851290
.text segment byte public use32 'CODE'
sub_851290:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators25ms_followLimitedAllocatorE
call near ptr _ZN42CPedGroupDefaultTaskAllocatorFollowLimitedC2Ev
push offset unknown_libname_188
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
