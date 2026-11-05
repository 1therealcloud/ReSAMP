.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel20WaterLevelInitialiseEv:near
extern _ZN11CWaterLevel21m_nWaterConfigurationE:byte
public _ZN11CWaterLevel24ChangeWaterConfigurationEi
public loc_6eddb6
.text segment byte public use32 'CODE'
_ZN11CWaterLevel24ChangeWaterConfigurationEi:
mov eax, dword ptr [esp + 4]
cmp eax, dword ptr ds:[_ZN11CWaterLevel21m_nWaterConfigurationE]
je short loc_6eddb6
mov dword ptr ds:[_ZN11CWaterLevel21m_nWaterConfigurationE], eax
jmp near ptr _ZN11CWaterLevel20WaterLevelInitialiseEv
loc_6eddb6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
