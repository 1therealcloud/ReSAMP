.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_FindWindowA:byte
public FindWindowA
.text segment byte public use32 'CODE'
FindWindowA:
jmp dword ptr ds:[__imp_FindWindowA]
.text ends
end
