.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CreateSemaphoreA:byte
public CreateSemaphoreA
.text segment byte public use32 'CODE'
CreateSemaphoreA:
jmp dword ptr ds:[__imp_CreateSemaphoreA]
.text ends
end
