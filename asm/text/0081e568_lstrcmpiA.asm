.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__lstrcmpiA@8:byte
public lstrcmpiA
.text segment byte public use32 'CODE'
lstrcmpiA:
jmp dword ptr ds:[__imp__lstrcmpiA@8]
.text ends
end
