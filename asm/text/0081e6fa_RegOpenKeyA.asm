.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegOpenKeyA@12:byte
public RegOpenKeyA
.text segment byte public use32 'CODE'
RegOpenKeyA:
jmp dword ptr ds:[__imp__RegOpenKeyA@12]
.text ends
end
