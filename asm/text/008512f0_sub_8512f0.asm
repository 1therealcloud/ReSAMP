.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators18ms_randomAllocatorE:byte
extern _ZN35CPedGroupDefaultTaskAllocatorRandomC2Ev:near
extern _atexit:near
extern unknown_libname_191:near
public sub_8512f0
.text segment byte public use32 'CODE'
sub_8512f0:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators18ms_randomAllocatorE
call near ptr _ZN35CPedGroupDefaultTaskAllocatorRandomC2Ev
push offset unknown_libname_191
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
