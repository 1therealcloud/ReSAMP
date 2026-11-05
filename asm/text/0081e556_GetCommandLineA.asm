.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetCommandLineA@0:byte
public GetCommandLineA
.text segment byte public use32 'CODE'
GetCommandLineA:
jmp dword ptr ds:[__imp__GetCommandLineA@0]
.text ends
end
