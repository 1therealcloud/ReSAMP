.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetWindowTextA:byte
public SetWindowTextA
.text segment byte public use32 'CODE'
SetWindowTextA:
jmp dword ptr ds:[__imp_SetWindowTextA]
.text ends
end
