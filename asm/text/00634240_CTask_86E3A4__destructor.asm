.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86DB48__destructor:near
extern __vt__CTask_86E3A4:byte
public CTask_86E3A4__destructor
.text segment byte public use32 'CODE'
CTask_86E3A4__destructor:
mov dword ptr [ecx], offset __vt__CTask_86E3A4
jmp near ptr CTask_86DB48__destructor
db 090h,090h,090h,090h,090h
.text ends
end
