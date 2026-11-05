.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic9ClearSkipEb:near
extern _ZN10CSetPieces4InitEv:near
extern _ZN10CSpecialFX8ShutdownEv:near
extern _ZN10CStreaming6ReInitEv:near
extern _ZN11CPlayerInfo5ClearEv:near
extern _ZN11CTagManager18ShutdownForRestartEv:near
extern _ZN11CTheScripts17UndoBuildingSwapsEv:near
extern _ZN11CTheScripts30UndoEntityInvisibilitySettingsEv:near
extern _ZN12CFireManager8ShutdownEv:near
extern _ZN12CMenuManager14UnloadTexturesEv:near
extern _ZN13CMovingThings8ShutdownEv:near
extern _ZN14BreakManager_c8ResetAllEv:near
extern _ZN14CConversations5ClearEv:near
extern _ZN15ProcObjectMan_c4ExitEv:near
extern _ZN17CEntryExitManager18ShutdownForRestartEv:near
extern _ZN17CStuntJumpManager18ShutdownForRestartEv:near
extern _ZN17CVehicleRecording8ShutDownEv:near
extern _ZN17InteriorManager_c4ExitEv:near
extern _ZN22CRealTimeShadowManager4ExitEv:near
extern _ZN22WaterCreatureManager_c4ExitEv:near
extern _ZN25CPedToPlayerConversations5ClearEv:near
extern _ZN4Fx_c5ResetEv:near
extern _ZN6CRadar19RemoveRadarSectionsEv:near
extern _ZN6CRopes8ShutdownEv:near
extern _ZN6CTimer8ShutdownEv:near
extern _ZN6CWorld15ClearForRestartEv:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CReplay14FinishPlaybackEv:near
extern _ZN7CReplay17EmptyReplayBufferEv:near
extern _ZN8CPedType8ShutdownEv:near
extern _ZN8CVehicle24ms_forceVehicleLightsOffE:byte
extern _ZN9CShopping18ShutdownForRestartEv:near
extern _ZN9CTheZones12ZonesVisitedE:byte
extern _ZN9CTheZones18ResetZonesRevealedEv:near
extern dummy_730AC0:near
extern gFireManager:byte
extern g_boneNodeMan:byte
extern g_breakMan:byte
extern g_fx:byte
extern g_ikChainMan:byte
extern g_interiorMan:byte
extern g_procObjMan:byte
extern g_realTimeShadowMan:byte
extern g_waterCreatureMan:byte
extern sub_617430:near
extern sub_618140:near
public _ZN5CGame18ShutDownForRestartEv
public loc_53c580
.text segment byte public use32 'CODE'
_ZN5CGame18ShutDownForRestartEv:
push esi
push edi
push 0
call near ptr dummy_730AC0
add esp, 4
call near ptr _ZN17CVehicleRecording8ShutDownEv
call near ptr _ZN7CReplay14FinishPlaybackEv
call near ptr _ZN7CReplay17EmptyReplayBufferEv
call near ptr _ZN13CMovingThings8ShutdownEv
mov esi, offset _ZN6CWorld7PlayersE
mov edi, 2
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_53c580:
mov ecx, esi
call near ptr _ZN11CPlayerInfo5ClearEv
add esi, 0190h
dec edi
jne short loc_53c580
xor eax, eax
mov ecx, 019h
mov edi, offset _ZN9CTheZones12ZonesVisitedE
rep stosd
call near ptr _ZN11CTheScripts17UndoBuildingSwapsEv
call near ptr _ZN11CTheScripts30UndoEntityInvisibilitySettingsEv
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c4ExitEv
mov ecx, offset g_procObjMan
call near ptr _ZN15ProcObjectMan_c4ExitEv
mov ecx, offset g_waterCreatureMan
call near ptr _ZN22WaterCreatureManager_c4ExitEv
call near ptr _ZN6CRopes8ShutdownEv
call near ptr _ZN6CWorld15ClearForRestartEv
push 0
call near ptr _ZN10CGameLogic9ClearSkipEb
add esp, 4
call near ptr _ZN6CTimer8ShutdownEv
call near ptr _ZN10CStreaming6ReInitEv
call near ptr _ZN6CRadar19RemoveRadarSectionsEv
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager14UnloadTexturesEv
call near ptr _ZN10CSetPieces4InitEv
call near ptr _ZN14CConversations5ClearEv
call near ptr _ZN25CPedToPlayerConversations5ClearEv
call near ptr _ZN8CPedType8ShutdownEv
call near ptr _ZN10CSpecialFX8ShutdownEv
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager8ShutdownEv
mov ecx, offset g_fx
call near ptr _ZN4Fx_c5ResetEv
mov ecx, offset g_breakMan
call near ptr _ZN14BreakManager_c8ResetAllEv
mov ecx, offset g_boneNodeMan
call near ptr sub_617430
mov ecx, offset g_ikChainMan
call near ptr sub_618140
mov ecx, offset g_realTimeShadowMan
call near ptr _ZN22CRealTimeShadowManager4ExitEv
call near ptr _ZN9CTheZones18ResetZonesRevealedEv
call near ptr _ZN17CEntryExitManager18ShutdownForRestartEv
call near ptr _ZN9CShopping18ShutdownForRestartEv
call near ptr _ZN11CTagManager18ShutdownForRestartEv
call near ptr _ZN17CStuntJumpManager18ShutdownForRestartEv
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
pop edi
mov byte ptr ds:[_ZN8CVehicle24ms_forceVehicleLightsOffE], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
