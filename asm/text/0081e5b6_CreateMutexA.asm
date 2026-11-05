.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CreateMutexA:byte
public CreateMutexA
.text segment byte public use32 'CODE'
CreateMutexA:
jmp dword ptr ds:[__imp_CreateMutexA]
.text ends
end
