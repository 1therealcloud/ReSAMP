.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetModuleHandleA:byte
public GetModuleHandleA
.text segment byte public use32 'CODE'
GetModuleHandleA:
jmp dword ptr ds:[__imp_GetModuleHandleA]
.text ends
end
