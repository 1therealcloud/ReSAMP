.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAmbienceTrackManager:byte
extern _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv:near
public _ZN12CAudioEngine21IsAmbienceTrackActiveEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine21IsAmbienceTrackActiveEv:
mov ecx, offset AEAmbienceTrackManager
jmp near ptr _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
