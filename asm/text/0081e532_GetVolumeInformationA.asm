.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetVolumeInformationA@32:byte
public GetVolumeInformationA
.text segment byte public use32 'CODE'
GetVolumeInformationA:
jmp dword ptr ds:[__imp__GetVolumeInformationA@32]
.text ends
end
