.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LockResource@4:byte
public LockResource
.text segment byte public use32 'CODE'
LockResource:
jmp dword ptr ds:[__imp__LockResource@4]
.text ends
end
