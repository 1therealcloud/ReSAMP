.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetWindowPos@28:byte
public SetWindowPos
.text segment byte public use32 'CODE'
SetWindowPos:
jmp dword ptr ds:[__imp__SetWindowPos@28]
.text ends
end
