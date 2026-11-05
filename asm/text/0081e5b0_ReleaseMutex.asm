.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_ReleaseMutex:byte
public ReleaseMutex
.text segment byte public use32 'CODE'
ReleaseMutex:
jmp dword ptr ds:[__imp_ReleaseMutex]
.text ends
end
