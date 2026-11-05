.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_DeleteObject:byte
public DeleteObject
.text segment byte public use32 'CODE'
DeleteObject:
jmp dword ptr ds:[__imp_DeleteObject]
.text ends
end
