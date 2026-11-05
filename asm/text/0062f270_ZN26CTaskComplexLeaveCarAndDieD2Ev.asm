.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexLeaveCarD2Ev:near
extern _ZTV26CTaskComplexLeaveCarAndDie:byte
public _ZN26CTaskComplexLeaveCarAndDieD2Ev
.text segment byte public use32 'CODE'
_ZN26CTaskComplexLeaveCarAndDieD2Ev:
mov dword ptr [ecx], offset _ZTV26CTaskComplexLeaveCarAndDie
jmp near ptr _ZN20CTaskComplexLeaveCarD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
