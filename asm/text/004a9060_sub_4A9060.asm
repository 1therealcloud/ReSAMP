.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
public _sub_4A9060
.text segment byte public use32 'CODE'
_sub_4A9060:
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
