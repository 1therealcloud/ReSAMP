.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateDirectoryA@8:byte
public CreateDirectoryA
.text segment byte public use32 'CODE'
CreateDirectoryA:
jmp dword ptr ds:[__imp__CreateDirectoryA@8]
.text ends
end
