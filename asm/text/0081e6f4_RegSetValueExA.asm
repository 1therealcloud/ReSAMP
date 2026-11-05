.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegSetValueExA@24:byte
public RegSetValueExA
.text segment byte public use32 'CODE'
RegSetValueExA:
jmp dword ptr ds:[__imp__RegSetValueExA@24]
.text ends
end
