.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateEventA@16:byte
public CreateEventA
.text segment byte public use32 'CODE'
CreateEventA:
jmp dword ptr ds:[__imp__CreateEventA@16]
.text ends
end
