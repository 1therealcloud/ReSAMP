.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetProcAddress@8:byte
public GetProcAddress
.text segment byte public use32 'CODE'
GetProcAddress:
jmp dword ptr ds:[__imp__GetProcAddress@8]
.text ends
end
