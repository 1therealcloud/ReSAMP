.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetCurrentDirectoryA@4:byte
public SetCurrentDirectoryA
.text segment byte public use32 'CODE'
SetCurrentDirectoryA:
jmp dword ptr ds:[__imp__SetCurrentDirectoryA@4]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
