.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators26ms_followAnyMeansAllocatorE:byte
extern _ZN43CPedGroupDefaultTaskAllocatorFollowAnyMeansD2Ev:near
public unknown_libname_187
.text segment byte public use32 'CODE'
unknown_libname_187:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators26ms_followAnyMeansAllocatorE
jmp near ptr _ZN43CPedGroupDefaultTaskAllocatorFollowAnyMeansD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
