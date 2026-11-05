.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DeleteCriticalSection@4:byte
public DeleteCriticalSection
.text segment byte public use32 'CODE'
DeleteCriticalSection:
jmp dword ptr ds:[__imp__DeleteCriticalSection@4]
.text ends
end
