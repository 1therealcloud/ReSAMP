.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr16ms_cutsceneTimerE:byte
extern __ftol2:near
extern unk_858c4c:byte
public CCutscene__getCutSceneTimeInMS
.text segment byte public use32 'CODE'
CCutscene__getCutSceneTimeInMS:
fld dword ptr ds:[_ZN12CCutsceneMgr16ms_cutsceneTimerE]
fmul dword ptr ds:[unk_858c4c]
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
