.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CreateThread:byte
public CreateThread
.text segment byte public use32 'CODE'
CreateThread:
jmp dword ptr ds:[__imp_CreateThread]
.text ends
end
