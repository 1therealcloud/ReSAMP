.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AERadioTrackManager:byte
extern _ZN20CAERadioTrackManager25HasRadioRetuneJustStartedEv:near
public _ZN12CAudioEngine25HasRadioRetuneJustStartedEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine25HasRadioRetuneJustStartedEv:
mov ecx, offset AERadioTrackManager
jmp near ptr _ZN20CAERadioTrackManager25HasRadioRetuneJustStartedEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
