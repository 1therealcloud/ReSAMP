.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetFileSize@8:byte
public GetFileSize
.text segment byte public use32 'CODE'
GetFileSize:
jmp dword ptr ds:[__imp__GetFileSize@8]
.text ends
end
