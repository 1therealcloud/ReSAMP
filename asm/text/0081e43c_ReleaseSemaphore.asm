.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_ReleaseSemaphore:byte
public ReleaseSemaphore
.text segment byte public use32 'CODE'
ReleaseSemaphore:
jmp dword ptr ds:[__imp_ReleaseSemaphore]
.text ends
end
