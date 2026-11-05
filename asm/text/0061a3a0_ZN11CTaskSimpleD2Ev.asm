.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV5CTask:byte
public _ZN11CTaskSimpleD2Ev
.text segment byte public use32 'CODE'
_ZN11CTaskSimpleD2Ev:
mov dword ptr [ecx], offset _ZTV5CTask
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
