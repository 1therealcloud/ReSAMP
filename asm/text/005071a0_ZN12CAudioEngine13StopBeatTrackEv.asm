.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAudioEngine17StopCutsceneTrackEh:near
public _ZN12CAudioEngine13StopBeatTrackEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine13StopBeatTrackEv:
push 1
call near ptr _ZN12CAudioEngine17StopCutsceneTrackEh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
