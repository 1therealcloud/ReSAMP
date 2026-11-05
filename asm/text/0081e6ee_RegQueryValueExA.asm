.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_RegQueryValueExA:byte
public RegQueryValueExA
.text segment byte public use32 'CODE'
RegQueryValueExA:
jmp dword ptr ds:[__imp_RegQueryValueExA]
.text ends
end
