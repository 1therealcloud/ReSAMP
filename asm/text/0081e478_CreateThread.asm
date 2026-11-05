.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateThread@24:byte
public CreateThread
.text segment byte public use32 'CODE'
CreateThread:
jmp dword ptr ds:[__imp__CreateThread@24]
.text ends
end
