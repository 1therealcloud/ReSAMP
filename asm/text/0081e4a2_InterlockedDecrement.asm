.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_InterlockedDecrement:byte
public InterlockedDecrement
.text segment byte public use32 'CODE'
InterlockedDecrement:
jmp dword ptr ds:[__imp_InterlockedDecrement]
.text ends
end
