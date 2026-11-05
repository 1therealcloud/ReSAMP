.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__EnterCriticalSection@4:byte
public EnterCriticalSection
.text segment byte public use32 'CODE'
EnterCriticalSection:
jmp dword ptr ds:[__imp__EnterCriticalSection@4]
.text ends
end
