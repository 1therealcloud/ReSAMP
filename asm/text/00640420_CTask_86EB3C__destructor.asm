.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexEnterCarD2Ev:near
extern __vt__CTask_86EB3C:byte
public CTask_86EB3C__destructor
.text segment byte public use32 'CODE'
CTask_86EB3C__destructor:
mov dword ptr [ecx], offset __vt__CTask_86EB3C
jmp near ptr _ZN20CTaskComplexEnterCarD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
