.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetCurrentThread:byte
public GetCurrentThread_0
.text segment byte public use32 'CODE'
GetCurrentThread_0:
jmp dword ptr ds:[__imp_GetCurrentThread]
.text ends
end
