.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CloseHandle:byte
public CloseHandle
.text segment byte public use32 'CODE'
CloseHandle:
jmp dword ptr ds:[__imp_CloseHandle]
.text ends
end
