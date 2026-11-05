.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _?CSRestoreWeaponAfterCutsceneFlag:byte
extern _ZN10CStreaming28SetMissionDoesntRequireModelEi:near
extern _ZN12CCutsceneMgr26DeleteCutsceneData_overlayEv:near
extern _ZN12CCutsceneMgr43LoadEverythingBecauseCutsceneDeletedAllOfItEv:near
public _ZN12CCutsceneMgr18DeleteCutsceneDataEv
public loc_4d5eed
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr18DeleteCutsceneDataEv:
call near ptr _ZN12CCutsceneMgr26DeleteCutsceneData_overlayEv
push 1
call near ptr _ZN10CStreaming28SetMissionDoesntRequireModelEi
mov al, byte ptr ds:[_?CSRestoreWeaponAfterCutsceneFlag]
add esp, 4
test al, al
je short loc_4d5eed
jmp near ptr _ZN12CCutsceneMgr43LoadEverythingBecauseCutsceneDeletedAllOfItEv
loc_4d5eed:
ret
db 090h,090h
.text ends
end
