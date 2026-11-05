.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators16ms_chatAllocatorE:byte
extern _ZN33CPedGroupDefaultTaskAllocatorChatC2Ev:near
extern _atexit:near
extern unknown_libname_190:near
public sub_8512d0
.text segment byte public use32 'CODE'
sub_8512d0:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators16ms_chatAllocatorE
call near ptr _ZN33CPedGroupDefaultTaskAllocatorChatC2Ev
push offset unknown_libname_190
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
