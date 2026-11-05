.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity21s_HelicoptorsDisabledE:byte
public dummy_4F4EF0
.text segment byte public use32 'CODE'
dummy_4F4EF0:
mov byte ptr ds:[_ZN21CAEVehicleAudioEntity21s_HelicoptorsDisabledE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
