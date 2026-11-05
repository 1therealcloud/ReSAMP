.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ShowCursor@4:byte
public ShowCursor
.text segment byte public use32 'CODE'
ShowCursor:
jmp dword ptr ds:[__imp__ShowCursor@4]
.text ends
end
