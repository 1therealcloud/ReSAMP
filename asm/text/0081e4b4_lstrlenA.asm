.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_lstrlenA:byte
public lstrlenA
.text segment byte public use32 'CODE'
lstrlenA:
jmp dword ptr ds:[__imp_lstrlenA]
.text ends
end
