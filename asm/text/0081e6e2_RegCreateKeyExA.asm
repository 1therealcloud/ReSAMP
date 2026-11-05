.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegCreateKeyExA@36:byte
public RegCreateKeyExA
.text segment byte public use32 'CODE'
RegCreateKeyExA:
jmp dword ptr ds:[__imp__RegCreateKeyExA@36]
.text ends
end
