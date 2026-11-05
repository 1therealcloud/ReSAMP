.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetCommandLineA:byte
public GetCommandLineA
.text segment byte public use32 'CODE'
GetCommandLineA:
jmp dword ptr ds:[__imp_GetCommandLineA]
.text ends
end
