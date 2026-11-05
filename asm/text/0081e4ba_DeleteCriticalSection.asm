.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_DeleteCriticalSection:byte
public DeleteCriticalSection
.text segment byte public use32 'CODE'
DeleteCriticalSection:
jmp dword ptr ds:[__imp_DeleteCriticalSection]
.text ends
end
