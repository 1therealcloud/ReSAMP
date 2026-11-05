.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWanderD2Ev:near
extern __vt__CTask_86F48C:byte
public _CTask_86F48C__destructor
.text segment byte public use32 'CODE'
_CTask_86F48C__destructor:
mov dword ptr [ecx], offset __vt__CTask_86F48C
jmp near ptr _ZN18CTaskComplexWanderD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
