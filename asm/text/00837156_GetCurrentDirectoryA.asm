.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetCurrentDirectoryA@8:byte
public GetCurrentDirectoryA
.text segment byte public use32 'CODE'
GetCurrentDirectoryA:
jmp dword ptr ds:[__imp__GetCurrentDirectoryA@8]
.text ends
end
