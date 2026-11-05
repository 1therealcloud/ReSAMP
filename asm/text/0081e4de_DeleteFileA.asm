.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DeleteFileA@4:byte
public DeleteFileA
.text segment byte public use32 'CODE'
DeleteFileA:
jmp dword ptr ds:[__imp__DeleteFileA@4]
.text ends
end
