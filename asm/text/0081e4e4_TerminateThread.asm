.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_TerminateThread:byte
public TerminateThread
.text segment byte public use32 'CODE'
TerminateThread:
jmp dword ptr ds:[__imp_TerminateThread]
.text ends
end
