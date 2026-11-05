.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__lstrcatA@8:byte
public lstrcatA
.text segment byte public use32 'CODE'
lstrcatA:
jmp dword ptr ds:[__imp__lstrcatA@8]
.text ends
end
