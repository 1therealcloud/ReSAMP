.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE:byte
extern _ZN39CPedGroupDefaultTaskAllocatorStandStillD2Ev:near
public unknown_libname_189
.text segment byte public use32 'CODE'
unknown_libname_189:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE
jmp near ptr _ZN39CPedGroupDefaultTaskAllocatorStandStillD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
