.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetForegroundWindow:byte
public SetForegroundWindow
.text segment byte public use32 'CODE'
SetForegroundWindow:
jmp dword ptr ds:[__imp_SetForegroundWindow]
.text ends
end
