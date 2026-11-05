.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GlobalMemoryStatus@4:byte
public GlobalMemoryStatus
.text segment byte public use32 'CODE'
GlobalMemoryStatus:
jmp dword ptr ds:[__imp__GlobalMemoryStatus@4]
.text ends
end
