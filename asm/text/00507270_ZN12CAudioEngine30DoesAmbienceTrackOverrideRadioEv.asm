.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAmbienceTrackManager:byte
public _ZN12CAudioEngine30DoesAmbienceTrackOverrideRadioEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine30DoesAmbienceTrackOverrideRadioEv:
mov al, byte ptr ds:[AEAmbienceTrackManager]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
