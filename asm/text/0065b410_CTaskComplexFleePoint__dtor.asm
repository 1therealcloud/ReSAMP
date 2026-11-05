.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern __vt__CTaskComplexFleePoint:byte
public CTaskComplexFleePoint__dtor
.text segment byte public use32 'CODE'
CTaskComplexFleePoint__dtor:
mov dword ptr [ecx], offset __vt__CTaskComplexFleePoint
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
