.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FindNextFileA@8:byte
public FindNextFileA
.text segment byte public use32 'CODE'
FindNextFileA:
jmp dword ptr ds:[__imp__FindNextFileA@8]
.text ends
end
