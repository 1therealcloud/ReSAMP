.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZTV15CTaskSimpleGoTo:byte
public _CTask_86FD50__destructor
.text segment byte public use32 'CODE'
_CTask_86FD50__destructor:
mov dword ptr [ecx], offset _ZTV15CTaskSimpleGoTo
jmp near ptr _ZN11CTaskSimpleD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
