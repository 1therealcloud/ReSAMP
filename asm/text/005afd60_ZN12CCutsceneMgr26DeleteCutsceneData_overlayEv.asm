.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CCamera__GetFadeStage:near
extern TheCamera:byte
extern _?CSDatFileLoaded:byte
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming15LoadInitialPedsEv:near
extern _ZN10CStreaming16StreamZoneModelsERK7CVector:near
extern _ZN10CStreaming18LoadInitialWeaponsEv:near
extern _ZN10CStreaming19LoadInitialVehiclesEv:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN10CStreaming28SetMissionDoesntRequireModelEi:near
extern _ZN10CTimeCycle15StopExtraColourEb:near
extern _ZN10CTimeCycle16StartExtraColourEib:near
extern _ZN11CPlayerInfo14MakePlayerSafeEbf:near
extern _ZN11CPopulation20PedDensityMultiplierE:byte
extern _ZN11CTheScripts21ScriptResourceManagerE:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN12CAudioEngine17StopCutsceneTrackEh:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN12CCutsceneMgr15ms_cutsceneNameE:byte
extern _ZN12CCutsceneMgr17m_PrevExtraColourE:byte
extern _ZN12CCutsceneMgr17m_fPrevCarDensityE:byte
extern _ZN12CCutsceneMgr17m_fPrevPedDensityE:byte
extern _ZN12CCutsceneMgr18ms_numCutsceneObjsE:byte
extern _ZN12CCutsceneMgr19m_PrevExtraColourOnE:byte
extern _ZN12CCutsceneMgr19ms_pCutsceneObjectsE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneLoadStatusE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN12CCutsceneMgr21ms_numLoadObjectNamesE:byte
extern _ZN12CCutsceneMgr29ms_aUncompressedCutsceneAnimsE:byte
extern _ZN12CCutsceneMgr31ms_numUncompressedCutsceneAnimsE:byte
extern _ZN23CAEPedSpeechAudioEntity18EnableAllPedSpeechEv:near
extern _ZN4CPad5ClearEbb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN5CGame19DrasticTidyUpMemoryEb:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld20bProcessCutsceneOnlyE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera16SetWideScreenOffEv:near
extern _ZN7CCamera18RestoreWithJumpCutEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CCarCtrl20CarDensityMultiplierE:byte
extern _ZN8CRubbish13SetVisibilityEb:near
extern _ZN9CMessages13ClearMessagesEh:near
extern aFinale:byte
extern dummy_4045E0:near
extern dummy_407A10:near
extern g_fxMan:byte
extern strcasecmp:near
extern sub_470620:near
extern sub_4cdff0:near
extern sub_4d3ed0:near
extern sub_506e90:near
extern sub_5b24a0:near
extern unk_8ac158:byte
extern unk_8e4cc6:byte
extern unk_b5f850:byte
extern unk_b5f853:byte
extern unk_bc1cfc:byte
extern unk_bc1d00:byte
extern unk_bc1d34:byte
extern unk_bc1d90:byte
extern unk_bc2968:byte
extern unk_bc31c0:byte
extern unk_bc3ff8:byte
extern unk_bc3ffc:byte
extern unk_bc4005:byte
extern unk_bc4020:byte
public _ZN12CCutsceneMgr26DeleteCutsceneData_overlayEv
public loc_5afda9
public loc_5afdb1
public loc_5afdd0
public loc_5afde1
public loc_5afdee
public loc_5afe04
public loc_5afe15
public loc_5afe24
public loc_5afe60
public loc_5afea3
public loc_5afeae
public loc_5afec2
public loc_5aff07
public loc_5aff89
public loc_5affb3
public loc_5affb4
public loc_5affbc
public loc_5b0010
public loc_5b007a
public loc_5b0088
public loc_5b00b1
public loc_5b00b7
public loc_5b00c2
public loc_5b00ea
public loc_5b00f4
public loc_5b011f
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr26DeleteCutsceneData_overlayEv:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE]
sub esp, 0Ch
push ebx
xor ebx, ebx
cmp eax, ebx
je near ptr loc_5b011f
call near ptr _ZN6CTimer7SuspendEv
mov eax, dword ptr ds:[_ZN12CCutsceneMgr17m_fPrevPedDensityE]
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr17m_fPrevCarDensityE]
mov dword ptr ds:[_ZN11CPopulation20PedDensityMultiplierE], eax
mov al, byte ptr ds:[_ZN12CCutsceneMgr19m_PrevExtraColourOnE]
test al, al
mov dword ptr ds:[_ZN8CCarCtrl20CarDensityMultiplierE], ecx
push ebx
je short loc_5afda9
mov edx, dword ptr ds:[_ZN12CCutsceneMgr17m_PrevExtraColourE]
push edx
call near ptr _ZN10CTimeCycle16StartExtraColourEib
add esp, 8
jmp short loc_5afdb1
loc_5afda9:
call near ptr _ZN10CTimeCycle15StopExtraColourEb
add esp, 4
loc_5afdb1:
mov eax, dword ptr ds:[unk_bc3ff8]
push ebp
push esi
push edi
xor edi, edi
cmp eax, ebx
mov ebp, 080h
jle short loc_5afdee
mov esi, offset unk_bc2968
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5afdd0:
mov ecx, dword ptr [esi]
cmp ecx, ebx
je short loc_5afde1
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov eax, dword ptr [esi]
or dword ptr [eax + 01Ch], ebp
loc_5afde1:
mov eax, dword ptr ds:[unk_bc3ff8]
inc edi
add esi, 4
cmp edi, eax
jl short loc_5afdd0
loc_5afdee:
mov eax, dword ptr ds:[unk_bc3ffc]
xor edi, edi
cmp eax, ebx
mov dword ptr ds:[unk_bc3ff8], ebx
jle short loc_5afe24
mov esi, offset unk_bc1d90
loc_5afe04:
mov eax, dword ptr [esi]
cmp eax, ebx
je short loc_5afe15
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
loc_5afe15:
mov eax, dword ptr ds:[unk_bc3ffc]
mov dword ptr [esi], ebx
inc edi
add esi, 06Ch
cmp edi, eax
jl short loc_5afe04
loc_5afe24:
push ebx
mov dword ptr ds:[unk_bc3ffc], ebx
call near ptr _ZN9CMessages13ClearMessagesEh
push 1
call near ptr _ZN8CRubbish13SetVisibilityEb
mov eax, dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE]
add esp, 8
cmp eax, ebx
mov byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE], 0
mov byte ptr ds:[unk_b5f853], 0
mov byte ptr ds:[unk_8ac158], 1
je short loc_5afeae
jmp short loc_5afe60
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5afe60:
dec eax
mov dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE], eax
mov eax, dword ptr [eax*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE]
mov ecx, dword ptr [ecx*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
mov edx, dword ptr [ecx]
add esp, 4
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE]
mov ecx, dword ptr [eax*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
cmp ecx, ebx
je short loc_5afea3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov eax, dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE]
loc_5afea3:
cmp eax, ebx
mov dword ptr [eax*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE], ebx
jne short loc_5afe60
loc_5afeae:
mov al, byte ptr ds:[unk_b5f850]
test al, al
mov dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE], ebx
je short loc_5afec2
call near ptr sub_4d3ed0
loc_5afec2:
mov ecx, offset unk_bc4020
mov byte ptr ds:[unk_b5f850], 0
call near ptr sub_4cdff0
mov al, byte ptr ds:[_?CSDatFileLoaded]
test al, al
mov byte ptr ds:[_ZN12CCutsceneMgr29ms_aUncompressedCutsceneAnimsE], 0
mov dword ptr ds:[_ZN12CCutsceneMgr31ms_numUncompressedCutsceneAnimsE], ebx
je short loc_5aff07
mov ecx, offset TheCamera
call near ptr _ZN7CCamera18RestoreWithJumpCutEv
mov ecx, offset TheCamera
call near ptr _ZN7CCamera16SetWideScreenOffEv
mov ecx, offset TheCamera
call near ptr sub_5b24a0
loc_5aff07:
call near ptr dummy_4045E0
push -1
mov dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE], ebx
mov byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE], 0
call near ptr _Z13FindPlayerPedi
movzx esi, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov ecx, dword ptr [eax + 01Ch]
imul esi, esi, 0190h
or ecx, ebp
push ebx
add esi, offset _ZN6CWorld7PlayersE
mov dword ptr [eax + 01Ch], ecx
call near ptr _ZN4CPad6GetPadEi
and byte ptr [eax + 010Eh], 07Fh
add esp, 8
push 0461C4000h
push ebx
mov ecx, esi
call near ptr _ZN11CPlayerInfo14MakePlayerSafeEbf
push offset aFinale
push offset _ZN12CCutsceneMgr15ms_cutsceneNameE
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_5aff89
push 1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17StopCutsceneTrackEh
mov ecx, offset AudioEngine
call near ptr sub_506e90
call near ptr _ZN23CAEPedSpeechAudioEntity18EnableAllPedSpeechEv
loc_5aff89:
mov al, byte ptr ds:[_?CSDatFileLoaded]
test al, al
mov byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE], 0
mov byte ptr ds:[_ZN6CWorld20bProcessCutsceneOnlyE], 0
je short loc_5affbc
mov ecx, offset TheCamera
call near ptr CCamera__GetFadeStage
cmp eax, 2
jne short loc_5affb3
push 1
jmp short loc_5affb4
loc_5affb3:
push ebx
loc_5affb4:
call near ptr _ZN5CGame19DrasticTidyUpMemoryEb
add esp, 4
loc_5affbc:
push ebx
push ebx
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
mov al, byte ptr ds:[unk_bc4005]
test al, al
je near ptr loc_5b00b7
call near ptr _ZN10CStreaming15LoadInitialPedsEv
call near ptr _ZN10CStreaming18LoadInitialWeaponsEv
call near ptr _ZN10CStreaming19LoadInitialVehiclesEv
push -1
mov byte ptr ds:[unk_bc4005], 0
call near ptr _Z13FindPlayerPedi
mov ebp, eax
mov eax, dword ptr ds:[unk_bc1cfc]
add esp, 4
xor edi, edi
cmp eax, ebx
jle near ptr loc_5b00b1
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5b0010:
mov ecx, dword ptr [edi*4 + unk_bc1d34]
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov esi, dword ptr [eax + 0Ch]
lea edx, [esi + esi*4]
movzx ebx, byte ptr [edx*4 + unk_8e4cc6]
push 2
push esi
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov eax, dword ptr [edi*4 + unk_bc1d34]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 010h]
add esp, 01Ch
cmp ecx, -1
je short loc_5b007a
mov ecx, dword ptr [edi*4 + unk_bc1d34]
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [eax + 010h]
push 0
push edx
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 014h
loc_5b007a:
test bl, 2
jne short loc_5b0088
push esi
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
loc_5b0088:
mov eax, dword ptr [edi*4 + unk_bc1d00]
mov ecx, dword ptr [edi*4 + unk_bc1d34]
push 1
push eax
push ecx
mov ecx, ebp
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov eax, dword ptr ds:[unk_bc1cfc]
inc edi
cmp edi, eax
jl near ptr loc_5b0010
xor ebx, ebx
loc_5b00b1:
mov dword ptr ds:[unk_bc1cfc], ebx
loc_5b00b7:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE]
xor esi, esi
cmp eax, ebx
jle short loc_5b00f4
loc_5b00c2:
mov edx, dword ptr [esi*4 + unk_bc31c0]
push 2
push edx
mov ecx, offset _ZN11CTheScripts21ScriptResourceManagerE
call near ptr sub_470620
test al, al
jne short loc_5b00ea
mov eax, dword ptr [esi*4 + unk_bc31c0]
push eax
call near ptr _ZN10CStreaming28SetMissionDoesntRequireModelEi
add esp, 4
loc_5b00ea:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE]
inc esi
cmp esi, eax
jl short loc_5b00c2
loc_5b00f4:
push 1
call near ptr _ZN10CStreaming28SetMissionDoesntRequireModelEi
lea ecx, [esp + 014h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
push eax
call near ptr _ZN10CStreaming16StreamZoneModelsERK7CVector
call near ptr _ZN6CTimer6ResumeEv
push 1
call near ptr dummy_407A10
add esp, 014h
pop edi
pop esi
pop ebp
loc_5b011f:
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
