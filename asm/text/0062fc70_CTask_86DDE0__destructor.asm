.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleDie__dtor:near
extern __vt__CTask_86DDE0:byte
public CTask_86DDE0__destructor
.text segment byte public use32 'CODE'
CTask_86DDE0__destructor:
mov dword ptr [ecx], offset __vt__CTask_86DDE0
jmp near ptr CTaskSimpleDie__dtor
db 090h,090h,090h,090h,090h
.text ends
end
