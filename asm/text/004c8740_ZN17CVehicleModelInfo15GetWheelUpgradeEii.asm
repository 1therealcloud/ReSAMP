.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo16ms_upgradeWheelsE:byte
public _ZN17CVehicleModelInfo15GetWheelUpgradeEii
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo15GetWheelUpgradeEii:
mov eax, dword ptr [esp + 4]
movsx eax, word ptr [eax*2 + _ZN17CVehicleModelInfo16ms_upgradeWheelsE]
ret
db 090h,090h,090h
.text ends
end
