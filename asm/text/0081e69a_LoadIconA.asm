.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LoadIconA@8:byte
public LoadIconA
.text segment byte public use32 'CODE'
LoadIconA:
jmp dword ptr ds:[__imp__LoadIconA@8]
.text ends
end
