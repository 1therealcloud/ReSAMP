.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LoadCursorA@8:byte
public LoadCursorA
.text segment byte public use32 'CODE'
LoadCursorA:
jmp dword ptr ds:[__imp__LoadCursorA@8]
.text ends
end
