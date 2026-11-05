.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetLogicalDriveStringsA:byte
public GetLogicalDriveStringsA
.text segment byte public use32 'CODE'
GetLogicalDriveStringsA:
jmp dword ptr ds:[__imp_GetLogicalDriveStringsA]
.text ends
end
