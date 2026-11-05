.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern __vt__CTaskSimpleTired:byte
public CTaskSimpleTired__dtor
.text segment byte public use32 'CODE'
CTaskSimpleTired__dtor:
mov dword ptr [ecx], offset __vt__CTaskSimpleTired
jmp near ptr _ZN11CTaskSimpleD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
