.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetCursor@4:byte
public SetCursor
.text segment byte public use32 'CODE'
SetCursor:
jmp dword ptr ds:[__imp__SetCursor@4]
.text ends
end
