.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20CdStreamRemoveImagesv:near
extern _ZN10CCollision8ShutdownEv:near
extern _ZN10CModelInfo8ShutDownEv:near
extern _ZN10CPedGroups18CleanUpForShutDownEv:near
extern _ZN10CSkidmarks8ShutdownEv:near
extern _ZN10CSpecialFX8ShutdownEv:near
extern _ZN10CStreaming8ShutdownEv:near
extern _ZN10CTimeCycle8ShutdownEv:near
extern _ZN11CPlayerInfo5ClearEv:near
extern _ZN11CTheScripts29RemoveScriptTextureDictionaryEv:near
extern _ZN11CWaterLevel8ShutdownEv:near
extern _ZN12CAnimManager8ShutdownEv:near
extern _ZN12CCutsceneMgr8ShutdownEv:near
extern _ZN13CMovingThings8ShutdownEv:near
extern _ZN14BreakManager_c4ExitEv:near
extern _ZN14CCarFXRenderer8ShutdownEv:near
extern _ZN14CGrassRenderer8ShutdownEv:near
extern _ZN14CTaskSequences18CleanUpForShutdownEv:near
extern _ZN14CWeaponEffects8ShutdownEv:near
extern _ZN15ProcObjectMan_c4ExitEv:near
extern _ZN16CTaskSimpleClimb8ShutdownEv:near
extern _ZN16IKChainManager_c4ExitEv:near
extern _ZN17BoneNodeManager_c4ExitEv:near
extern _ZN17CEntryExitManager8ShutdownEv:near
extern _ZN17CStuntJumpManager8ShutdownEv:near
extern _ZN17CVehicleModelInfo20ShutdownLightTextureEv:near
extern _ZN17CVehicleModelInfo23ShutdownEnvironmentMapsEv:near
extern _ZN17CVehicleModelInfo27DeleteVehicleColourTexturesEv:near
extern _ZN17CVehicleRecording8ShutDownEv:near
extern _ZN17InteriorManager_c4ExitEv:near
extern _ZN18CCustomCarPlateMgr8ShutdownEv:near
extern _ZN18CCustomRoadsignMgr8ShutdownEv:near
extern _ZN18CPtrListDoubleLink5FlushEv:near
extern _ZN22CInformGroupEventQueue5FlushEv:near
extern _ZN22CRealTimeShadowManager4ExitEv:near
extern _ZN22WaterCreatureManager_c4ExitEv:near
extern _ZN23CCustomBuildingRenderer8ShutdownEv:near
extern _ZN24CInformFriendsEventQueue5FlushEv:near
extern _ZN4CHud12ReInitialiseEv:near
extern _ZN4Fx_c4ExitEv:near
extern _ZN6CBirds8ShutdownEv:near
extern _ZN6CCover26m_ListOfProcessedBuildingsE:byte
extern _ZN6CMBlur15MotionBlurCloseEv:near
extern _ZN6CPools8ShutDownEv:near
extern _ZN6CRadar8ShutdownEv:near
extern _ZN6CRopes8ShutdownEv:near
extern _ZN6CTrain8ShutdownEv:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN6CWorld8ShutDownEv:near
extern _ZN7CClouds8ShutdownEv:near
extern _ZN7CReplay14FinishPlaybackEv:near
extern _ZN7CReplay17EmptyReplayBufferEv:near
extern _ZN7CWeapon15ShutdownWeaponsEv:near
extern _ZN8CCoronas8ShutdownEv:near
extern _ZN8CGarages8ShutdownEv:near
extern _ZN8CPedType8ShutdownEv:near
extern _ZN8CShadows8ShutdownEv:near
extern _ZN8CVehicle8ShutdownEv:near
extern _ZN9CPlantMgr8ShutdownEv:near
extern _ZN9CRenderer8ShutdownEv:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore12GameShutdownEv:near
extern _ZN9CTxdStore13RemoveTxdSlotEi:near
extern _ZdlPv:near
extern aParticle:byte
extern dummy_730AC0:near
extern g_boneNodeMan:byte
extern g_breakMan:byte
extern g_fx:byte
extern g_ikChainMan:byte
extern g_interiorMan:byte
extern g_procObjMan:byte
extern g_realTimeShadowMan:byte
extern g_waterCreatureMan:byte
extern gameTxdSlot:byte
extern sub_711390:near
extern sub_730a00:near
extern unk_c09860:byte
extern unk_c09864:byte
extern unk_c09868:byte
extern unk_c17850:byte
extern unk_c1785c:byte
public _ZN5CGame8ShutdownEv
public loc_53c985
public loc_53c9a0
public loc_53c9a2
public loc_53cacb
.text segment byte public use32 'CODE'
_ZN5CGame8ShutdownEv:
push esi
push edi
mov ecx, offset g_breakMan
call near ptr _ZN14BreakManager_c4ExitEv
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c4ExitEv
mov ecx, offset g_procObjMan
call near ptr _ZN15ProcObjectMan_c4ExitEv
mov ecx, offset g_waterCreatureMan
call near ptr _ZN22WaterCreatureManager_c4ExitEv
xor edi, edi
push edi
call near ptr dummy_730AC0
add esp, 4
call near ptr sub_711390
call near ptr _ZN9CPlantMgr8ShutdownEv
call near ptr _ZN14CGrassRenderer8ShutdownEv
call near ptr _ZN6CRopes8ShutdownEv
call near ptr _ZN17CVehicleRecording8ShutDownEv
call near ptr _ZN7CReplay14FinishPlaybackEv
call near ptr _ZN7CReplay17EmptyReplayBufferEv
call near ptr _ZN6CTrain8ShutdownEv
call near ptr _ZN6CBirds8ShutdownEv
call near ptr _ZN10CSpecialFX8ShutdownEv
call near ptr _ZN8CGarages8ShutdownEv
call near ptr _ZN17CStuntJumpManager8ShutdownEv
call near ptr _ZN13CMovingThings8ShutdownEv
call near ptr _ZN7CWeapon15ShutdownWeaponsEv
call near ptr _ZN8CPedType8ShutdownEv
mov esi, offset _ZN6CWorld7PlayersE
loc_53c985:
mov eax, dword ptr [esi]
cmp eax, edi
je short loc_53c9a2
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi]
add esp, 4
cmp ecx, edi
je short loc_53c9a0
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_53c9a0:
mov dword ptr [esi], edi
loc_53c9a2:
mov ecx, esi
call near ptr _ZN11CPlayerInfo5ClearEv
add esi, 0190h
cmp esi, offset _ZN6CWorld11ms_aSectorsE
jl short loc_53c985
call near ptr _ZN9CRenderer8ShutdownEv
call near ptr _ZN6CWorld8ShutDownEv
call near ptr _ZN17CEntryExitManager8ShutdownEv
mov ecx, offset g_fx
call near ptr _ZN4Fx_c4ExitEv
mov ecx, offset g_boneNodeMan
call near ptr _ZN17BoneNodeManager_c4ExitEv
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c4ExitEv
mov ecx, offset g_realTimeShadowMan
call near ptr _ZN22CRealTimeShadowManager4ExitEv
call near ptr _ZN10CModelInfo8ShutDownEv
call near ptr _ZN12CAnimManager8ShutdownEv
call near ptr _ZN12CCutsceneMgr8ShutdownEv
call near ptr _ZN17CVehicleModelInfo27DeleteVehicleColourTexturesEv
call near ptr _ZN17CVehicleModelInfo23ShutdownEnvironmentMapsEv
call near ptr _ZN6CRadar8ShutdownEv
call near ptr _ZN10CStreaming8ShutdownEv
call near ptr _ZN9CTxdStore12GameShutdownEv
call near ptr _ZN10CCollision8ShutdownEv
call near ptr _ZN11CWaterLevel8ShutdownEv
call near ptr _ZN7CClouds8ShutdownEv
call near ptr _ZN8CShadows8ShutdownEv
call near ptr _ZN8CCoronas8ShutdownEv
call near ptr _ZN10CSkidmarks8ShutdownEv
call near ptr _ZN14CWeaponEffects8ShutdownEv
call near ptr _ZN10CTimeCycle8ShutdownEv
mov ecx, offset _ZN6CCover26m_ListOfProcessedBuildingsE
call near ptr _ZN18CPtrListDoubleLink5FlushEv
call near ptr _ZN10CPedGroups18CleanUpForShutDownEv
call near ptr _ZN14CTaskSequences18CleanUpForShutdownEv
call near ptr _ZN22CInformGroupEventQueue5FlushEv
call near ptr _ZN24CInformFriendsEventQueue5FlushEv
call near ptr _ZN6CPools8ShutDownEv
call near ptr _ZN14CCarFXRenderer8ShutdownEv
call near ptr _ZN23CCustomBuildingRenderer8ShutdownEv
call near ptr _ZN17CVehicleModelInfo20ShutdownLightTextureEv
call near ptr _ZN8CVehicle8ShutdownEv
call near ptr _ZN14CCarFXRenderer8ShutdownEv
call near ptr _ZN18CCustomCarPlateMgr8ShutdownEv
call near ptr _ZN18CCustomRoadsignMgr8ShutdownEv
call near ptr _ZN4CHud12ReInitialiseEv
mov ecx, dword ptr ds:[gameTxdSlot]
push ecx
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
add esp, 0Ch
mov dword ptr ds:[unk_c1785c], edi
mov dword ptr ds:[unk_c17850], edi
call near ptr _ZN16CTaskSimpleClimb8ShutdownEv
mov eax, dword ptr ds:[unk_c09860]
cmp eax, edi
je short loc_53cacb
push eax
call near ptr _ZdlPv
add esp, 4
loc_53cacb:
mov dword ptr ds:[unk_c09860], edi
mov dword ptr ds:[unk_c09864], edi
mov dword ptr ds:[unk_c09868], edi
call near ptr _ZN11CTheScripts29RemoveScriptTextureDictionaryEv
call near ptr _ZN6CMBlur15MotionBlurCloseEv
call near ptr _Z20CdStreamRemoveImagesv
call near ptr sub_730a00
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
