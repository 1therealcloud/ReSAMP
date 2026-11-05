.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_LeaveCriticalSection:byte
public LeaveCriticalSection
.text segment byte public use32 'CODE'
LeaveCriticalSection:
jmp dword ptr ds:[__imp_LeaveCriticalSection]
.text ends
end
