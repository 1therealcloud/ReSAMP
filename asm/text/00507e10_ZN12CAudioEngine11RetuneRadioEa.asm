.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AERadioTrackManager:byte
extern CAECutsceneTrackManager:byte
extern _ZN20CAERadioTrackManager11RetuneRadioEa:near
extern _ZN23CAECutsceneTrackManager22GetCutsceneTrackStatusEv:near
public _ZN12CAudioEngine11RetuneRadioEa
public loc_507e28
.text segment byte public use32 'CODE'
_ZN12CAudioEngine11RetuneRadioEa:
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager22GetCutsceneTrackStatusEv
test al, al
jne short loc_507e28
mov ecx, offset AERadioTrackManager
jmp near ptr _ZN20CAERadioTrackManager11RetuneRadioEa
loc_507e28:
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
