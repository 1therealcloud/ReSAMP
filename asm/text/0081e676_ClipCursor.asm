.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ClipCursor@4:byte
public ClipCursor
.text segment byte public use32 'CODE'
ClipCursor:
jmp dword ptr ds:[__imp__ClipCursor@4]
.text ends
end
