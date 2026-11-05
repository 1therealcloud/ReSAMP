.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_DirectDrawCreateEx:byte
public DirectDrawCreateEx
.text segment byte public use32 'CODE'
DirectDrawCreateEx:
jmp dword ptr ds:[__imp_DirectDrawCreateEx]
.text ends
end
