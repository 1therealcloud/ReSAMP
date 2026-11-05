.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAECutsceneTrackManager26PlayPreloadedCutsceneTrackEv
.text segment byte public use32 'CODE'
_ZN23CAECutsceneTrackManager26PlayPreloadedCutsceneTrackEv:
mov byte ptr [ecx], 1
mov byte ptr [ecx + 1], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
