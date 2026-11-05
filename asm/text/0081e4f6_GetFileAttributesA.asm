.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetFileAttributesA:byte
public GetFileAttributesA
.text segment byte public use32 'CODE'
GetFileAttributesA:
jmp dword ptr ds:[__imp_GetFileAttributesA]
.text ends
end
