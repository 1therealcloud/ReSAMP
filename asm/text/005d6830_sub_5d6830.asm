.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline15m_bCameraChangeE:byte
extern _ZN25CCustomBuildingDNPipeline19m_AtmDNWorkingIndexE:byte
public sub_5d6830
.text segment byte public use32 'CODE'
sub_5d6830:
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline15m_bCameraChangeE]
mov ecx, dword ptr [esp + 4]
inc eax
and eax, 0Fh
mov dword ptr ds:[_ZN25CCustomBuildingDNPipeline15m_bCameraChangeE], eax
mov dword ptr ds:[_ZN25CCustomBuildingDNPipeline19m_AtmDNWorkingIndexE], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
