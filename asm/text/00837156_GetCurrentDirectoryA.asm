.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetCurrentDirectoryA:byte
public GetCurrentDirectoryA
.text segment byte public use32 'CODE'
GetCurrentDirectoryA:
jmp dword ptr ds:[__imp_GetCurrentDirectoryA]
.text ends
end
