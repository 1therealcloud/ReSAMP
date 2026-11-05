.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LeaveCriticalSection@4:byte
public LeaveCriticalSection
.text segment byte public use32 'CODE'
LeaveCriticalSection:
jmp dword ptr ds:[__imp__LeaveCriticalSection@4]
.text ends
end
