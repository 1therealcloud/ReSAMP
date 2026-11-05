.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZTV23CTaskSimplePlayerOnFoot:byte
public _ZN23CTaskSimplePlayerOnFootD2Ev
.text segment byte public use32 'CODE'
_ZN23CTaskSimplePlayerOnFootD2Ev:
mov dword ptr [ecx], offset _ZTV23CTaskSimplePlayerOnFoot
jmp near ptr _ZN11CTaskSimpleD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
