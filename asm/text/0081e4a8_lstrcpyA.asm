.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_lstrcpyA:byte
public lstrcpyA
.text segment byte public use32 'CODE'
lstrcpyA:
jmp dword ptr ds:[__imp_lstrcpyA]
.text ends
end
