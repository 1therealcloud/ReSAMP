.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetCurrentProcessId@0:byte
public GetCurrentProcessId
.text segment byte public use32 'CODE'
GetCurrentProcessId:
jmp dword ptr ds:[__imp__GetCurrentProcessId@0]
.text ends
end
