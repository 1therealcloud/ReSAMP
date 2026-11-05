.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators26ms_sitInLeaderCarAllocatorE:byte
extern _ZN43CPedGroupDefaultTaskAllocatorSitInLeaderCarD2Ev:near
public unknown_libname_192
.text segment byte public use32 'CODE'
unknown_libname_192:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators26ms_sitInLeaderCarAllocatorE
jmp near ptr _ZN43CPedGroupDefaultTaskAllocatorSitInLeaderCarD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
