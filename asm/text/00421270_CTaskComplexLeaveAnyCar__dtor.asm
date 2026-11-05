.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexLeaveAnyCar@@6B@:byte
extern _ZN12CTaskComplexD2Ev:near
public CTaskComplexLeaveAnyCar__dtor
.text segment byte public use32 'CODE'
CTaskComplexLeaveAnyCar__dtor:
mov dword ptr [ecx], offset ??_7CTaskComplexLeaveAnyCar@@6B@
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
