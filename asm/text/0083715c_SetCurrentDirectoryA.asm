.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetCurrentDirectoryA:byte
public SetCurrentDirectoryA
.text segment byte public use32 'CODE'
SetCurrentDirectoryA:
jmp dword ptr ds:[__imp_SetCurrentDirectoryA]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
