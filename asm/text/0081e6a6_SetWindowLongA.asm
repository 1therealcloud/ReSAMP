.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetWindowLongA:byte
public SetWindowLongA
.text segment byte public use32 'CODE'
SetWindowLongA:
jmp dword ptr ds:[__imp_SetWindowLongA]
.text ends
end
