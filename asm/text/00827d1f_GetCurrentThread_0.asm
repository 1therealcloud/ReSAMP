.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetCurrentThread@0:byte
public GetCurrentThread_0
.text segment byte public use32 'CODE'
GetCurrentThread_0:
jmp dword ptr ds:[__imp__GetCurrentThread@0]
.text ends
end
