.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetDriveTypeA@4:byte
public GetDriveTypeA
.text segment byte public use32 'CODE'
GetDriveTypeA:
jmp dword ptr ds:[__imp__GetDriveTypeA@4]
.text ends
end
