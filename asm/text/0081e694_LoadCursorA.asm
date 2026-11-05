.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_LoadCursorA:byte
public LoadCursorA
.text segment byte public use32 'CODE'
LoadCursorA:
jmp dword ptr ds:[__imp_LoadCursorA]
.text ends
end
