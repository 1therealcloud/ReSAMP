.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DeleteObject@4:byte
public DeleteObject
.text segment byte public use32 'CODE'
DeleteObject:
jmp dword ptr ds:[__imp__DeleteObject@4]
.text ends
end
