.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetModuleFileNameA:byte
public GetModuleFileNameA
.text segment byte public use32 'CODE'
GetModuleFileNameA:
jmp dword ptr ds:[__imp_GetModuleFileNameA]
.text ends
end
