.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectory11ReadDirFileEPKc:near
extern _ZN10CStreaming24RemoveCurrentZonesModelsEv:near
extern _ZN10CStreaming30RemoveUnusedModelsInLoadedListEv:near
extern _ZN12CCutsceneMgr15ms_cutsceneNameE:byte
extern _ZN12CCutsceneMgr15ms_pCutsceneDirE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN12CCutsceneMgr21ms_wasCutsceneSkippedE:byte
extern _ZN12CCutsceneMgr24LoadCutsceneData_preloadEv:near
extern _ZN5CGame19DrasticTidyUpMemoryEb:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern data:byte
extern unk_bc4005:byte
public _ZN12CCutsceneMgr24LoadCutsceneData_overlayEPKc
public loc_5b1411
public loc_5b1447
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr24LoadCutsceneData_overlayEPKc:
call near ptr _ZN6CTimer7SuspendEv
mov al, byte ptr ds:[unk_bc4005]
test al, al
mov byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE], 1
mov byte ptr ds:[_ZN12CCutsceneMgr21ms_wasCutsceneSkippedE], 0
jne short loc_5b1411
call near ptr _ZN10CStreaming24RemoveCurrentZonesModelsEv
loc_5b1411:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr15ms_pCutsceneDirE]
mov dword ptr [eax + 8], 0
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr15ms_pCutsceneDirE]
push offset data
call near ptr _ZN10CDirectory11ReadDirFileEPKc
call near ptr _ZN10CStreaming30RemoveUnusedModelsInLoadedListEv
push 1
call near ptr _ZN5CGame19DrasticTidyUpMemoryEb
mov eax, dword ptr [esp + 8]
mov edx, offset _ZN12CCutsceneMgr15ms_cutsceneNameE
add esp, 4
sub edx, eax
loc_5b1447:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5b1447
call near ptr _ZN12CCutsceneMgr24LoadCutsceneData_preloadEv
jmp near ptr _ZN6CTimer6ResumeEv
db 090h,090h,090h,090h,090h
.text ends
end
