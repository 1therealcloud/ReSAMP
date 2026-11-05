.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ResumeThread@4:byte
public ResumeThread
.text segment byte public use32 'CODE'
ResumeThread:
jmp dword ptr ds:[__imp__ResumeThread@4]
.text ends
end
