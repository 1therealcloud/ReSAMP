.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
public _sub_5D7E80
.text segment byte public use32 'CODE'
_sub_5D7E80:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
