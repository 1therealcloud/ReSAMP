.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__PeekMessageA@20:byte
public PeekMessageA
.text segment byte public use32 'CODE'
PeekMessageA:
jmp dword ptr ds:[__imp__PeekMessageA@20]
.text ends
end
