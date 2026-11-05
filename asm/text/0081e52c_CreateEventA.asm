.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CreateEventA:byte
public CreateEventA
.text segment byte public use32 'CODE'
CreateEventA:
jmp dword ptr ds:[__imp_CreateEventA]
.text ends
end
