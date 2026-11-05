.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__InterlockedIncrement@4:byte
public InterlockedIncrement
.text segment byte public use32 'CODE'
InterlockedIncrement:
jmp dword ptr ds:[__imp__InterlockedIncrement@4]
.text ends
end
