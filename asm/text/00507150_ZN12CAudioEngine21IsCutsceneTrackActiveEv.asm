.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAECutsceneTrackManager:byte
extern _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv:near
public _ZN12CAudioEngine21IsCutsceneTrackActiveEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine21IsCutsceneTrackActiveEv:
mov ecx, offset CAECutsceneTrackManager
jmp near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
