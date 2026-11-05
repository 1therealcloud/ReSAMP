.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_LoadLibraryA:byte
public LoadLibraryA
.text segment byte public use32 'CODE'
LoadLibraryA:
jmp dword ptr ds:[__imp_LoadLibraryA]
.text ends
end
