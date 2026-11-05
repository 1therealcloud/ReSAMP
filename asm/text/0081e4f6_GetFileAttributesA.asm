.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetFileAttributesA@4:byte
public GetFileAttributesA
.text segment byte public use32 'CODE'
GetFileAttributesA:
jmp dword ptr ds:[__imp__GetFileAttributesA@4]
.text ends
end
