.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetForegroundWindow@4:byte
public SetForegroundWindow
.text segment byte public use32 'CODE'
SetForegroundWindow:
jmp dword ptr ds:[__imp__SetForegroundWindow@4]
.text ends
end
