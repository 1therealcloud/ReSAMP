.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexUseEffect__dtor:near
extern __vt__CTaskComplexUseEffectRunning:byte
public CTask_86E594__destructor
.text segment byte public use32 'CODE'
CTask_86E594__destructor:
mov dword ptr [ecx], offset __vt__CTaskComplexUseEffectRunning
jmp near ptr CTaskComplexUseEffect__dtor
db 090h,090h,090h,090h,090h
.text ends
end
