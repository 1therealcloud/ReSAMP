.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetVersionExA@4:byte
public GetVersionExA
.text segment byte public use32 'CODE'
GetVersionExA:
jmp dword ptr ds:[__imp__GetVersionExA@4]
.text ends
end
