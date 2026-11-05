.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE:byte
public _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv:
mov eax, dword ptr ds:[_ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
