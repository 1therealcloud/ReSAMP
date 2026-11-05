.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_PeekMessageA:byte
public PeekMessageA
.text segment byte public use32 'CODE'
PeekMessageA:
jmp dword ptr ds:[__imp_PeekMessageA]
.text ends
end
