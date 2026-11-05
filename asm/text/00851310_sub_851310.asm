.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators26ms_sitInLeaderCarAllocatorE:byte
extern _ZN43CPedGroupDefaultTaskAllocatorSitInLeaderCarC2Ev:near
extern _atexit:near
extern unknown_libname_192:near
public sub_851310
.text segment byte public use32 'CODE'
sub_851310:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators26ms_sitInLeaderCarAllocatorE
call near ptr _ZN43CPedGroupDefaultTaskAllocatorSitInLeaderCarC2Ev
push offset unknown_libname_192
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
