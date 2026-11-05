.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegOpenKeyExA@20:byte
public RegOpenKeyExA
.text segment byte public use32 'CODE'
RegOpenKeyExA:
jmp dword ptr ds:[__imp__RegOpenKeyExA@20]
.text ends
end
