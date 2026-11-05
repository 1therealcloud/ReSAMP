.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetWindowRect:byte
public GetWindowRect
.text segment byte public use32 'CODE'
GetWindowRect:
jmp dword ptr ds:[__imp_GetWindowRect]
.text ends
end
