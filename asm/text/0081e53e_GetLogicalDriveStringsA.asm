.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetLogicalDriveStringsA@8:byte
public GetLogicalDriveStringsA
.text segment byte public use32 'CODE'
GetLogicalDriveStringsA:
jmp dword ptr ds:[__imp__GetLogicalDriveStringsA@8]
.text ends
end
