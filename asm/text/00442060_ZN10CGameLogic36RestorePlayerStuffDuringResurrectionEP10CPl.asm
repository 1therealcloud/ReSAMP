.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CPed__RestartNonPartialAnims:near
extern TheCamera:byte
extern _ZN10CGameLogic9SkipStateE:byte
extern _ZN10CPlayerPed15ClearAdrenalineEv:near
extern _ZN10CPlayerPed15SetInitialStateEb:near
extern _ZN10CPlayerPed17ClearWeaponTargetEv:near
extern _ZN10CPlayerPed17ResetSprintEnergyEv:near
extern _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv:near
extern _ZN10CStreaming16StreamZoneModelsERK7CVector:near
extern _ZN10CStreaming24RemoveBuildingsNotInAreaEi:near
extern _ZN10CTimeCycle15StopExtraColourEb:near
extern _ZN11CAudioZones6UpdateEb7CVector:near
extern _ZN11CPlayerInfo14MakePlayerSafeEbf:near
extern _ZN11CPopulation16bInPoliceStationE:byte
extern _ZN11CReferences24RemoveReferencesToPlayerEv:near
extern _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity:near
extern _ZN11CWaterLevel26FindNearestWaterAndItsFlowEv:near
extern _ZN12CAudioEngine17StopPoliceScannerEh:near
extern _ZN12CPostEffects13m_waterEnableE:byte
extern _ZN12CPostEffects21ScriptResetForEffectsEv:near
extern _ZN15CPedClothesDesc18SetTextureAndModelEjji:near
extern _ZN17CAEPedAudioEntity14TurnOffJetPackEv:near
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern _ZN4CHud15ResetWastedTextEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed18RestoreHeadingRateEv:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CMBlur14ClearDrunkBlurEv:near
extern _ZN6CStats12SetStatValueEtf:near
extern _ZN6CStats20UpdateStatsOnRespawnEv:near
extern _ZN6CWorld26ClearExcitingStuffFromAreaERK7CVectorfh:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CCamera13SetFadeColourEhhh:near
extern _ZN7CCamera18RestoreWithJumpCutEv:near
extern _ZN7CCamera48SetCameraDirectlyBehindForFollowPed_CamOnAStringEv:near
extern _ZN7CCamera4FadeEfs:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN7CWanted5ResetEv:near
extern _ZN8CCarCtrl27ClearInterestingVehicleListEv:near
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern _ZN8CClothes21RebuildPlayerIfNeededEP10CPlayerPed:near
extern _ZN8CGarages20PlayerArrestedOrDiedEv:near
extern _ZN8CPedType23GetPedTypeAcquaintancesEi:near
extern _ZN9CShopping16RemoveLoadedShopEv:near
extern fOne:byte
extern fZero:byte
extern unk_8595ec:byte
extern unk_b6f10c:byte
public _ZN10CGameLogic36RestorePlayerStuffDuringResurrectionEP10CPlayerPed7CVectorf
public loc_442091
public loc_4420c3
public loc_442162
public loc_442191
public loc_4421a1
public loc_4421a3
public loc_4421f0
public loc_442299
public loc_4422a0
public loc_44236a
public loc_442373
.text segment byte public use32 'CODE'
_ZN10CGameLogic36RestorePlayerStuffDuringResurrectionEP10CPlayerPed7CVectorf:
mov eax, dword ptr ds:[_ZN10CGameLogic9SkipStateE]
sub esp, 0Ch
push ebx
push ebp
push esi
xor ebx, ebx
cmp eax, 2
push edi
jne short loc_442091
push ebx
push ebx
push ebx
mov ecx, offset TheCamera
call near ptr _ZN7CCamera13SetFadeColourEhhh
push 1
push 03F000000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
loc_442091:
push ebx
mov dword ptr ds:[_ZN10CGameLogic9SkipStateE], ebx
call near ptr _ZN4CPad6GetPadEi
and byte ptr [eax + 010Fh], 0FEh
mov esi, dword ptr [esp + 024h]
fld dword ptr [esi + 0540h]
add esp, 4
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_4420c3
call near ptr _ZN6CStats20UpdateStatsOnRespawnEv
loc_4420c3:
mov ecx, esi
call near ptr _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv
mov edi, dword ptr [esi + 046Ch]
mov edx, dword ptr [esi + 040h]
mov ecx, dword ptr [esi + 0480h]
mov ebp, eax
movzx eax, byte ptr [ebp + 014Fh]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esi + 01Ch]
and edx, 0DFFFFFFFh
fild dword ptr [esp + 020h]
or eax, 080h
mov dword ptr [esi + 040h], edx
mov dword ptr [esi + 0548h], ebx
fstp dword ptr [esi + 0540h]
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 0750h], ebx
and edi, 0EFFFFFFFh
mov dword ptr [esi + 046Ch], edi
mov byte ptr [ecx + 040h], bl
mov edx, dword ptr [esi + 0480h]
mov byte ptr [edx + 041h], bl
call near ptr _ZN6CMBlur14ClearDrunkBlurEv
mov eax, dword ptr [esi + 0480h]
mov ecx, esi
mov byte ptr [eax + 042h], bl
call near ptr _ZN10CPlayerPed15ClearAdrenalineEv
mov ecx, esi
call near ptr _ZN10CPlayerPed17ResetSprintEnergyEv
mov eax, dword ptr [esi + 0730h]
cmp eax, ebx
je short loc_442162
and byte ptr [eax], 0FDh
mov ecx, dword ptr [esi + 0730h]
call near ptr _ZN5CFire10ExtinguishEv
mov dword ptr [esi + 0730h], ebx
loc_442162:
lea ecx, [esi + 0138h]
call near ptr _ZN17CAEPedAudioEntity14TurnOffJetPackEv
mov ecx, dword ptr [esi + 046Ch]
and ecx, 0FFFFFEFFh
lea edi, [esi + 058Ch]
mov dword ptr [esi + 046Ch], ecx
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_442191
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_442191:
mov eax, dword ptr [esi + 0480h]
cmp eax, ebx
mov dword ptr [edi], ebx
je short loc_4421a1
mov ecx, dword ptr [eax]
jmp short loc_4421a3
loc_4421a1:
xor ecx, ecx
loc_4421a3:
call near ptr _ZN7CWanted5ResetEv
mov ecx, esi
call near ptr CPed__RestartNonPartialAnims
push 0461C4000h
push ebx
mov ecx, ebp
call near ptr _ZN11CPlayerInfo14MakePlayerSafeEbf
and dword ptr [esi + 01Ch], 0FFFFF7FFh
mov ecx, esi
call near ptr _ZN10CPlayerPed17ClearWeaponTargetEv
push ebx
mov ecx, esi
call near ptr _ZN10CPlayerPed15SetInitialStateEb
mov eax, dword ptr [esi + 0598h]
push eax
call near ptr _ZN8CPedType23GetPedTypeAcquaintancesEi
lea ecx, [esi + 04E0h]
add esp, 4
sub eax, ecx
mov edx, 5
mov edi, edi
loc_4421f0:
mov edi, dword ptr [eax + ecx*1]
mov dword ptr [ecx], edi
add ecx, 4
dec edx
jne short loc_4421f0
call near ptr _ZN8CCarCtrl27ClearInterestingVehicleListEv
fld dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esi]
push ebx
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 030h]
sub esp, 0Ch
fadd dword ptr ds:[fOne]
mov dword ptr [esp + 020h], ecx
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], ecx
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call dword ptr [edx + 038h]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_8595ec]
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
lea edx, [esi + 044h]
mov dword ptr [edx], eax
fld st(0)
mov dword ptr [esp + 014h], 0
fst dword ptr [esi + 0558h]
mov ecx, dword ptr [esp + 014h]
fstp dword ptr [esi + 055Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [esp + 020h]
cmp ecx, ebx
mov dword ptr [esp + 018h], 0
mov eax, dword ptr [esp + 018h]
mov dword ptr [edx + 8], eax
je short loc_442299
mov edx, dword ptr [esp + 020h]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_4422a0
loc_442299:
mov eax, dword ptr [esp + 020h]
mov dword ptr [esi + 010h], eax
loc_4422a0:
lea ecx, [esp + 024h]
push esi
push ecx
call near ptr _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity
push 1
lea edx, [esp + 030h]
push 0457A0000h
push edx
call near ptr _ZN6CWorld26ClearExcitingStuffFromAreaERK7CVectorfh
add esp, 014h
mov ecx, esi
call near ptr _ZN4CPed18RestoreHeadingRateEv
mov byte ptr [esi + 02Fh], bl
mov dword ptr [esi + 078Ch], ebx
push ebx
mov dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE], ebx
mov dword ptr ds:[_ZN5CGame8currAreaE], ebx
mov byte ptr ds:[_ZN11CPopulation16bInPoliceStationE], bl
call near ptr _ZN10CStreaming24RemoveBuildingsNotInAreaEi
add esp, 4
mov ecx, offset TheCamera
call near ptr _ZN7CCamera48SetCameraDirectlyBehindForFollowPed_CamOnAStringEv
mov ecx, offset TheCamera
call near ptr _ZN7CCamera18RestoreWithJumpCutEv
call near ptr _ZN11CReferences24RemoveReferencesToPlayerEv
call near ptr _ZN8CGarages20PlayerArrestedOrDiedEv
push ebx
push 0B0h
call near ptr _ZN6CStats12SetStatValueEtf
call near ptr _ZN9CShopping16RemoveLoadedShopEv
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
call near ptr _ZN4CHud15ResetWastedTextEv
lea eax, [esp + 034h]
push eax
call near ptr _ZN10CStreaming16StreamZoneModelsERK7CVector
push ebx
mov byte ptr ds:[_ZN12CPostEffects13m_waterEnableE], bl
call near ptr _ZN10CTimeCycle15StopExtraColourEb
add esp, 018h
call near ptr _ZN12CPostEffects21ScriptResetForEffectsEv
mov ecx, dword ptr [esi + 0480h]
mov ecx, dword ptr [ecx + 4]
cmp dword ptr [ecx + 024h], ebx
je short loc_44236a
push 011h
push ebx
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEjji
push ebx
push esi
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 8
jmp short loc_442373
loc_44236a:
push esi
call near ptr _ZN8CClothes21RebuildPlayerIfNeededEP10CPlayerPed
add esp, 4
loc_442373:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [edx + 4], ecx
push 1
mov dword ptr [edx + 8], eax
call near ptr _ZN11CAudioZones6UpdateEb7CVector
add esp, 010h
push 1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17StopPoliceScannerEh
call near ptr _ZN11CWaterLevel26FindNearestWaterAndItsFlowEv
pop edi
pop esi
pop ebp
mov dword ptr ds:[unk_b6f10c], 047C34FF3h
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
