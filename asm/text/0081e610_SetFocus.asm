.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetFocus:byte
public SetFocus
.text segment byte public use32 'CODE'
SetFocus:
jmp dword ptr ds:[__imp_SetFocus]
.text ends
end
