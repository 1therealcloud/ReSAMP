.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SuspendThread@4:byte
public SuspendThread
.text segment byte public use32 'CODE'
SuspendThread:
jmp dword ptr ds:[__imp__SuspendThread@4]
.text ends
end
