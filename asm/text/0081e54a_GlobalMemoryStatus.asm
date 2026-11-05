.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GlobalMemoryStatus:byte
public GlobalMemoryStatus
.text segment byte public use32 'CODE'
GlobalMemoryStatus:
jmp dword ptr ds:[__imp_GlobalMemoryStatus]
.text ends
end
