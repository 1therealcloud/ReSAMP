.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_lstrcatA:byte
public lstrcatA
.text segment byte public use32 'CODE'
lstrcatA:
jmp dword ptr ds:[__imp_lstrcatA]
.text ends
end
