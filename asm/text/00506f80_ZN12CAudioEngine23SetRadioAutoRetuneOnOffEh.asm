.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AERadioTrackManager:byte
extern _ZN20CAERadioTrackManager23SetRadioAutoRetuneOnOffEh:near
public _ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh
.text segment byte public use32 'CODE'
_ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh:
mov ecx, offset AERadioTrackManager
jmp near ptr _ZN20CAERadioTrackManager23SetRadioAutoRetuneOnOffEh
db 090h,090h,090h,090h,090h,090h
.text ends
end
