.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FindResourceA@12:byte
public FindResourceA
.text segment byte public use32 'CODE'
FindResourceA:
jmp dword ptr ds:[__imp__FindResourceA@12]
.text ends
end
