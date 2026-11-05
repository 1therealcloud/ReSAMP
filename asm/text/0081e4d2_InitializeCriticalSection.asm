.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_InitializeCriticalSection:byte
public InitializeCriticalSection
.text segment byte public use32 'CODE'
InitializeCriticalSection:
jmp dword ptr ds:[__imp_InitializeCriticalSection]
.text ends
end
