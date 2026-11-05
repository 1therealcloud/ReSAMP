.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetSystemDirectoryA@8:byte
public GetSystemDirectoryA
.text segment byte public use32 'CODE'
GetSystemDirectoryA:
jmp dword ptr ds:[__imp__GetSystemDirectoryA@8]
.text ends
end
