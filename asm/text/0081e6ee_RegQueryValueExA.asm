.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegQueryValueExA@24:byte
public RegQueryValueExA
.text segment byte public use32 'CODE'
RegQueryValueExA:
jmp dword ptr ds:[__imp__RegQueryValueExA@24]
.text ends
end
