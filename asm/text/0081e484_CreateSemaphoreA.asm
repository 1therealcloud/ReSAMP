.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateSemaphoreA@16:byte
public CreateSemaphoreA
.text segment byte public use32 'CODE'
CreateSemaphoreA:
jmp dword ptr ds:[__imp__CreateSemaphoreA@16]
.text ends
end
