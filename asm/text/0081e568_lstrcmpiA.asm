.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_lstrcmpiA:byte
public lstrcmpiA
.text segment byte public use32 'CODE'
lstrcmpiA:
jmp dword ptr ds:[__imp_lstrcmpiA]
.text ends
end
