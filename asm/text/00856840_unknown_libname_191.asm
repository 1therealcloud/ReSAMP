.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators18ms_randomAllocatorE:byte
extern _ZN35CPedGroupDefaultTaskAllocatorRandomD2Ev:near
public unknown_libname_191
.text segment byte public use32 'CODE'
unknown_libname_191:
mov ecx, offset _ZN30CPedGroupDefaultTaskAllocators18ms_randomAllocatorE
jmp near ptr _ZN35CPedGroupDefaultTaskAllocatorRandomD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
