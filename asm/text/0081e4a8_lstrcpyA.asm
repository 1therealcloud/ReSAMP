.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__lstrcpyA@8:byte
public lstrcpyA
.text segment byte public use32 'CODE'
lstrcpyA:
jmp dword ptr ds:[__imp__lstrcpyA@8]
.text ends
end
