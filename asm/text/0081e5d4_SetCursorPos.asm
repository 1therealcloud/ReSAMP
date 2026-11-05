.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetCursorPos@8:byte
public SetCursorPos
.text segment byte public use32 'CODE'
SetCursorPos:
jmp dword ptr ds:[__imp__SetCursorPos@8]
.text ends
end
