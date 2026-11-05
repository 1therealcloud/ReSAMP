.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern __vt__CTaskSimpleSitIdle:byte
public CTaskSimpleSitIdle__dtor
.text segment byte public use32 'CODE'
CTaskSimpleSitIdle__dtor:
mov dword ptr [ecx], offset __vt__CTaskSimpleSitIdle
jmp near ptr _ZN11CTaskSimpleD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
