.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern __vt__CTask_86DE04:byte
public CTask_86DE04__destructor
.text segment byte public use32 'CODE'
CTask_86DE04__destructor:
mov dword ptr [ecx], offset __vt__CTask_86DE04
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
