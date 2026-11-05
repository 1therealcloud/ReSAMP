.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FD1C__destructor:near
extern __vt__CTask_86F964:byte
public CTask_86F964__destructor
.text segment byte public use32 'CODE'
CTask_86F964__destructor:
mov dword ptr [ecx], offset __vt__CTask_86F964
jmp near ptr CTask_86FD1C__destructor
db 090h,090h,090h,090h,090h
.text ends
end
