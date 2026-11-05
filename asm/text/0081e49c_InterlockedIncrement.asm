.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_InterlockedIncrement:byte
public InterlockedIncrement
.text segment byte public use32 'CODE'
InterlockedIncrement:
jmp dword ptr ds:[__imp_InterlockedIncrement]
.text ends
end
