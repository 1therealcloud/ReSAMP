.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetDiskFreeSpaceA:byte
public GetDiskFreeSpaceA
.text segment byte public use32 'CODE'
GetDiskFreeSpaceA:
jmp dword ptr ds:[__imp_GetDiskFreeSpaceA]
.text ends
end
