.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetTimer@16:byte
public SetTimer
.text segment byte public use32 'CODE'
SetTimer:
jmp dword ptr ds:[__imp__SetTimer@16]
.text ends
end
