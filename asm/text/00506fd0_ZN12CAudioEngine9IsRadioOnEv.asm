.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AERadioTrackManager:byte
extern _ZN20CAERadioTrackManager9IsRadioOnEv:near
public _ZN12CAudioEngine9IsRadioOnEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine9IsRadioOnEv:
mov ecx, offset AERadioTrackManager
jmp near ptr _ZN20CAERadioTrackManager9IsRadioOnEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
