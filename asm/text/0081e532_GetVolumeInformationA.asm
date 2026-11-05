.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetVolumeInformationA:byte
public GetVolumeInformationA
.text segment byte public use32 'CODE'
GetVolumeInformationA:
jmp dword ptr ds:[__imp_GetVolumeInformationA]
.text ends
end
