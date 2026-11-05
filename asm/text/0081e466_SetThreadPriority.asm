.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetThreadPriority:byte
public SetThreadPriority
.text segment byte public use32 'CODE'
SetThreadPriority:
jmp dword ptr ds:[__imp_SetThreadPriority]
.text ends
end
