.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ReleaseSemaphore@12:byte
public ReleaseSemaphore
.text segment byte public use32 'CODE'
ReleaseSemaphore:
jmp dword ptr ds:[__imp__ReleaseSemaphore@12]
.text ends
end
