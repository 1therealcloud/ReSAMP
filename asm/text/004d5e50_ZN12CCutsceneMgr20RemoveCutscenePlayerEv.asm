.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming28SetMissionDoesntRequireModelEi:near
public _ZN12CCutsceneMgr20RemoveCutscenePlayerEv
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr20RemoveCutscenePlayerEv:
push 1
call near ptr _ZN10CStreaming28SetMissionDoesntRequireModelEi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
