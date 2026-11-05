.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _?StyledText_2:byte
extern _ZN12CCutsceneMgr14FinishCutsceneEv:near
extern _ZN12CCutsceneMgr21ms_wasCutsceneSkippedE:byte
public _ZN12CCutsceneMgr12SkipCutsceneEv
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr12SkipCutsceneEv:
mov byte ptr ds:[_?StyledText_2], 0
mov byte ptr ds:[_ZN12CCutsceneMgr21ms_wasCutsceneSkippedE], 1
jmp near ptr _ZN12CCutsceneMgr14FinishCutsceneEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
