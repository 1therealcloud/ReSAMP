.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FindFirstFileA@8:byte
public FindFirstFileA
.text segment byte public use32 'CODE'
FindFirstFileA:
jmp dword ptr ds:[__imp__FindFirstFileA@8]
.text ends
end
