.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern __vt__CTask_8701E8:byte
public CTask_8701E8__destructor
.text segment byte public use32 'CODE'
CTask_8701E8__destructor:
mov dword ptr [ecx], offset __vt__CTask_8701E8
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
