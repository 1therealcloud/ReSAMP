.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_htons:byte
public htons
.text segment byte public use32 'CODE'
htons:
jmp dword ptr ds:[__imp_htons]
.text ends
end
