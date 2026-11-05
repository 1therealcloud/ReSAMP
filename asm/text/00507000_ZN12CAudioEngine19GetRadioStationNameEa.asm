.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AERadioTrackManager:byte
extern _ZN20CAERadioTrackManager19GetRadioStationNameEa:near
public _ZN12CAudioEngine19GetRadioStationNameEa
.text segment byte public use32 'CODE'
_ZN12CAudioEngine19GetRadioStationNameEa:
mov ecx, offset AERadioTrackManager
jmp near ptr _ZN20CAERadioTrackManager19GetRadioStationNameEa
db 090h,090h,090h,090h,090h,090h
.text ends
end
