.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_FindResourceA:byte
public FindResourceA
.text segment byte public use32 'CODE'
FindResourceA:
jmp dword ptr ds:[__imp_FindResourceA]
.text ends
end
