.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_EnterCriticalSection:byte
public EnterCriticalSection
.text segment byte public use32 'CODE'
EnterCriticalSection:
jmp dword ptr ds:[__imp_EnterCriticalSection]
.text ends
end
