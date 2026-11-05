.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators26ms_followAnyMeansAllocatorE:byte
extern _ZN43CPedGroupDefaultTaskAllocatorFollowAnyMeansC2Ev:near
extern _atexit:near
extern unknown_libname_187:near
public sub_851270
.text segment byte public use32 'CODE'
sub_851270:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators26ms_followAnyMeansAllocatorE
call near ptr _ZN43CPedGroupDefaultTaskAllocatorFollowAnyMeansC2Ev
push offset unknown_libname_187
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
