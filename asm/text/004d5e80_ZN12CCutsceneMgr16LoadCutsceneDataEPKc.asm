.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CDirectory11ReadDirFileEPKc:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN12CCutsceneMgr15ms_pCutsceneDirE:byte
extern _ZN12CCutsceneMgr24LoadCutsceneData_overlayEPKc:near
extern _ZN8CClothes21RebuildCutscenePlayerEP10CPlayerPedi:near
extern _ZN8CClothes21RebuildPlayerIfNeededEP10CPlayerPed:near
extern data:byte
public _ZN12CCutsceneMgr16LoadCutsceneDataEPKc
public loc_4d5ec3
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr16LoadCutsceneDataEPKc:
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
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr15ms_pCutsceneDirE]
mov eax, dword ptr [ecx + 8]
add esp, 01Ch
test eax, eax
pop esi
jne short loc_4d5ec3
push offset data
call near ptr _ZN10CDirectory11ReadDirFileEPKc
loc_4d5ec3:
jmp near ptr _ZN12CCutsceneMgr24LoadCutsceneData_overlayEPKc
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
