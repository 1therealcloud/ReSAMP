.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators16ms_chatAllocatorE:byte
extern _ZN33CPedGroupDefaultTaskAllocatorChatD2Ev:near
public unknown_libname_190
.text segment byte public use32 'CODE'
unknown_libname_190:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators16ms_chatAllocatorE
jmp near ptr _ZN33CPedGroupDefaultTaskAllocatorChatD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
