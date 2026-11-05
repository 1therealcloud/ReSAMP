.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE:byte
extern _ZN39CPedGroupDefaultTaskAllocatorStandStillC2Ev:near
extern _atexit:near
extern unknown_libname_189:near
public sub_8512b0
.text segment byte public use32 'CODE'
sub_8512b0:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE
call near ptr _ZN39CPedGroupDefaultTaskAllocatorStandStillC2Ev
push offset unknown_libname_189
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
