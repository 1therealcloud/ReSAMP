.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AERadioTrackManager:byte
extern _ZN20CAERadioTrackManager22GetRadioStationNameKeyEaPc:near
public _ZN12CAudioEngine22GetRadioStationNameKeyEaPc
.text segment byte public use32 'CODE'
_ZN12CAudioEngine22GetRadioStationNameKeyEaPc:
mov ecx, offset AERadioTrackManager
jmp near ptr _ZN20CAERadioTrackManager22GetRadioStationNameKeyEaPc
db 090h,090h,090h,090h,090h,090h
.text ends
end
