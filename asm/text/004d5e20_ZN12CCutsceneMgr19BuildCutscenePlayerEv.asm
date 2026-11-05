.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN8CClothes21RebuildCutscenePlayerEP10CPlayerPedi:near
extern _ZN8CClothes21RebuildPlayerIfNeededEP10CPlayerPed:near
public _ZN12CCutsceneMgr19BuildCutscenePlayerEv
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr19BuildCutscenePlayerEv:
push esi
push -1
call near ptr _Z13FindPlayerPedi
mov esi, eax
push esi
call near ptr _ZN8CClothes21RebuildPlayerIfNeededEP10CPlayerPed
push 01Ch
push 1
call near ptr _ZN10CStreaming12RequestModelEii
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
push 1
push esi
call near ptr _ZN8CClothes21RebuildCutscenePlayerEP10CPlayerPedi
add esp, 01Ch
pop esi
ret
db 090h,090h,090h
.text ends
end
