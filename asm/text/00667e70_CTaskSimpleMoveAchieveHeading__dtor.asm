.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern __vt__CTaskSimpleMoveAchieveHeading:byte
public CTaskSimpleMoveAchieveHeading__dtor
.text segment byte public use32 'CODE'
CTaskSimpleMoveAchieveHeading__dtor:
mov dword ptr [ecx], offset __vt__CTaskSimpleMoveAchieveHeading
jmp near ptr _ZN11CTaskSimpleD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
